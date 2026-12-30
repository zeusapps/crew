# Tests for scripts/crew.ps1 check. Each test builds a fixture repository in the temporary folder.

BeforeAll {
    $script:Repo = Split-Path -Parent $PSScriptRoot
    $script:Script = Join-Path $script:Repo 'scripts/crew.ps1'
    $script:Pin = (Get-Content -LiteralPath (Join-Path $script:Repo 'openspec-version.txt') -Raw).Trim()
    $script:PinPattern = [regex]::Escape($script:Pin)
    $parts = $script:Pin.Split('.')
    $script:Older = "$([int]$parts[0] - 1).$($parts[1]).$($parts[2])"
    $script:Newer = "$([int]$parts[0] + 1).$($parts[1]).$($parts[2])"
    $script:Work = Join-Path ([System.IO.Path]::GetTempPath()) ("crew-check-tests-" + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $script:Work | Out-Null
    # `crew check` reads ~/.claude/settings.json: every test gets an empty home folder, never the real one.
    $script:SavedHome = @{ HOME = $env:HOME; USERPROFILE = $env:USERPROFILE }
    $emptyHome = Join-Path $script:Work 'empty-home'
    New-Item -ItemType Directory -Path $emptyHome | Out-Null
    $env:HOME = $emptyHome
    $env:USERPROFILE = $emptyHome
    $script:ValidSettings = @'
{
  "addons": [],
  "platforms": [ { "name": "Windows", "checks": ["build"] } ],
  "clients": ["claude-code"],
  "commits": { "defaultBranch": "main", "ciCheck": "Validate" },
  "roles": [ { "name": "importer", "purpose": "p", "when": "w", "findingPrefix": "IMP" } ],
  "skills": [ { "name": "fixtures", "when": "w" } ]
}
'@

    function Write-File([string]$Root, [string]$Relative, [string]$Text) {
        $path = Join-Path $Root $Relative
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $path) | Out-Null
        [System.IO.File]::WriteAllText($path, $Text.Replace("`r`n", "`n"))
    }

    function Write-Profile([string]$Root, [string]$Json = $script:ValidSettings, [string[]]$Skip = @(), [string]$Extra = '') {
        $headings = 'Product', 'Commands', 'Layout', 'Product rules', 'Scope of robustness', 'Tests', 'Safety'
        $text = "# Project profile`n`n"
        foreach ($heading in $headings) { if ($Skip -notcontains $heading) { $text += "## $heading`n`nText.`n`n" } }
        $text += $Extra
        if ($Skip -notcontains 'Settings and extensions') { $text += "## Settings and extensions`n`n``````json`n$Json`n```````n" }
        Write-File $Root '.agents/profile.md' $text
    }

    $script:Workflow = 'openspec-explore', 'openspec-propose', 'openspec-apply-change', 'openspec-verify-change', 'openspec-archive-change', 'openspec-update-change'
    $script:NoChange = '{"changes":[],"notes":[],"failures":[],"asks":[]}'

    # The six workflow skills in both client folders. With an empty Version, no skill has a generatedBy line (OpenSpec 2).
    function Write-OpenSpecSkills([string]$Root, [string]$Version = $script:Pin, [string[]]$Names = $script:Workflow) {
        $line = if ($Version) { "  generatedBy: `"$Version`"`n" } else { '' }
        foreach ($folder in '.claude/skills', '.agents/skills') {
            foreach ($name in $Names) {
                Write-File $Root "$folder/$name/SKILL.md" "---`nname: $name`nmetadata:`n  author: openspec`n$line---`n`nBody.`n"
            }
        }
    }

    # A clean repository: a valid profile, one registered role, skills at the pinned version.
    function New-Fixture([switch]$Spaced) {
        $root = Join-Path $script:Work ([guid]::NewGuid().ToString('N') + $(if ($Spaced) { ' with space' } else { '' }))
        New-Item -ItemType Directory -Path $root | Out-Null
        Write-Profile $root
        Write-File $root '.claude/agents/importer.md' "---`nname: importer`n---`n`nRole.`n"
        Write-OpenSpecSkills $root
        Write-File $root 'openspec/config.yaml' "skillsScope: project`nschema: spec-driven`n"
        return $root
    }

    function Invoke-Check([string]$Root, [string]$CliVersion = $script:Pin, [string]$DryRun = $script:NoChange) {
        $text = & pwsh -NoProfile -File $script:Script check $Root -OpenSpecVersion $CliVersion -OpenSpecDryRun $DryRun 2>&1 | Out-String
        return @{ Code = $LASTEXITCODE; Text = $text }
    }

    # Runs `crew check` with a fake `openspec` first on PATH (no -OpenSpecDryRun). The fake writes its arguments and the
    # value of OPENSPEC_TELEMETRY to a record file, prints $Output and exits with $ExitCode.
    function Invoke-FakeCliCheck([string]$Root, [string]$Output, [int]$ExitCode = 0) {
        $bin = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $bin | Out-Null
        $record = Join-Path $bin 'calls.txt'
        if ($IsWindows) {
            $lines = '@echo off', "echo ARGS %* >>`"$record`"", "echo TELEMETRY=%OPENSPEC_TELEMETRY% >>`"$record`"", "echo $Output", "exit /b $ExitCode"
            [System.IO.File]::WriteAllText((Join-Path $bin 'openspec.cmd'), ($lines -join "`r`n") + "`r`n")
        } else {
            $file = Join-Path $bin 'openspec'
            $lines = '#!/bin/sh', "echo `"ARGS `$*`" >> '$record'", "echo `"TELEMETRY=`$OPENSPEC_TELEMETRY`" >> '$record'", "echo '$Output'", "exit $ExitCode"
            [System.IO.File]::WriteAllText($file, ($lines -join "`n") + "`n")
            & chmod +x $file
        }
        $old = $env:PATH
        $oldTelemetry = $env:OPENSPEC_TELEMETRY
        try {
            $env:PATH = "$bin$([System.IO.Path]::PathSeparator)$old"
            $env:OPENSPEC_TELEMETRY = '1'
            $text = & pwsh -NoProfile -File $script:Script check $Root -OpenSpecVersion $script:Pin 2>&1 | Out-String
            $code = $LASTEXITCODE
        } finally {
            $env:PATH = $old
            if ($null -eq $oldTelemetry) { Remove-Item Env:OPENSPEC_TELEMETRY -ErrorAction SilentlyContinue } else { $env:OPENSPEC_TELEMETRY = $oldTelemetry }
        }
        $calls = if (Test-Path -LiteralPath $record) { @(Get-Content -LiteralPath $record) } else { @() }
        return @{ Code = $code; Text = $text; Calls = $calls }
    }

    function Get-TreeHash([string]$Root) {
        $hashes = Get-ChildItem -LiteralPath $Root -Recurse -File -Force | Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' } |
            Sort-Object FullName | ForEach-Object { "$([System.IO.Path]::GetRelativePath($Root, $_.FullName)) $((Get-FileHash -LiteralPath $_.FullName).Hash)" }
        return $hashes -join "`n"
    }
}

AfterAll {
    foreach ($key in $script:SavedHome.Keys) { [Environment]::SetEnvironmentVariable($key, $script:SavedHome[$key]) }
    Remove-Item -LiteralPath $script:Work -Recurse -Force -ErrorAction SilentlyContinue
}

Describe 'crew check' {
    BeforeEach { $script:Fixture = New-Fixture }

    It 'reports no problem for a clean repository with equal versions' {
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'no problems'
    }

    It 'reports a role that uses a Crew name' {
        Write-File $script:Fixture '.claude/agents/developer.md' "---`nname: developer`n---`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'error: \.claude/agents/developer\.md: .*name of a Crew role'
    }

    It 'reports a role with the crew prefix' {
        Write-File $script:Fixture '.codex/agents/crew-qa.toml' "name = `"crew-qa`"`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.codex/agents/crew-qa\.toml: .*starts with 'crew'"
    }

    It 'reports both a shadowed name and an unregistered role for one file' {
        Write-File $script:Fixture '.claude/agents/qa.md' "---`nname: qa`n---`n"
        $result = Invoke-Check $script:Fixture
        $result.Text | Should -Match 'qa\.md: .*name of a Crew role'
        $result.Text | Should -Match 'qa\.md: .*not in the profile'
    }

    It 'reports a shadowed role even when there is no profile' {
        Remove-Item -LiteralPath (Join-Path $script:Fixture '.agents/profile.md')
        Write-File $script:Fixture '.claude/agents/developer.md' "---`nname: developer`n---`n"
        $result = Invoke-Check $script:Fixture
        $result.Text | Should -Match '\.claude/agents/developer\.md: .*name of a Crew role'
        $result.Text | Should -Match '\.agents/profile\.md: There is no profile'
    }

    It 'reports a project add-on with a Crew name even when there is no profile' {
        Remove-Item -LiteralPath (Join-Path $script:Fixture '.agents/profile.md')
        Write-File $script:Fixture '.agents/addons/azure/addon.md' "---`nname: azure`n---`n"
        (Invoke-Check $script:Fixture).Text | Should -Match '\.agents/addons/azure: .*name of a Crew addon'
    }

    It 'reports a skill that uses a Crew name, and ignores OpenSpec skills' {
        Write-File $script:Fixture '.agents/skills/pm/SKILL.md' "---`nname: pm`n---`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'error: \.agents/skills/pm: .*name of a Crew skill'
        $result.Text | Should -Not -Match 'openspec-propose:'
    }

    It 'reports a template that uses a Crew name' {
        Write-File $script:Fixture '.agents/templates/qa-report.md' "Text.`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'error: \.agents/templates/qa-report\.md: .*name of a Crew template'
    }

    It 'reports a role that the profile does not register' {
        Write-File $script:Fixture '.claude/agents/stranger.md' "---`nname: stranger`n---`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.claude/agents/stranger\.md: The role 'stranger' is not in the profile"
    }

    It 'reports an unknown settings key' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons"', '"extra": 1, "addons"')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: The settings has the key 'extra'"
    }

    It 'reports an unknown key inside a role entry' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"findingPrefix"', '"color": "red", "findingPrefix"')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: An entry of 'roles' has the key 'color'"
    }

    It 'reports the old settings keys with the key to use' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons"', '"optionalRoles"')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: The settings has the old key 'optionalRoles'\. Use 'addons'"
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"findingPrefix"', '"reviewTier": "fix", "findingPrefix"')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "An entry of 'roles' has the old key 'reviewTier'\. Use the 'review' setting"
    }

    It 'accepts add-ons that are on, a review setting and a section, with no problem' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"addons": ["bug-hunter", "azure"], "review": { "groups": [], "final": ["qa", "bug-hunter", "importer"], "fixRounds": 1 }') -Extra "## Azure`n`nText.`n`n"
        $result = Invoke-Check $script:Fixture
        $result.Text | Should -Match 'no problems'
        $result.Code | Should -Be 0
    }

    It 'reports an add-on that no folder holds' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"addons": ["nightly"]')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: The add-on 'nightly' is in 'addons'"
    }

    It 'accepts a project add-on with valid front matter' {
        Write-File $script:Fixture '.agents/addons/release-notes/addon.md' "---`nname: release-notes`ndescription: d`nreaders: pm, qa`nrole: importer`n---`n`nRules.`n"
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"addons": ["release-notes"], "review": { "final": ["qa", "importer"] }')
        $result = Invoke-Check $script:Fixture
        $result.Text | Should -Match 'no problems'
        $result.Code | Should -Be 0
    }

    It 'reports an addon.md with wrong front matter' {
        $cases = @(
            @('a', "---`nname: a`ndescription: d`n---`n", "lacks the required key 'readers'"),
            @('b', "---`nname: b`ndescription: d`nreaders: pm`ncolor: red`n---`n", "key 'color', which Crew does not define"),
            @('c', "---`nname: other`ndescription: d`nreaders: pm`n---`n", "name 'other' is not the folder name 'c'"),
            @('d', "No front matter.`n", 'has no front matter'),
            @('e', "---`nname: e`ndescription: d`nreaders: pm`nnot a pair`n---`n", "not a 'key: value' line")
        )
        foreach ($case in $cases) { Write-File $script:Fixture ".agents/addons/$($case[0])/addon.md" $case[1] }
        New-Item -ItemType Directory -Path (Join-Path $script:Fixture '.agents/addons/f') | Out-Null
        $text = (Invoke-Check $script:Fixture).Text
        foreach ($case in $cases) { $text | Should -Match "error: \.agents/addons/$($case[0])/addon\.md: .*$([regex]::Escape($case[2]))" }
        $text | Should -Match "error: \.agents/addons/f/addon\.md: .*has no addon\.md"
    }

    It 'reports an add-on that is on and whose section the profile lacks' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"addons": ["azure"]')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: The add-on 'azure' needs the profile section '## Azure'"
    }

    It 'reports a project add-on with a Crew add-on name or the crew prefix' {
        foreach ($name in 'azure', 'crew-extra') {
            Write-File $script:Fixture ".agents/addons/$name/addon.md" "---`nname: $name`ndescription: d`nreaders: pm`n---`n"
        }
        $text = (Invoke-Check $script:Fixture).Text
        $text | Should -Match 'error: \.agents/addons/azure: .*name of a Crew addon'
        $text | Should -Match "error: \.agents/addons/crew-extra: .*starts with 'crew'"
    }

    It 'takes the Crew add-on names from the kit addons folder, not from a table' {
        $kit = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path (Join-Path $kit 'scripts') | Out-Null
        Copy-Item -LiteralPath $script:Script -Destination (Join-Path $kit 'scripts')
        Copy-Item -LiteralPath (Join-Path $script:Repo 'openspec-version.txt') -Destination $kit
        Copy-Item -LiteralPath (Join-Path $script:Repo 'templates') -Destination $kit -Recurse
        Write-File $kit 'addons/brand-new/addon.md' "---`nname: brand-new`ndescription: d`nreaders: pm`n---`n"
        Write-File $script:Fixture '.agents/addons/brand-new/addon.md' "---`nname: brand-new`ndescription: d`nreaders: pm`n---`n"
        $text = & pwsh -NoProfile -File (Join-Path $kit 'scripts/crew.ps1') check $script:Fixture -OpenSpecVersion $script:Pin -OpenSpecDryRun $script:NoChange 2>&1 | Out-String
        $text | Should -Match 'error: \.agents/addons/brand-new: .*name of a Crew addon'
    }

    Context 'policies' {
        BeforeAll {
            # The valid profile with these policies, and these entries in place of the addons line.
            function Set-Policies([string]$Policies, [string]$More = '') {
                $entry = '"addons": [], "policies": ' + $Policies + ', ' + $More
                Write-Profile $script:Fixture ($script:ValidSettings.Replace('"addons": [],', $entry))
            }
            function Write-Policy([string]$Name, [string]$Text = "---`nname: $Name`ndescription: d`n---`n`n# Own`n") {
                Write-File $script:Fixture ".agents/policies/$Name.md" $Text
            }
        }

        It 'accepts the policies setting with a valid file of the project' {
            Set-Policies '["feedback"]'
            Write-Policy 'feedback'
            $result = Invoke-Check $script:Fixture
            $result.Text | Should -Match 'no problems' -Because $result.Text
            $result.Code | Should -Be 0
        }

        It 'accepts each of the policies of the kit' {
            $names = @(Get-ChildItem -LiteralPath (Join-Path $script:Repo 'policies') -Filter '*.md' -File | ForEach-Object BaseName)
            $names.Count | Should -BeGreaterThan 0
            foreach ($name in $names) { Write-Policy $name }
            # No ciCheck: it is an option of the delivery policy, which the profile replaces.
            $policies = ConvertTo-Json -InputObject $names -Compress
            Write-Profile $script:Fixture ($script:ValidSettings.Replace('"addons": [],', "`"addons`": [], `"policies`": $policies,").Replace(', "ciCheck": "Validate"', ''))
            (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
        }

        It 'reports a policy name that Crew does not define, and lists Crew''s policies' {
            Set-Policies '["reviews"]'
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 1
            $result.Text | Should -Match "error: \.agents/profile\.md: The policy 'reviews' in 'policies' is not one of Crew's policies\. Use one of: approvals, close, delivery, feedback, team, triage"
        }

        It 'reports a policies setting that is not a list of names' {
            Write-Policy 'close'
            foreach ($bad in '"close"', '[1]', '{ "close": true }') {
                Set-Policies $bad
                $result = Invoke-Check $script:Fixture
                $result.Code | Should -Be 1 -Because $bad
                $result.Text | Should -Match "error: \.agents/profile\.md: The setting 'policies' must be a list of policy names" -Because $bad
                $result.Text | Should -Not -Match 'not in use' -Because $bad
            }
        }

        It 'reports a listed policy with no file, and names the file' {
            Set-Policies '["feedback"]'
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 1
            $result.Text | Should -Match "error: \.agents/profile\.md: The policy 'feedback' is in 'policies', but the file '\.agents/policies/feedback\.md' is missing"
        }

        It 'reports a policy file with another name in its front matter' {
            Set-Policies '["feedback"]'
            Write-Policy 'feedback' "---`nname: comments`ndescription: d`n---`n"
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 1
            $result.Text | Should -Match "error: \.agents/policies/feedback\.md: The front matter name 'comments' is not the file's name 'feedback'"
        }

        It 'reports a policy file that lacks front matter, a name or a description' {
            Set-Policies '["close", "feedback", "triage"]'
            Write-Policy 'close' "# Close`n"
            Write-Policy 'feedback' "---`ndescription: d`n---`n"
            Write-Policy 'triage' "---`nname: triage`n---`n"
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 1
            $result.Text | Should -Match 'error: \.agents/policies/close\.md: The policy has no front matter'
            $result.Text | Should -Match "error: \.agents/policies/feedback\.md: The front matter lacks the required key 'name'"
            $result.Text | Should -Match "error: \.agents/policies/triage\.md: The front matter lacks the required key 'description'"
        }

        It 'warns about a policy file that the profile does not list, and says how to turn it on' {
            Write-Policy 'close'
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 0
            $result.Text | Should -Match "warning: \.agents/policies/close\.md: The file is not in use\. The profile does not list 'close' in 'policies'\. Add the name to turn the file on"
        }

        It 'warns about an unlisted file that has no policy name, and says to rename it' {
            Write-Policy 'reviews'
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 0
            $result.Text | Should -Match "warning: \.agents/policies/reviews\.md: The file is not in use\. 'reviews' is not one of Crew's policies\. Rename the file"
        }

        It 'warns about each setting of a replaced policy that the file does not name' {
            $settings = [ordered]@{
                team = 'review.groups', 'review.final'; triage = 'review.fixRounds', 'review.suggestions'
                approvals = @('commits.pullRequestApproval'); delivery = 'commits.flow', 'commits.ciCheck', 'commits.pullRequestSkill'
            }
            $json = $script:ValidSettings.Replace('"addons": [],', '"addons": [], "policies": ["team", "triage", "approvals", "delivery"], "review": { "groups": [], "final": ["qa"], "fixRounds": 2, "suggestions": "defer" },')
            $json = $json.Replace('"ciCheck": "Validate"', '"ciCheck": "Validate", "flow": "pull-request", "pullRequestApproval": "ask", "pullRequestSkill": "fixtures"')
            Write-Profile $script:Fixture $json
            foreach ($name in $settings.Keys) { Write-Policy $name }
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 0 -Because $result.Text
            foreach ($name in $settings.Keys) {
                foreach ($setting in $settings[$name]) {
                    $result.Text | Should -Match "warning: \.agents/profile\.md: $([regex]::Escape($setting)) has no effect: the project replaces the '$name' policy"
                }
            }
            @($result.Text -split "`n" | Where-Object { $_ -match 'has no effect' }).Count | Should -Be 8

            # A setting that the file names has its effect.
            foreach ($name in $settings.Keys) { Write-Policy $name "---`nname: $name`ndescription: d`n---`n`nSettings: $($settings[$name] -join ', ').`n" }
            (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
        }

        It 'reports no warning for a setting that the project''s file names' {
            $json = $script:ValidSettings.Replace('"addons": [],', '"addons": [], "policies": ["delivery"],').Replace('"ciCheck": "Validate"', '"flow": "merge"')
            Write-Profile $script:Fixture $json
            Write-Policy 'delivery' "---`nname: delivery`ndescription: d`n---`n`nThe flow is commits.flow.`n"
            $result = Invoke-Check $script:Fixture
            $result.Text | Should -Match 'no problems' -Because $result.Text
        }

        It 'accepts unchanged copies of the default policies, with every setting set' {
            $names = 'approvals', 'close', 'delivery', 'feedback', 'team', 'triage'
            foreach ($name in $names) {
                Write-Policy $name (Get-Content -LiteralPath (Join-Path $script:Repo "policies/$name.md") -Raw)
            }
            $policies = ConvertTo-Json -InputObject $names -Compress
            $json = $script:ValidSettings.Replace('"addons": [],', "`"addons`": [], `"policies`": $policies, `"review`": { `"groups`": [`"qa`"], `"final`": [`"qa`"], `"fixRounds`": 2, `"suggestions`": `"defer`" },")
            $json = $json.Replace('"ciCheck": "Validate"', '"ciCheck": "Validate", "flow": "pull-request", "pullRequestApproval": "ask", "pullRequestSkill": "fixtures"')
            Write-Profile $script:Fixture $json
            $result = Invoke-Check $script:Fixture
            $result.Text | Should -Match 'no problems' -Because $result.Text
            $result.Code | Should -Be 0
        }

        It 'does not ask for the pull-request flow of standing approval when the project replaces delivery' {
            $json = $script:ValidSettings.Replace('"addons": [],', '"addons": [], "policies": ["delivery"],').Replace('"ciCheck": "Validate"', '"pullRequestApproval": "standing"')
            Write-Profile $script:Fixture $json
            Write-Policy 'delivery'
            $result = Invoke-Check $script:Fixture
            $result.Text | Should -Match 'no problems' -Because $result.Text
            $result.Code | Should -Be 0
        }

        It 'does not check fixRounds when the project''s triage names it' {
            Set-Policies '["triage"]' '"review": { "fixRounds": 0 },'
            Write-Policy 'triage' "---`nname: triage`ndescription: d`n---`n`nWith review.fixRounds 0, fix nothing.`n"
            $result = Invoke-Check $script:Fixture
            $result.Text | Should -Match 'no problems' -Because $result.Text
            $result.Code | Should -Be 0
        }

        It 'checks no value of a setting of a replaced policy, and keeps the check that review.groups is a list' {
            $json = $script:ValidSettings.Replace('"addons": [],', '"addons": [], "policies": ["team", "triage", "approvals", "delivery"], "review": { "groups": ["developer"], "final": [], "suggestions": "all" },')
            $json = $json.Replace('"ciCheck": "Validate"', '"flow": "trunk", "pullRequestApproval": "always", "pullRequestSkill": "none"')
            Write-Profile $script:Fixture $json
            foreach ($name in 'team', 'triage', 'approvals', 'delivery') { Write-Policy $name }
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 0 -Because $result.Text
            $result.Text | Should -Not -Match 'error:' -Because $result.Text

            Write-Profile $script:Fixture $json.Replace('"groups": ["developer"]', '"groups": "qa"')
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 1 -Because $result.Text
            $result.Text | Should -Match "'review\.groups' entry must be a list of role names"
        }

        It 'asks for qa in review.final only when the project does not replace team' {
            Set-Policies '["team"]' '"review": { "final": ["code-analyzer"] },'
            Write-Policy 'team'
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 0 -Because $result.Text
            $result.Text | Should -Not -Match "must name 'qa'"
            $result.Text | Should -Match 'warning: \.agents/profile\.md: review\.final has no effect'

            Set-Policies '["triage"]' '"review": { "final": ["code-analyzer"] },'
            Write-Policy 'triage'
            Remove-Item -LiteralPath (Join-Path $script:Fixture '.agents/policies/team.md')
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 1
            $result.Text | Should -Match "'review\.final' entry must name 'qa'"
        }

        It 'takes Crew''s policy names from the kit policies folder, not from a table' {
            $kit = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
            New-Item -ItemType Directory -Path (Join-Path $kit 'scripts') | Out-Null
            Copy-Item -LiteralPath $script:Script -Destination (Join-Path $kit 'scripts')
            Copy-Item -LiteralPath (Join-Path $script:Repo 'openspec-version.txt') -Destination $kit
            Copy-Item -LiteralPath (Join-Path $script:Repo 'templates') -Destination $kit -Recurse
            Write-File $kit 'policies/brand-new.md' "---`nname: brand-new`ndescription: d`n---`n"
            Set-Policies '["brand-new"]'
            Write-Policy 'brand-new'
            $text = & pwsh -NoProfile -File (Join-Path $kit 'scripts/crew.ps1') check $script:Fixture -OpenSpecVersion $script:Pin -OpenSpecDryRun $script:NoChange 2>&1 | Out-String
            $text | Should -Match 'no problems' -Because $text
        }
    }

    It 'reports a reviewer that is not on, with the add-on to turn on' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"review": { "final": ["qa", "bug-hunter"] }')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: The role 'bug-hunter' in 'review\.final' is not a reviewer that is on\. Add 'bug-hunter' to 'addons'"
    }

    It 'reports an unknown reviewer, a final without qa, a bad fixRounds and an unknown review key' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"review": { "groups": ["developer"], "final": ["code-analyzer"], "fixRounds": 6, "color": 1 }')
        $text = (Invoke-Check $script:Fixture).Text
        $text | Should -Match "The role 'developer' in 'review\.groups' is not a reviewer that is on"
        $text | Should -Match "'review\.final' entry must name 'qa'"
        $text | Should -Match "'review\.fixRounds' entry must be a whole number from 1 to 5"
        $text | Should -Match "An entry of 'review' has the key 'color'"
        foreach ($bad in '0', '1.5', '"2"') {
            Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', "`"review`": { `"fixRounds`": $bad }")
            (Invoke-Check $script:Fixture).Text | Should -Match "'review\.fixRounds' entry must be a whole number" -Because $bad
        }
    }

    It 'reports a review or commits setting written as a list' {
        $review = $script:ValidSettings -replace '"addons": \[\]', '"review": [{ "final": ["code-analyzer"] }]'
        $commits = $script:ValidSettings -replace '"commits": \{[^\r\n]*\},', '"commits": [{ "defaultBranch": "main" }],'
        foreach ($case in $review, $commits) {
            Write-Profile $script:Fixture $case
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 1 -Because $case
            $result.Text | Should -Match "An entry of '(review|commits)' must be an object" -Because $case
        }
    }

    It 'accepts fixRounds 5 and an empty review object' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"review": { "groups": [], "final": ["qa"], "fixRounds": 5 }')
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"review": {}')
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
    }

    It 'reports an unknown review.suggestions value and lists the allowed values' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"review": { "suggestions": "fix-all" }')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: review\.suggestions is 'fix-all'\. Use one of: defer, fix-small"
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"review": { "suggestions": true }')
        (Invoke-Check $script:Fixture).Text | Should -Match 'review\.suggestions is not a text\. Use one of: defer, fix-small'
    }

    It 'accepts the known review.suggestions values' {
        foreach ($value in 'fix-small', 'defer') {
            Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', "`"addons`": [], `"review`": { `"suggestions`": `"$value`" }")
            (Invoke-Check $script:Fixture).Text | Should -Match 'no problems' -Because $value
        }
    }

    It 'accepts a thrifty models setting, with the developer and an effort' {
        $models = '"models": { "developer": "sonnet", "qa": "sonnet", "code-analyzer": { "model": "sonnet", "effort": "medium" }, "importer": "opus", "overrides": "ask" }'
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', "`"addons`": [], $models")
        $result = Invoke-Check $script:Fixture
        $result.Text | Should -Match 'no problems'
        $result.Code | Should -Be 0
        foreach ($good in '{}', '{ "overrides": "never", "qa": { "model": "fable" }, "developer": { "model": "haiku", "effort": "max" } }') {
            Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', "`"models`": $good")
            (Invoke-Check $script:Fixture).Text | Should -Match 'no problems' -Because $good
        }
    }

    It 'reports an unknown model, naming the value and the allowed models' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"models": { "qa": "gpt-6" }')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: The model 'gpt-6' of 'qa' in 'models' is not known\. Use one of: haiku, sonnet, opus, fable"
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"models": { "qa": { "model": "gpt-6" }, "developer": { "effort": "low" } }')
        $text = (Invoke-Check $script:Fixture).Text
        $text | Should -Match "The model 'gpt-6' of 'qa' in 'models' is not known"
        $text | Should -Match "The value of 'developer' in 'models' has no 'model'"
    }

    It 'compares keys and values with the case, and reports a model or effort that is not text' {
        $bad = '"models": { "QA": "sonnet", "Overrides": "ask", "developer": "Sonnet", "qa": { "Model": "sonnet" }, "code-analyzer": { "model": ["sonnet"], "effort": "High" }, "importer": { "model": "opus", "effort": ["high"] } }'
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', $bad)
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $text = $result.Text
        $text | Should -Match "The key 'QA' in 'models' is not a role that is on"
        $text | Should -Match "The key 'Overrides' in 'models' is not a role that is on"
        $text | Should -Match "The model 'Sonnet' of 'developer' in 'models' is not known"
        $text | Should -Match "The value of 'qa' in 'models' has the key 'Model'"
        $text | Should -Match "The value of 'qa' in 'models' has no 'model'"
        $text | Should -Match "The model of 'code-analyzer' in 'models' must be a text, one of: haiku"
        $text | Should -Not -Match "The model 'sonnet' of 'code-analyzer'"
        $text | Should -Match "The effort 'High' of 'code-analyzer' in 'models' is not known"
        $text | Should -Match "The effort of 'importer' in 'models' must be a text, one of: low"
    }

    It 'reports an unknown effort and an unknown key in a role value' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"models": { "qa": { "model": "sonnet", "effort": "extreme", "color": 1 } }')
        $text = (Invoke-Check $script:Fixture).Text
        $text | Should -Match "The effort 'extreme' of 'qa' in 'models' is not known\. Use one of: low, medium, high, xhigh, max"
        $text | Should -Match "The value of 'qa' in 'models' has the key 'color'"
    }

    It 'reports a role that is not on, with the add-on to turn on' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"models": { "bug-hunter": "sonnet" }')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: The key 'bug-hunter' in 'models' is not a role that is on\. The role is not on\. Add 'bug-hunter' to 'addons'"
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"addons": ["bug-hunter"], "models": { "bug-hunter": "opus" }')
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"models": { "pm": "opus", "nobody": "opus" }')
        $text = (Invoke-Check $script:Fixture).Text
        $text | Should -Match "The key 'pm' in 'models' is not a role that is on"
        $text | Should -Match "The key 'nobody' in 'models' is not a role that is on"
    }

    It 'reports an overrides value other than ask and never, also the removed value allowed' {
        foreach ($bad in '"allowed"', '1', '"Ask"') {
            Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', "`"models`": { `"overrides`": $bad }")
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 1 -Because $bad
            $result.Text | Should -Match "'models\.overrides' entry must be one of: ask, never" -Because $bad
        }
    }

    It 'reports a role value that is not a model name or an object' {
        Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', '"models": { "qa": 1, "developer": true, "code-analyzer": ["sonnet"], "importer": null }')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        foreach ($role in 'qa', 'developer', 'code-analyzer', 'importer') {
            $result.Text | Should -Match "The value of '$role' in 'models' must be a model name or an object"
        }
    }

    It 'reports a models setting that is not one object, and does not unroll a list' {
        foreach ($bad in '[{ "qa": "sonnet" }]', '"sonnet"', '[]', '1') {
            Write-Profile $script:Fixture ($script:ValidSettings -replace '"addons": \[\]', "`"models`": $bad")
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 1 -Because $bad
            $result.Text | Should -Match "The setting 'models' must be one object" -Because $bad
        }
    }

    It 'reports a missing profile' {
        Remove-Item -LiteralPath (Join-Path $script:Fixture '.agents/profile.md')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'error: \.agents/profile\.md: There is no profile'
    }

    It 'reports a missing heading' {
        Write-Profile $script:Fixture -Skip @('Safety')
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match "error: \.agents/profile\.md: The required section '## Safety' is missing"
    }

    It 'reports a json block that does not parse' {
        Write-Profile $script:Fixture '{ "addons": [ }'
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'error: \.agents/profile\.md: The json block does not parse'
    }

    It 'warns when the repository skills are older than the pin' {
        Write-OpenSpecSkills $script:Fixture $script:Older
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match "warning: .*Crew pin: $($script:PinPattern).*skills: $([regex]::Escape($script:Older)).*Update the repository.*after Crew"
    }

    It 'compares versions as versions, not as text' {
        # As text "10.0.0" sorts before "9.0.0"; as versions it is newer.
        Write-OpenSpecSkills $script:Fixture '0.0.9'
        (Invoke-Check $script:Fixture).Text | Should -Match 'Update the repository'
        Write-OpenSpecSkills $script:Fixture '99.0.0'
        (Invoke-Check $script:Fixture).Text | Should -Match 'update Crew first'
        Write-OpenSpecSkills $script:Fixture '10.0.0'
        (Invoke-Check $script:Fixture '9.0.0').Text | Should -Match 'update Crew first'
    }

    It 'warns when the CLI differs from the pin' {
        $result = Invoke-Check $script:Fixture $script:Newer
        $result.Code | Should -Be 0
        $result.Text | Should -Match "warning: .*CLI: $([regex]::Escape($script:Newer)).*Update the OpenSpec CLI to $($script:PinPattern)"
    }

    It 'warns, and does not fail, for a repository without OpenSpec skills' {
        Remove-Item -LiteralPath (Join-Path $script:Fixture '.claude/skills') -Recurse
        Remove-Item -LiteralPath (Join-Path $script:Fixture '.agents/skills') -Recurse
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'warning: .*no OpenSpec skills'
    }

    It 'reads a skill without generatedBy through the dry run: no change, no warning' {
        Write-OpenSpecSkills $script:Fixture ''
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'no problems'
    }

    It 'warns when the dry run lists changes, and names the first paths' {
        Write-OpenSpecSkills $script:Fixture ''
        $dry = '{"changes":[{"path":".claude/skills/openspec-explore/SKILL.md","action":"update","tool":"claude"},{"path":"a.md"},{"path":"b.md"},{"path":"c.md"}],"notes":[],"failures":[],"asks":[]}'
        $result = Invoke-Check $script:Fixture $script:Pin $dry
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'warning: \.claude/skills/openspec-[a-z-]+/SKILL\.md: .*behind the CLI.*4 file.*openspec-explore/SKILL\.md, a\.md, b\.md.*Run openspec update'
        $result.Text | Should -Not -Match 'c\.md'
    }

    It 'reports the version as unknown when the dry run gives no result' {
        Write-OpenSpecSkills $script:Fixture ''
        foreach ($dry in 'not json', '{"notes":[]}') {
            $result = Invoke-Check $script:Fixture $script:Pin $dry
            $result.Code | Should -Be 0
            $result.Text | Should -Match 'version is unknown' -Because $dry
        }
    }

    It 'treats a generatedBy value that is not a version like a missing line' {
        Write-OpenSpecSkills $script:Fixture 'beta'
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
        (Invoke-Check $script:Fixture $script:Pin 'not json').Text | Should -Match 'version is unknown'
    }

    It 'runs no dry run for skills that have generatedBy' {
        $dry = (Invoke-Check $script:Fixture $script:Pin 'not json').Text
        $dry | Should -Match 'no problems'
    }

    It 'runs the OpenSpec CLI at most once for the dry run' {
        Write-OpenSpecSkills $script:Fixture ''
        $bin = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $bin | Out-Null
        $counter = Join-Path $bin 'calls.txt'
        if ($IsWindows) {
            [System.IO.File]::WriteAllText((Join-Path $bin 'openspec.cmd'), "@echo off`r`necho x>>`"$counter`"`r`necho {`"changes`":[]}`r`n")
        } else {
            $file = Join-Path $bin 'openspec'
            [System.IO.File]::WriteAllText($file, "#!/bin/sh`necho x >> '$counter'`necho '{`"changes`":[]}'`n")
            & chmod +x $file
        }
        $old = $env:PATH
        try {
            $env:PATH = "$bin$([System.IO.Path]::PathSeparator)$old"
            $text = & pwsh -NoProfile -File $script:Script check $script:Fixture -OpenSpecVersion $script:Pin 2>&1 | Out-String
        } finally { $env:PATH = $old }
        $text | Should -Match 'no problems'
        @(Get-Content -LiteralPath $counter).Count | Should -Be 1
    }

    It 'runs the CLI as update --dry-run --json with the repository path (a path with a space), and with telemetry off' {
        $root = New-Fixture -Spaced
        Write-OpenSpecSkills $root ''
        $result = Invoke-FakeCliCheck $root '{"changes":[],"notes":[],"failures":[],"asks":false}'
        $result.Text | Should -Match 'no problems'
        $result.Calls | Should -HaveCount 2
        $result.Calls[0] | Should -Match '^ARGS update --dry-run --json "?[^"]*with space"?\s*$'
        $result.Calls[1] | Should -Match '^TELEMETRY=0\s*$'
    }

    It 'reports the version as unknown, with the CLI message, when the CLI exits non-zero' {
        Write-OpenSpecSkills $script:Fixture ''
        $doc = '{"changes":[],"notes":[],"failures":[],"asks":false,"status":[{"code":"update_error","message":"No OpenSpec directory found. Run openspec init first."}]}'
        $result = Invoke-FakeCliCheck $script:Fixture $doc 1
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'version is unknown'
        $result.Text | Should -Match 'The CLI said: No OpenSpec directory found'
        $result.Text | Should -Not -Match 'Install OpenSpec'
    }

    It 'gives the failures of a dry run in the warning' {
        Write-OpenSpecSkills $script:Fixture ''
        $dry = '{"changes":[],"notes":[],"failures":[{"tool":"claude","error":"EACCES: permission denied"}],"asks":false}'
        $result = Invoke-Check $script:Fixture $script:Pin $dry
        $result.Text | Should -Match 'warning: .*1 failure.*claude: EACCES: permission denied'
        $result.Text | Should -Not -Match 'Install OpenSpec'
    }

    It 'says the OpenSpec profile lacks the workflow when the dry run would delete a workflow skill' {
        Write-OpenSpecSkills $script:Fixture ''
        $dry = '{"changes":[{"path":".claude/skills/openspec-verify-change/SKILL.md","action":"delete","tool":"claude"},{"path":".agents/skills/openspec-verify-change","action":"delete","tool":"codex"}],"notes":[],"failures":[],"asks":false}'
        $result = Invoke-Check $script:Fixture $script:Pin $dry
        $result.Text | Should -Match "profile lacks the workflow for 'openspec-verify-change'.*openspec config profile.*before you run openspec update"
        $result.Text | Should -Not -Match "'openspec-explore'"
        $dry = '{"changes":[{"path":".claude/skills/openspec-onboard/SKILL.md","action":"delete","tool":"claude"}],"notes":[],"failures":[],"asks":false}'
        (Invoke-Check $script:Fixture $script:Pin $dry).Text | Should -Not -Match 'profile lacks'
    }

    It 'counts no dry-run change in the home folder: an add alone gives no warning' {
        Write-OpenSpecSkills $script:Fixture ''
        $dry = '{"changes":[{"path":"~/.config/openspec/config.json","action":"add","tool":"global"}],"notes":[],"failures":[],"asks":false}'
        $result = Invoke-Check $script:Fixture $script:Pin $dry
        $result.Text | Should -Match 'no problems'
        $outside = Join-Path ([System.IO.Path]::GetTempPath()) 'elsewhere/config.json'
        $dry = '{"changes":[{"path":' + (ConvertTo-Json $outside) + ',"action":"add"}],"notes":[],"failures":[],"asks":false}'
        (Invoke-Check $script:Fixture $script:Pin $dry).Text | Should -Match 'no problems'
    }

    It 'names only the repository path when a home-folder add comes with a repository change' {
        Write-OpenSpecSkills $script:Fixture ''
        $dry = '{"changes":[{"path":"~/.config/openspec/config.json","action":"add"},{"path":".claude/skills/openspec-explore/SKILL.md","action":"update"}],"notes":[],"failures":[],"asks":false}'
        $result = Invoke-Check $script:Fixture $script:Pin $dry
        $result.Text | Should -Match 'behind the CLI.*1 file.*openspec-explore/SKILL\.md'
        $result.Text | Should -Not -Match 'config\.json'
    }

    It 'counts an absolute path inside the repository' {
        Write-OpenSpecSkills $script:Fixture ''
        $inside = Join-Path $script:Fixture '.claude/skills/openspec-explore/SKILL.md'
        $dry = '{"changes":[{"path":' + (ConvertTo-Json $inside) + ',"action":"update"}],"notes":[],"failures":[],"asks":false}'
        (Invoke-Check $script:Fixture $script:Pin $dry).Text | Should -Match 'behind the CLI.*1 file'
    }

    It 'puts OPENSPEC_TELEMETRY back after the dry run, set or not set' {
        Write-OpenSpecSkills $script:Fixture ''
        $bin = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $bin | Out-Null
        if ($IsWindows) { [System.IO.File]::WriteAllText((Join-Path $bin 'openspec.cmd'), "@echo off`r`necho {`"changes`":[]}`r`n") }
        else { $file = Join-Path $bin 'openspec'; [System.IO.File]::WriteAllText($file, "#!/bin/sh`necho '{`"changes`":[]}'`n"); & chmod +x $file }
        $runner = Join-Path $bin 'run.ps1'
        [System.IO.File]::WriteAllText($runner, '$env:PATH = $args[0] + [System.IO.Path]::PathSeparator + $env:PATH; & $args[1] check $args[2] -OpenSpecVersion $args[3] *> $null; "[" + $env:OPENSPEC_TELEMETRY + "]"')
        $old = $env:OPENSPEC_TELEMETRY
        try {
            $env:OPENSPEC_TELEMETRY = '1'
            (& pwsh -NoProfile -File $runner $bin $script:Script $script:Fixture $script:Pin | Select-Object -Last 1) | Should -BeExactly '[1]'
            Remove-Item Env:OPENSPEC_TELEMETRY
            (& pwsh -NoProfile -File $runner $bin $script:Script $script:Fixture $script:Pin | Select-Object -Last 1) | Should -BeExactly '[]'
        } finally {
            if ($null -eq $old) { Remove-Item Env:OPENSPEC_TELEMETRY -ErrorAction SilentlyContinue } else { $env:OPENSPEC_TELEMETRY = $old }
        }
    }

    It 'gives one warning, and no version-unknown warning, when no openspec command is on PATH' {
        Write-OpenSpecSkills $script:Fixture ''
        $empty = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $empty | Out-Null
        $pwsh = (Get-Command pwsh).Source
        $old = $env:PATH
        try {
            $env:PATH = $empty
            $text = & $pwsh -NoProfile -File $script:Script check $script:Fixture 2>&1 | Out-String
        } finally { $env:PATH = $old }
        @([regex]::Matches($text, 'warning:')).Count | Should -Be 1
        $text | Should -Match 'openspec command is not installed'
        $text | Should -Not -Match "skill's OpenSpec version is unknown"
    }

    It 'reads skills through a linked skill folder' {
        $target = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        Write-OpenSpecSkills $target ''
        foreach ($folder in '.claude/skills', '.agents/skills') { Remove-Item -LiteralPath (Join-Path $script:Fixture $folder) -Recurse -Force }
        try {
            foreach ($name in $script:Workflow) {
                New-Item -ItemType Directory -Force -Path (Join-Path $script:Fixture '.claude/skills') | Out-Null
                New-Item -ItemType SymbolicLink -Path (Join-Path $script:Fixture ".claude/skills/$name") -Target (Join-Path $target ".agents/skills/$name") -ErrorAction Stop | Out-Null
            }
        } catch {
            Set-ItResult -Skipped -Because "this system does not allow a link: $($_.Exception.Message)"
            return
        }
        $dry = '{"changes":[{"path":"x.md"}]}'
        $result = Invoke-Check $script:Fixture $script:Pin $dry
        $result.Text | Should -Not -Match 'is missing'
        $result.Text | Should -Match 'warning: \.claude/skills/openspec-[a-z-]+/SKILL\.md: .*behind the CLI'
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
    }

    It 'warns for each missing workflow skill and names the profile setting' {
        foreach ($folder in '.claude/skills', '.agents/skills') { Remove-Item -LiteralPath (Join-Path $script:Fixture $folder) -Recurse -Force }
        Write-OpenSpecSkills $script:Fixture '' ($script:Workflow | Where-Object { $_ -ne 'openspec-verify-change' })
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match "warning: \.claude/skills: The OpenSpec skill 'openspec-verify-change' is missing.*openspec config profile"
        $result.Text | Should -Match "warning: \.agents/skills: The OpenSpec skill 'openspec-verify-change' is missing"
        $result.Text | Should -Not -Match "'openspec-explore' is missing"
    }

    It 'warns for a missing workflow skill in one client folder only' {
        Remove-Item -LiteralPath (Join-Path $script:Fixture '.agents/skills/openspec-apply-change') -Recurse -Force
        $text = (Invoke-Check $script:Fixture).Text
        $text | Should -Match "warning: \.agents/skills: The OpenSpec skill 'openspec-apply-change' is missing"
        $text | Should -Not -Match "warning: \.claude/skills: The OpenSpec skill"
    }

    It 'does not count the router skill as a project skill, and does not warn for it' {
        Write-File $script:Fixture '.claude/skills/openspec/SKILL.md' "---`nname: openspec`nreferences: abc`n---`n`nRouter.`n"
        Write-File $script:Fixture '.agents/skills/openspec/SKILL.md' "---`nname: openspec`nreferences: abc`n---`n`nRouter.`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'warning: .*behind the CLI|no problems'
        $result.Text | Should -Not -Match 'is missing'
        $result.Text | Should -Not -Match 'name of a Crew'
    }

    It 'warns when only the router skill is present, and names every missing workflow skill' {
        foreach ($folder in '.claude/skills', '.agents/skills') { Remove-Item -LiteralPath (Join-Path $script:Fixture $folder) -Recurse -Force }
        Write-File $script:Fixture '.agents/skills/openspec/SKILL.md' "---`nname: openspec`n---`n"
        $text = (Invoke-Check $script:Fixture).Text
        foreach ($name in $script:Workflow) { $text | Should -Match "warning: \.agents/skills: The OpenSpec skill '$name' is missing" }
        $text | Should -Not -Match 'no OpenSpec skills'
    }

    It 'warns when openspec/config.yaml has no skillsScope: project' {
        Write-File $script:Fixture 'openspec/config.yaml' "schema: spec-driven`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match "warning: openspec/config\.yaml: .*skillsScope: project"
        Remove-Item -LiteralPath (Join-Path $script:Fixture 'openspec/config.yaml')
        (Invoke-Check $script:Fixture).Text | Should -Match "warning: openspec/config\.yaml: .*skillsScope: project"
        Write-File $script:Fixture 'openspec/config.yaml' "skillsScope: global`n"
        (Invoke-Check $script:Fixture).Text | Should -Match "warning: openspec/config\.yaml: .*skillsScope: project"
    }

    It 'does not ask for skillsScope when the repository has no OpenSpec skills' {
        foreach ($folder in '.claude/skills', '.agents/skills') { Remove-Item -LiteralPath (Join-Path $script:Fixture $folder) -Recurse -Force }
        Remove-Item -LiteralPath (Join-Path $script:Fixture 'openspec') -Recurse -Force
        $text = (Invoke-Check $script:Fixture).Text
        $text | Should -Match 'no OpenSpec skills'
        $text | Should -Not -Match 'skillsScope'
    }

    It 'does not report the order of the profile sections' {
        $path = Join-Path $script:Fixture '.agents/profile.md'
        $text = Get-Content -LiteralPath $path -Raw
        $text = $text.Replace("## Tests`n`nText.`n`n", '').Replace("## Safety`n`nText.`n`n", "## Safety`n`nText.`n`n## Tests`n`nText.`n`n")
        [System.IO.File]::WriteAllText($path, $text)
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
    }

    It 'treats every role and template that the build makes as a shadowed name' {
        $roles = @(Get-ChildItem -LiteralPath (Join-Path $script:Repo 'roles') -Filter '*.md' | ForEach-Object BaseName |
            Where-Object { $_ -notin 'contract', 'workflow', 'pm-output-style' })
        $roles | Should -Contain 'developer'
        $roles | Should -Contain 'pm'
        foreach ($name in $roles) { Write-File $script:Fixture ".claude/agents/$name.md" "---`nname: $name`n---`n" }
        $templates = @(Get-ChildItem -LiteralPath (Join-Path $script:Repo 'templates') -Filter '*.md' | ForEach-Object BaseName)
        $templates.Count | Should -BeGreaterThan 0
        foreach ($name in $templates) { Write-File $script:Fixture ".agents/templates/$name.md" "Text.`n" }
        $text = (Invoke-Check $script:Fixture).Text
        foreach ($name in $roles) { $text | Should -Match "\.claude/agents/$([regex]::Escape($name))\.md: .*name of a Crew role" }
        foreach ($name in $templates) { $text | Should -Match "\.agents/templates/$([regex]::Escape($name))\.md: .*name of a Crew template" }
    }

    It 'passes the headings and keys of the profile template and the example' {
        foreach ($source in 'templates/profile.md', 'docs/profile-example.md') {
            $root = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
            New-Item -ItemType Directory -Path $root | Out-Null
            Write-File $root '.agents/profile.md' (Get-Content -LiteralPath (Join-Path $script:Repo $source) -Raw)
            $text = (Invoke-Check $root).Text
            $text | Should -Not -Match 'error:' -Because $source
        }
    }

    It 'changes no file and leaves git status the same' {
        Write-File $script:Fixture '.claude/agents/developer.md' "---`nname: developer`n---`n"
        Write-File $script:Fixture '.agents/skills/pm/SKILL.md' "---`nname: pm`n---`n"
        $git = @('-C', $script:Fixture, '-c', 'user.name=Test', '-c', 'user.email=test@example.invalid', '-c', 'commit.gpgsign=false')
        $env:GIT_CONFIG_GLOBAL = [System.IO.Path]::GetTempFileName(); $env:GIT_CONFIG_SYSTEM = $env:GIT_CONFIG_GLOBAL
        try {
            & git @git init -q
            & git @git add -A
            & git @git commit -q -m fixture
            Write-File $script:Fixture 'untracked.txt' "Not committed.`n"
            $hashBefore = Get-TreeHash $script:Fixture
            $statusBefore = (& git @git status --porcelain) -join "`n"
            Invoke-Check $script:Fixture | Out-Null
            Get-TreeHash $script:Fixture | Should -BeExactly $hashBefore
            ((& git @git status --porcelain) -join "`n") | Should -BeExactly $statusBefore
        } finally {
            Remove-Item -LiteralPath $env:GIT_CONFIG_GLOBAL -Force -ErrorAction SilentlyContinue
            Remove-Item Env:GIT_CONFIG_GLOBAL, Env:GIT_CONFIG_SYSTEM
        }
    }

    It 'warns for an open change whose ledger is older, and names the migrate command' {
        Write-File $script:Fixture 'openspec/changes/stage-and-commit/reports/findings.md' "# Findings: x`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'warning: openspec/changes/stage-and-commit: .*Run: crew\.ps1 migrate openspec/changes/stage-and-commit'
    }

    It 'warns for an open change with reports and no ledger' {
        Write-File $script:Fixture 'openspec/changes/demo/reports/qa-001.md' "# QA`n"
        (Invoke-Check $script:Fixture).Text | Should -Match 'warning: openspec/changes/demo: .*migrate openspec/changes/demo'
    }

    It 'reports no ledger problem for a current ledger or for no reports' {
        $first = Get-Content -LiteralPath (Join-Path $script:Repo 'templates/ledger.md') -TotalCount 1
        Write-File $script:Fixture 'openspec/changes/current/reports/ledger.md' "$first`n`n# Ledger: current`n"
        Write-File $script:Fixture 'openspec/changes/fresh/proposal.md' "Proposal.`n"
        New-Item -ItemType Directory -Path (Join-Path $script:Fixture 'openspec/changes/empty/reports') | Out-Null
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'no problems'
    }

    It 'warns for a ledger whose first line is another version' {
        Write-File $script:Fixture 'openspec/changes/old/reports/ledger.md' "Ledger format: 0`n"
        (Invoke-Check $script:Fixture).Text | Should -Match 'warning: openspec/changes/old: '
    }

    It 'warns for a Stage line with no stage, and shows the expected start' {
        $first = Get-Content -LiteralPath (Join-Path $script:Repo 'templates/ledger.md') -TotalCount 1
        Write-File $script:Fixture 'openspec/changes/closed/reports/ledger.md' "$first`n`n# Ledger: closed`n`n## Now`n`n- Stage: Closed; merged into main`n`n## History`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'warning: openspec/changes/closed: .*Stage line.*Gate A.*Closed; merged'
    }

    It 'reports no Stage problem for a Stage line with its stage or a gate' {
        $first = Get-Content -LiteralPath (Join-Path $script:Repo 'templates/ledger.md') -TotalCount 1
        Write-File $script:Fixture 'openspec/changes/one/reports/ledger.md' "$first`n`n## Now`n`n- Stage: 3. Review of group 2 (QA 3 running)`n"
        Write-File $script:Fixture 'openspec/changes/two/reports/ledger.md' "$first`n`n## Now`n`n- Stage: Gate B; waits for push`n"
        Write-File $script:Fixture 'openspec/changes/three/reports/ledger.md' "$first`n`n## Now`n`n- Stage: 6. Close; waiting for the pull request https://example.invalid/pr/1`n"
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
    }

    It 'ignores a fenced Now heading with a bad Stage line in another section' {
        $first = Get-Content -LiteralPath (Join-Path $script:Repo 'templates/ledger.md') -TotalCount 1
        $fence = '```'
        Write-File $script:Fixture 'openspec/changes/one/reports/ledger.md' "$first`n`n## Now`n`n- Stage: 3. Review`n`n## Before format 1`n`n$fence`n## Now`n`n- Stage: Closed`n$fence`n"
        (Invoke-Check $script:Fixture).Text | Should -Not -Match 'Stage line'
    }

    It 'does not look at the Stage line of an archived change' {
        $first = Get-Content -LiteralPath (Join-Path $script:Repo 'templates/ledger.md') -TotalCount 1
        Write-File $script:Fixture 'openspec/changes/archive/2026-01-01-done/reports/ledger.md' "$first`n`n## Now`n`n- Stage: Closed`n"
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
    }

    Context 'the base branch' {
        BeforeEach {
            $script:GitArgs = @('-C', $script:Fixture, '-c', 'user.name=Test', '-c', 'user.email=test@example.invalid', '-c', 'commit.gpgsign=false')
            $env:GIT_CONFIG_GLOBAL = [System.IO.Path]::GetTempFileName(); $env:GIT_CONFIG_SYSTEM = $env:GIT_CONFIG_GLOBAL
        }
        AfterEach {
            Remove-Item -LiteralPath $env:GIT_CONFIG_GLOBAL -Force -ErrorAction SilentlyContinue
            Remove-Item Env:GIT_CONFIG_GLOBAL, Env:GIT_CONFIG_SYSTEM
        }

        It 'warns for a branch name with a typing error, and exits with success' {
            Write-Profile $script:Fixture ($script:ValidSettings -replace '"defaultBranch": "main"', '"defaultBranch": "devlop"')
            & git @script:GitArgs init -q -b main
            & git @script:GitArgs commit -q --allow-empty -m one
            & git @script:GitArgs branch develop
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 0
            $result.Text | Should -Match "warning: .*devlop"
        }

        It 'reports no problem for a local branch or a branch of origin' {
            Write-Profile $script:Fixture ($script:ValidSettings -replace '"defaultBranch": "main"', '"defaultBranch": "develop"')
            & git @script:GitArgs init -q -b main
            & git @script:GitArgs commit -q --allow-empty -m one
            (Invoke-Check $script:Fixture).Text | Should -Match 'develop'
            & git @script:GitArgs update-ref refs/remotes/origin/develop HEAD
            (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
        }

        It 'reports no base branch problem outside a Git repository' {
            Write-Profile $script:Fixture ($script:ValidSettings -replace '"defaultBranch": "main"', '"defaultBranch": "devlop"')
            (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
        }

        It 'checks a worktree, where .git is a file' {
            Write-Profile $script:Fixture ($script:ValidSettings -replace '"defaultBranch": "main"', '"defaultBranch": "devlop"')
            & git @script:GitArgs init -q -b main
            & git @script:GitArgs commit -q --allow-empty -m one
            $tree = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
            & git @script:GitArgs worktree add -q $tree -b side
            Test-Path -LiteralPath (Join-Path $tree '.git') -PathType Leaf | Should -BeTrue
            Write-Profile $tree ($script:ValidSettings -replace '"defaultBranch": "main"', '"defaultBranch": "devlop"')
            Write-OpenSpecSkills $tree
            Write-File $tree 'openspec/config.yaml' "skillsScope: project`n"
            Write-File $tree '.claude/agents/importer.md' "---`nname: importer`n---`n"
            (Invoke-Check $tree).Text | Should -Match 'warning: .*devlop'
        }
    }

    Context 'the pull request entries of commits' {
        BeforeAll {
            # The valid profile with these entries added to commits. Its skills list holds 'fixtures' only.
            function Invoke-CommitsCheck([string]$Entries) {
                Write-Profile $script:Fixture ($script:ValidSettings -replace '"ciCheck": "Validate"', "`"ciCheck`": `"Validate`", $Entries")
                return Invoke-Check $script:Fixture
            }
        }

        It 'lists the allowed values of commits.flow for a typing error' {
            $result = Invoke-CommitsCheck '"flow": "pullrequest"'
            $result.Code | Should -Be 1
            $result.Text | Should -Match "error: \.agents/profile\.md: commits\.flow is 'pullrequest'\. Use one of: merge, pull-request"
        }

        It 'says to register or remove a pull request skill that is not registered' {
            foreach ($value in '"team-pr"', '"Fixtures"', '1') {
                $result = Invoke-CommitsCheck "`"flow`": `"pull-request`", `"pullRequestSkill`": $value"
                $result.Code | Should -Be 1 -Because $value
                $result.Text | Should -Match "error: \.agents/profile\.md: commits\.pullRequestSkill is .*Register the skill in 'skills', or remove the entry" -Because $value
                $result.Text | Should -Not -Match 'needs the pull-request flow' -Because $value
            }
        }

        It 'says standing approval needs the pull-request flow, with no flow and with merge' {
            foreach ($entries in '"pullRequestApproval": "standing"', '"flow": "merge", "pullRequestApproval": "standing"') {
                $result = Invoke-CommitsCheck $entries
                $result.Code | Should -Be 1 -Because $entries
                $result.Text | Should -Match "error: \.agents/profile\.md: commits\.pullRequestApproval needs the pull-request flow\. Set commits\.flow to 'pull-request', or remove the entry" -Because $entries
            }
            $result = Invoke-CommitsCheck '"pullRequestSkill": "fixtures"'
            $result.Code | Should -Be 1
            $result.Text | Should -Match 'commits\.pullRequestSkill needs the pull-request flow'
        }

        It 'lists ask and standing for an unknown approval value' {
            $result = Invoke-CommitsCheck '"flow": "pull-request", "pullRequestApproval": "always"'
            $result.Code | Should -Be 1
            $result.Text | Should -Match "error: \.agents/profile\.md: commits\.pullRequestApproval is 'always'\. Use one of: ask, standing"
        }

        It 'accepts a registered skill and an approval value with the pull-request flow' {
            foreach ($approval in 'standing', 'ask') {
                $result = Invoke-CommitsCheck "`"flow`": `"pull-request`", `"pullRequestSkill`": `"fixtures`", `"pullRequestApproval`": `"$approval`""
                $result.Code | Should -Be 0 -Because $result.Text
                $result.Text | Should -Match 'no problems' -Because $result.Text
            }
        }
    }

    It 'reports nothing for archived changes' {
        Write-File $script:Fixture 'openspec/changes/archive/2026-01-01-done/reports/findings.md' "# Findings: x`n"
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
    }

    It 'skips an archive folder whatever the letter case' {
        Write-File $script:Fixture 'openspec/changes/ARCHIVE/2026-01-01-done/reports/findings.md' "# Findings: x`n"
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
    }

    It 'gives a usage error with exit code 2' {
        (& pwsh -NoProfile -File $script:Script 2>&1 | Out-String) | Should -Match 'Usage'
        $LASTEXITCODE | Should -Be 2
        & pwsh -NoProfile -File $script:Script frobnicate $script:Fixture 2>&1 | Out-Null
        $LASTEXITCODE | Should -Be 2
        & pwsh -NoProfile -File $script:Script check (Join-Path $script:Work 'does-not-exist') 2>&1 | Out-Null
        $LASTEXITCODE | Should -Be 2
    }
}

Describe 'crew check: a profile that is still the template' {
    BeforeAll {
        $script:Template = (Get-Content -LiteralPath (Join-Path $script:Repo 'templates/profile.md') -Raw).Replace("`r`n", "`n")
    }
    BeforeEach { $script:Fixture = New-Fixture }

    It 'warns for a copy of the template, whatever the line endings and trailing spaces' {
        # The template registers its own example role, not the fixture's.
        Remove-Item -LiteralPath (Join-Path $script:Fixture '.claude/agents') -Recurse
        $text = ($script:Template -split "`n" | ForEach-Object { "$_  " }) -join "`r`n"
        [System.IO.File]::WriteAllText((Join-Path $script:Fixture '.agents/profile.md'), $text)
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0 -Because $result.Text
        $result.Text | Should -Match 'warning: \.agents/profile\.md: The profile is still the template\. Fill every section'
    }

    It 'reports no template warning when one section has its own text' {
        Write-File $script:Fixture '.agents/profile.md' $script:Template.Replace("## Safety`n", "## Safety`n`nNever touch the real data.`n")
        (Invoke-Check $script:Fixture).Text | Should -Not -Match 'still the template'
    }

    It 'warns for a new profile with a filled base branch' {
        Remove-Item -LiteralPath (Join-Path $script:Fixture '.claude/agents') -Recurse
        $filled = $script:Template.Replace('"defaultBranch": "main"', '"defaultBranch": "develop"')
        $filled | Should -Not -BeExactly $script:Template
        Write-File $script:Fixture '.agents/profile.md' $filled
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0 -Because $result.Text
        $result.Text | Should -Match 'warning: \.agents/profile\.md: The profile is still the template\. Fill every section'
    }
}

Describe 'crew check: a settings file that sets agent' {
    BeforeEach {
        $script:Fixture = New-Fixture
        $script:UserHome = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $script:UserHome | Out-Null
        $script:HomeBefore = @{ HOME = $env:HOME; USERPROFILE = $env:USERPROFILE }
        $env:HOME = $script:UserHome
        $env:USERPROFILE = $script:UserHome
    }
    AfterEach {
        foreach ($key in $script:HomeBefore.Keys) { [Environment]::SetEnvironmentVariable($key, $script:HomeBefore[$key]) }
    }

    It 'warns once for the user''s file, and names the file and the agent' {
        Write-File $script:UserHome '.claude/settings.json' '{ "agent": "lead" }'
        Write-File $script:Fixture '.claude/settings.json' '{ "model": "opus" }'
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0 -Because $result.Text
        @([regex]::Matches($result.Text, "'agent'")).Count | Should -Be 1
        $result.Text | Should -Match "warning: ~/\.claude/settings\.json: The setting 'agent' names 'lead'.*may then not be the PM"
    }

    It 'lets an empty value in the local file decide' {
        Write-File $script:UserHome '.claude/settings.json' '{ "agent": "lead" }'
        Write-File $script:Fixture '.claude/settings.json' '{ "agent": "team" }'
        Write-File $script:Fixture '.claude/settings.local.json' '{ "agent": "" }'
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
    }

    It 'takes the first file that has the key: local, then project' {
        Write-File $script:UserHome '.claude/settings.json' '{ "agent": "lead" }'
        Write-File $script:Fixture '.claude/settings.json' '{ "agent": "team" }'
        $text = (Invoke-Check $script:Fixture).Text
        $text | Should -Match "warning: \.claude/settings\.json: .*'team'"
        $text | Should -Not -Match "'lead'"
        Write-File $script:Fixture '.claude/settings.local.json' '{ "agent": "mine" }'
        $text = (Invoke-Check $script:Fixture).Text
        $text | Should -Match "warning: \.claude/settings\.local\.json: .*'mine'"
        $text | Should -Not -Match "'team'"
    }

    It 'reports no agent warning when no file has the key' {
        Write-File $script:UserHome '.claude/settings.json' '{ "model": "opus" }'
        Write-File $script:Fixture '.claude/settings.local.json' '{}'
        (Invoke-Check $script:Fixture).Text | Should -Match 'no problems'
    }

    It 'goes on to the next file when a file is not a JSON object' {
        Write-File $script:UserHome '.claude/settings.json' '{ "agent": "lead" }'
        Write-File $script:Fixture '.claude/settings.local.json' '{ not json'
        foreach ($content in '[ { "agent": "x" } ]', '') {
            Write-File $script:Fixture '.claude/settings.json' $content
            $result = Invoke-Check $script:Fixture
            $result.Code | Should -Be 0 -Because $result.Text
            $result.Text | Should -Match "warning: ~/\.claude/settings\.json: .*'lead'"
        }
    }
}

Describe 'crew check: overlay mode' {
    BeforeAll {
        # The overlay subcommand registers an OpenSpec store: keep the registry, config and home folders in the temporary folder.
        $script:OvSaved = @{}
        $script:OvEnv = @{
            XDG_CONFIG_HOME = (Join-Path $script:Work 'xdg-config')
            XDG_DATA_HOME   = (Join-Path $script:Work 'xdg-data')
            HOME            = (Join-Path $script:Work 'home')
            USERPROFILE     = (Join-Path $script:Work 'home')
            CODEX_HOME      = (Join-Path $script:Work 'home/.codex')
            OPENSPEC_TELEMETRY = '0'
        }
        foreach ($key in $script:OvEnv.Keys) {
            $script:OvSaved[$key] = [Environment]::GetEnvironmentVariable($key)
            [Environment]::SetEnvironmentVariable($key, $script:OvEnv[$key])
        }
        foreach ($dir in 'xdg-config', 'xdg-data', 'home') { New-Item -ItemType Directory -Force -Path (Join-Path $script:Work $dir) | Out-Null }

        function Invoke-OvGit([string]$Folder, [string[]]$GitArgs) {
            $out = & git -C $Folder @GitArgs 2>&1
            if ($LASTEXITCODE -ne 0) { throw "git $($GitArgs -join ' ') failed: $out" }
        }

        # A repository with one commit, set up with `crew overlay`. Returns the checkout and the overlay folder.
        # The profile gets one line of its own; -Template leaves it as `crew overlay` wrote it.
        function New-OverlayCase([switch]$Template) {
            $case = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
            $name = 'r' + [guid]::NewGuid().ToString('N').Substring(0, 8)
            $repo = Join-Path $case $name
            New-Item -ItemType Directory -Force -Path $repo | Out-Null
            Invoke-OvGit $repo @('init', '-q', '-b', 'main')
            Invoke-OvGit $repo @('config', 'user.email', 'test@example.invalid')
            Invoke-OvGit $repo @('config', 'user.name', 'Test')
            [System.IO.File]::WriteAllText((Join-Path $repo 'README.md'), "Team repository.`n")
            Invoke-OvGit $repo @('add', '-A')
            Invoke-OvGit $repo @('commit', '-q', '-m', 'Start')
            $root = Join-Path $case 'agent-work'
            $out = & pwsh -NoProfile -File $script:Script overlay $repo -OverlayRoot $root 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw "crew overlay failed: $out" }
            $overlay = Join-Path $root $name
            if (-not $Template) {
                $profileFile = Join-Path $overlay 'profile.md'
                $filled = (Get-Content -LiteralPath $profileFile -Raw) -replace '(?m)^## Product\r?$', "## Product`n`nOur product."
                [System.IO.File]::WriteAllText($profileFile, $filled)
            }
            return [pscustomobject]@{ Repo = $repo; Overlay = $overlay }
        }
    }

    AfterAll {
        foreach ($key in $script:OvSaved.Keys) { [Environment]::SetEnvironmentVariable($key, $script:OvSaved[$key]) }
    }

    It 'a clean overlay reports no problem' {
        $c = New-OverlayCase
        $r = Invoke-Check $c.Repo
        $r.Text | Should -Match 'no problems' -Because $r.Text
        $r.Code | Should -Be 0
    }

    It 'a new overlay, with the profile still the template, gets a warning and exits with success' {
        $c = New-OverlayCase -Template
        $r = Invoke-Check $c.Repo
        $r.Code | Should -Be 0 -Because $r.Text
        $r.Text | Should -Match ([regex]::Escape("warning: $(Join-Path $c.Overlay 'profile.md'): ") + 'The profile is still the template\. Fill every section')
    }

    It 'takes a project add-on from the overlay, in the main checkout and in a worktree, with no copy' {
        $c = New-OverlayCase
        Write-File $c.Overlay 'addons/release-notes/addon.md' "---`nname: release-notes`ndescription: d`nreaders: pm`n---`n`nRules.`n"
        $profile = Join-Path $c.Overlay 'profile.md'
        [System.IO.File]::WriteAllText($profile, (Get-Content -LiteralPath $profile -Raw).Replace('"addons": []', '"addons": ["release-notes"]'))
        (Get-Content -LiteralPath $profile -Raw) | Should -Match '"addons": \["release-notes"\]'
        $r = Invoke-Check $c.Repo
        $r.Text | Should -Match 'no problems' -Because $r.Text

        $tree = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        Invoke-OvGit $c.Repo @('worktree', 'add', '-q', $tree, '-b', 'side')
        $out = & pwsh -NoProfile -File $script:Script overlay $tree -OverlayRoot (Split-Path -Parent $c.Overlay) 2>&1 | Out-String
        $LASTEXITCODE | Should -Be 0 -Because $out
        $r = Invoke-Check $tree
        $r.Text | Should -Match 'no problems' -Because $r.Text
        Test-Path -LiteralPath (Join-Path $c.Repo '.agents/addons') | Should -BeFalse
        Test-Path -LiteralPath (Join-Path $tree '.agents/addons') | Should -BeFalse
    }

    It 'names an overlay add-on with a wrong name by its absolute path' {
        $c = New-OverlayCase
        Write-File $c.Overlay 'addons/notes/addon.md' "---`nname: note`ndescription: d`nreaders: pm`n---`n"
        $r = Invoke-Check $c.Repo
        $r.Code | Should -Be 1
        $file = Join-Path $c.Overlay 'addons' 'notes' 'addon.md'
        $r.Text | Should -Match ([regex]::Escape("error: ${file}: The front matter name 'note'"))
    }

    It 'reports a Crew add-on name in the overlay' {
        $c = New-OverlayCase
        Write-File $c.Overlay 'addons/azure/addon.md' "---`nname: azure`ndescription: d`nreaders: pm`n---`n"
        $r = Invoke-Check $c.Repo
        $r.Code | Should -Be 1
        $folder = Join-Path $c.Overlay 'addons' 'azure'
        $r.Text | Should -Match ([regex]::Escape("error: ${folder}: The name 'azure' is the name of a Crew addon"))
    }

    It 'reports an .agents/addons folder left in the checkout, tracked or not' {
        $c = New-OverlayCase
        Write-File $c.Repo '.agents/addons/notes/addon.md' "---`nname: notes`ndescription: d`nreaders: pm`n---`n"
        $expected = 'error: \.agents/addons: .*Move the add-ons of this folder to ''' + [regex]::Escape((Join-Path $c.Overlay 'addons'))
        $r = Invoke-Check $c.Repo
        $r.Code | Should -Be 1
        $r.Text | Should -Match $expected
        Invoke-OvGit $c.Repo @('add', '-f', '.agents/addons')
        $r = Invoke-Check $c.Repo
        $r.Code | Should -Be 1
        $r.Text | Should -Match $expected
    }

    It 'does not take an add-on from the checkout' {
        $c = New-OverlayCase
        Write-File $c.Repo '.agents/addons/notes/addon.md' "---`nname: notes`ndescription: d`nreaders: pm`n---`n"
        $profile = Join-Path $c.Overlay 'profile.md'
        [System.IO.File]::WriteAllText($profile, (Get-Content -LiteralPath $profile -Raw).Replace('"addons": []', '"addons": ["notes"]'))
        $r = Invoke-Check $c.Repo
        $r.Text | Should -Match "The add-on 'notes' is in 'addons', but neither"
    }

    It 'reads the profile from the overlay and names it by its absolute path' {
        $c = New-OverlayCase
        $profile = Join-Path $c.Overlay 'profile.md'
        $text = Get-Content -LiteralPath $profile -Raw
        [System.IO.File]::WriteAllText($profile, $text.Replace('## Safety', '## Safe'))
        $r = Invoke-Check $c.Repo
        $r.Code | Should -Be 1
        $r.Text | Should -Match ([regex]::Escape("error: $profile") + ": The required section '## Safety'")
    }

    It 'reports an error for each tracked Crew file' {
        $c = New-OverlayCase
        Write-File $c.Repo '.agents/profile.md' "Tracked.`n"
        Write-File $c.Repo 'openspec/config.yaml' "schema: spec-driven`n"
        Invoke-OvGit $c.Repo @('add', '-f', '.agents/profile.md', 'openspec/config.yaml')
        $r = Invoke-Check $c.Repo
        $r.Code | Should -Be 1
        $r.Text | Should -Match 'error: \.agents/profile\.md: The repository tracks this Crew file'
        $r.Text | Should -Match 'error: openspec: The repository tracks 1 file'
    }

    It 'warns about a worktree that was not set up, and says to run crew overlay' {
        $c = New-OverlayCase
        $tree = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        Invoke-OvGit $c.Repo @('worktree', 'add', '-q', $tree, '-b', 'side')
        $r = Invoke-Check $tree
        $r.Code | Should -Be 0 -Because $r.Text
        $r.Text | Should -Match 'warning: \.claude/settings\.local\.json: .*Run crew overlay in this checkout'
        $r.Text | Should -Match 'warning: AGENTS\.override\.md: '
        # After the setup, the worktree is clean.
        $out = & pwsh -NoProfile -File $script:Script overlay $tree -OverlayRoot (Split-Path -Parent $c.Overlay) 2>&1 | Out-String
        $LASTEXITCODE | Should -Be 0 -Because $out
        (Invoke-Check $tree).Text | Should -Match 'no problems'
    }

    It 'the version check says to run crew overlay when the store lacks one skill, or all of them' {
        $c = New-OverlayCase
        $skills = Join-Path $c.Overlay 'store/.claude/skills'
        Remove-Item -LiteralPath (Join-Path $skills 'openspec-explore') -Recurse -Force
        $r = Invoke-Check $c.Repo
        $r.Text | Should -Match "warning: .*: The overlay store lacks the OpenSpec skill 'openspec-explore'.*Run crew overlay in this checkout" -Because $r.Text
        Get-ChildItem -LiteralPath $skills -Directory | Remove-Item -Recurse -Force
        Remove-Item -LiteralPath (Join-Path $c.Overlay 'store/.agents/skills') -Recurse -Force -ErrorAction SilentlyContinue
        $r = Invoke-Check $c.Repo
        $r.Text | Should -Match 'warning: .*: The overlay store has no OpenSpec skills\. Run crew overlay in this checkout' -Because $r.Text
    }

    It 'reads the ledgers of the overlay store' {
        $c = New-OverlayCase
        Write-File $c.Overlay 'store/openspec/changes/demo/reports/findings.md' "# Findings: x`n"
        $r = Invoke-Check $c.Repo
        $r.Text | Should -Match 'warning: [^\r\n]*store[\\/]openspec[\\/]changes[\\/]demo: '
        $r.Text | Should -Match 'crew\.ps1 migrate'
    }

    It 'reports a commits.flow typing error and lists the allowed values' {
        $c = New-OverlayCase
        $profile = Join-Path $c.Overlay 'profile.md'
        $text = Get-Content -LiteralPath $profile -Raw
        $text | Should -Match '"commits": \{'
        [System.IO.File]::WriteAllText($profile, ($text -replace '"commits": \{', '"commits": { "flow": "pullrequest",'))
        $r = Invoke-Check $c.Repo
        $r.Code | Should -Be 1
        $r.Text | Should -Match "error: .*commits\.flow is 'pullrequest'\. Use one of: merge, pull-request"
    }

    It 'accepts both flow values without overlay mode' {
        foreach ($flow in 'merge', 'pull-request', 'pullrequest') {
            $root = New-Fixture
            Write-Profile $root ($script:ValidSettings -replace '"ciCheck": "Validate"', "`"ciCheck`": `"Validate`", `"flow`": `"$flow`"")
            $r = Invoke-Check $root
            if ($flow -eq 'pullrequest') { $r.Code | Should -Be 1; $r.Text | Should -Match 'commits\.flow' }
            else { $r.Text | Should -Match 'no problems' -Because $r.Text }
        }
    }
}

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

    function Write-OpenSpecSkills([string]$Root, [string]$Version = $script:Pin) {
        foreach ($folder in '.claude/skills', '.agents/skills') {
            Write-File $Root "$folder/openspec-propose/SKILL.md" "---`nname: openspec-propose`nmetadata:`n  author: openspec`n  generatedBy: `"$Version`"`n---`n`nBody.`n"
        }
    }

    # A clean repository: a valid profile, one registered role, skills at the pinned version.
    function New-Fixture {
        $root = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $root | Out-Null
        Write-Profile $root
        Write-File $root '.claude/agents/importer.md' "---`nname: importer`n---`n`nRole.`n"
        Write-OpenSpecSkills $root
        return $root
    }

    function Invoke-Check([string]$Root, [string]$CliVersion = $script:Pin) {
        $text = & pwsh -NoProfile -File $script:Script check $Root -OpenSpecVersion $CliVersion 2>&1 | Out-String
        return @{ Code = $LASTEXITCODE; Text = $text }
    }

    function Get-TreeHash([string]$Root) {
        $hashes = Get-ChildItem -LiteralPath $Root -Recurse -File -Force | Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' } |
            Sort-Object FullName | ForEach-Object { "$([System.IO.Path]::GetRelativePath($Root, $_.FullName)) $((Get-FileHash -LiteralPath $_.FullName).Hash)" }
        return $hashes -join "`n"
    }
}

AfterAll {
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
        $text = & pwsh -NoProfile -File (Join-Path $kit 'scripts/crew.ps1') check $script:Fixture -OpenSpecVersion $script:Pin 2>&1 | Out-String
        $text | Should -Match 'error: \.agents/addons/brand-new: .*name of a Crew addon'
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

    It 'warns that the version is unknown for an OpenSpec skill without generatedBy' {
        Write-File $script:Fixture '.claude/skills/openspec-propose/SKILL.md' "---`nname: openspec-propose`n---`n`nBody.`n"
        Write-File $script:Fixture '.agents/skills/openspec-propose/SKILL.md' "---`nname: openspec-propose`n  generatedBy: `"beta`"`n---`n"
        $result = Invoke-Check $script:Fixture
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'warning: \.claude/skills/openspec-propose/SKILL\.md: .*version is unknown'
        $result.Text | Should -Match 'warning: \.agents/skills/openspec-propose/SKILL\.md: .*version is unknown'
        $result.Text | Should -Not -Match 'no OpenSpec skills'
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

# Tests for scripts/build.ps1. Each test builds a temporary copy of the sources, never the real tree.

BeforeAll {
    $script:Repo = Split-Path -Parent $PSScriptRoot
    $script:Work = Join-Path ([System.IO.Path]::GetTempPath()) ("crew-build-tests-" + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $script:Work | Out-Null

    function Invoke-CrewBuild([string]$Root, [switch]$Verify) {
        $arguments = @('-NoProfile', '-File', (Join-Path $Root 'scripts/build.ps1'), '-Root', $Root)
        if ($Verify) { $arguments += '-Verify' }
        $text = & pwsh @arguments 2>&1 | Out-String
        return @{ Code = $LASTEXITCODE; Text = $text }
    }

    function Get-TreeHash([string]$Root) {
        $hashes = [ordered]@{}
        Get-ChildItem -LiteralPath $Root -Recurse -File | Sort-Object FullName | ForEach-Object {
            $hashes[[System.IO.Path]::GetRelativePath($Root, $_.FullName)] = (Get-FileHash -LiteralPath $_.FullName).Hash
        }
        return ($hashes.GetEnumerator() | ForEach-Object { "$($_.Key) $($_.Value)" }) -join "`n"
    }

    # A pristine copy of the sources, built once.
    $script:Pristine = Join-Path $script:Work 'pristine'
    New-Item -ItemType Directory -Path $script:Pristine | Out-Null
    foreach ($folder in 'roles', 'templates', 'addons', 'policies', 'skills', 'scripts') {
        Copy-Item -LiteralPath (Join-Path $script:Repo $folder) -Destination $script:Pristine -Recurse
    }
    Copy-Item -LiteralPath (Join-Path $script:Repo 'openspec-version.txt') -Destination $script:Pristine
    New-Item -ItemType Directory -Path (Join-Path $script:Pristine 'docs') | Out-Null
    Copy-Item -LiteralPath (Join-Path $script:Repo 'docs/how-to.md') -Destination (Join-Path $script:Pristine 'docs')
    Copy-Item -LiteralPath (Join-Path $script:Repo 'docs/ledger.md') -Destination (Join-Path $script:Pristine 'docs')
    New-Item -ItemType Directory -Path (Join-Path $script:Pristine 'plugin/.claude-plugin') | Out-Null
    Copy-Item -LiteralPath (Join-Path $script:Repo 'plugin/.claude-plugin/plugin.json') -Destination (Join-Path $script:Pristine 'plugin/.claude-plugin')
    New-Item -ItemType Directory -Path (Join-Path $script:Pristine 'opsx/.claude-plugin') | Out-Null
    Copy-Item -LiteralPath (Join-Path $script:Repo 'opsx/.claude-plugin/plugin.json') -Destination (Join-Path $script:Pristine 'opsx/.claude-plugin')
    $first = Invoke-CrewBuild $script:Pristine
    if ($first.Code -ne 0) { throw "The first build failed: $($first.Text)" }
}

AfterAll {
    Remove-Item -LiteralPath $script:Work -Recurse -Force -ErrorAction SilentlyContinue
}

Describe 'build.ps1' {
    BeforeEach {
        $script:Tree = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        Copy-Item -LiteralPath $script:Pristine -Destination $script:Tree -Recurse
    }

    It 'makes one opsx command for each of the 12 workflow skills, with its skill name and the arguments' {
        $expected = [ordered]@{
            'propose' = 'openspec-propose'; 'explore' = 'openspec-explore'; 'new' = 'openspec-new-change'
            'continue' = 'openspec-continue-change'; 'apply' = 'openspec-apply-change'; 'update' = 'openspec-update-change'
            'ff' = 'openspec-ff-change'; 'sync' = 'openspec-sync-specs'; 'archive' = 'openspec-archive-change'
            'bulk-archive' = 'openspec-bulk-archive-change'; 'verify' = 'openspec-verify-change'; 'onboard' = 'openspec-onboard'
        }
        @(Get-ChildItem -LiteralPath (Join-Path $script:Tree 'opsx/commands') -File).Count | Should -Be 12
        foreach ($name in $expected.Keys) {
            $text = Get-Content -LiteralPath (Join-Path $script:Tree "opsx/commands/$name.md") -Raw
            $text | Should -Match '(?m)^description: .+' -Because $name
            $text | Should -Match ('`' + [regex]::Escape($expected[$name]) + '` skill') -Because $name
            $text | Should -Match '\$ARGUMENTS' -Because $name
            $text | Should -Match 'not installed' -Because $name
            $text | Should -Match '(?m)^disable-model-invocation: true\r?$' -Because $name
        }
    }

    It 'fails verify after an opsx command file is edited by hand' {
        Add-Content -LiteralPath (Join-Path $script:Tree 'opsx/commands/propose.md') -Value 'Edited by hand.'
        $result = Invoke-CrewBuild $script:Tree -Verify
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'opsx/commands/propose\.md'
    }

    It 'changes no file on a second run' {
        $before = Get-TreeHash $script:Tree
        (Invoke-CrewBuild $script:Tree).Code | Should -Be 0
        Get-TreeHash $script:Tree | Should -BeExactly $before
    }

    It 'verifies a built tree' {
        $result = Invoke-CrewBuild $script:Tree -Verify
        $result.Code | Should -Be 0
    }

    It 'fails verify after a source role file is edited' {
        Add-Content -LiteralPath (Join-Path $script:Tree 'roles/developer.md') -Value 'One more rule.'
        $result = Invoke-CrewBuild $script:Tree -Verify
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'plugin/agents/developer\.md'
        $result.Text | Should -Match 'codex/agents/crew-developer\.toml'
    }

    It 'fails verify after a generated file is edited' {
        Add-Content -LiteralPath (Join-Path $script:Tree 'plugin/roles/workflow.md') -Value 'Edited by hand.'
        $result = Invoke-CrewBuild $script:Tree -Verify
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'plugin/roles/workflow\.md'
    }

    It 'fails verify when a generated file is deleted' {
        Remove-Item -LiteralPath (Join-Path $script:Tree 'codex/skills/crew-pm/SKILL.md')
        $result = Invoke-CrewBuild $script:Tree -Verify
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'codex/skills/crew-pm/SKILL\.md'
    }

    It 'gives the Claude Code agent and the Codex role the same instructions' {
        $claude = Get-Content -LiteralPath (Join-Path $script:Tree 'plugin/agents/developer.md') -Raw
        $claudeBody = ($claude -split '-->\r?\n', 2)[1].Trim()
        $toml = Get-Content -LiteralPath (Join-Path $script:Tree 'codex/agents/crew-developer.toml') -Raw
        $null = $toml -match "(?s)developer_instructions = '''\r?\n(.*?)\r?\n'''"
        $codexBody = $Matches[1].Trim()
        $claudeBody | Should -Match '\$\{CLAUDE_PLUGIN_ROOT\}'
        $claudeBody.Replace('${CLAUDE_PLUGIN_ROOT}', '~/.crew') | Should -BeExactly $codexBody
    }

    It 'leaves no placeholder in any output and no plugin variable in the output style' {
        $files = Get-ChildItem -LiteralPath (Join-Path $script:Tree 'plugin'), (Join-Path $script:Tree 'codex') -Recurse -File |
            Where-Object { $_.Name -ne 'plugin.json' }
        foreach ($file in $files) {
            Get-Content -LiteralPath $file.FullName -Raw | Should -Not -Match '\{\{crew\}\}'
        }
        Get-Content -LiteralPath (Join-Path $script:Tree 'plugin/output-styles/pm.md') -Raw |
            Should -Not -Match '\$\{CLAUDE_PLUGIN_ROOT\}'
    }

    It 'marks each generated file and names sources that exist' {
        $files = Get-ChildItem -LiteralPath (Join-Path $script:Tree 'plugin'), (Join-Path $script:Tree 'codex'), (Join-Path $script:Tree 'opsx') -Recurse -File |
            Where-Object { $_.Name -notin 'plugin.json', 'openspec-version.txt' } |   # the pin holds only the version
            Where-Object { $_.Directory.Name -ne 'templates' -and $_.Directory.Name -ne 'policies' -and $_.Name -ne 'addon.md' }   # templates, add-ons and policies are copied with no mark
        $files.Count | Should -BeGreaterThan 10
        foreach ($file in $files) {
            $text = Get-Content -LiteralPath $file.FullName -Raw
            $found = $text -match 'Generated by scripts/build\.ps1 from (.+?)\. Do not edit'
            $found | Should -BeTrue -Because "$($file.Name) carries the generated mark"
            foreach ($source in $Matches[1] -split ', ') {
                Test-Path -LiteralPath (Join-Path $script:Tree $source) | Should -BeTrue -Because "$($file.Name) names $source"
            }
        }
    }

    It 'copies the OpenSpec version pin unchanged into both client folders' {
        $source = Join-Path $script:Tree 'openspec-version.txt'
        foreach ($copy in 'plugin/openspec-version.txt', 'codex/crew/openspec-version.txt') {
            $path = Join-Path $script:Tree $copy
            Test-Path -LiteralPath $path | Should -BeTrue -Because "$copy exists"
            [System.IO.File]::ReadAllBytes($path) | Should -BeExactly ([System.IO.File]::ReadAllBytes($source)) -Because "$copy is the pin, with no comment"
        }
    }

    It 'copies each template unchanged into both client folders' {
        $sources = Get-ChildItem -LiteralPath (Join-Path $script:Tree 'templates') -Filter '*.md' -File
        $sources.Count | Should -BeGreaterThan 0
        foreach ($source in $sources) {
            foreach ($folder in 'plugin/templates', 'codex/crew/templates') {
                $copy = Join-Path $script:Tree "$folder/$($source.Name)"
                Test-Path -LiteralPath $copy | Should -BeTrue -Because "$folder has $($source.Name)"
                [System.IO.File]::ReadAllBytes($copy) | Should -BeExactly ([System.IO.File]::ReadAllBytes($source.FullName)) -Because "$folder/$($source.Name) is its source"
            }
        }
    }

    It 'copies each add-on file into both client folders, as its source with the kit folder filled in' {
        $sources = Get-ChildItem -LiteralPath (Join-Path $script:Tree 'addons') -Filter 'addon.md' -Recurse -File
        $sources.Count | Should -BeGreaterThan 1
        foreach ($source in $sources) {
            $name = $source.Directory.Name
            $text = ([System.IO.File]::ReadAllText($source.FullName) -replace "`r`n", "`n").TrimEnd() + "`n"
            foreach ($pair in @(@('plugin/addons', '${CLAUDE_PLUGIN_ROOT}'), @('codex/crew/addons', '~/.crew'))) {
                $copy = Join-Path $script:Tree "$($pair[0])/$name/addon.md"
                Test-Path -LiteralPath $copy | Should -BeTrue -Because "$($pair[0]) has $name"
                [System.IO.File]::ReadAllText($copy) | Should -BeExactly $text.Replace('{{crew}}', $pair[1])
                (Get-Content -LiteralPath $copy -TotalCount 1) | Should -BeExactly '---' -Because 'the front matter stays on the first line'
            }
        }
    }

    It 'copies each policy file unchanged into both client folders, and verify reports a hand edit of a copy' {
        $sources = @(Get-ChildItem -LiteralPath (Join-Path $script:Tree 'policies') -Filter '*.md' -File)
        $sources.Count | Should -BeGreaterThan 0
        foreach ($source in $sources) {
            $text = ([System.IO.File]::ReadAllText($source.FullName) -replace "`r`n", "`n").TrimEnd() + "`n"
            foreach ($pair in @(@('plugin/policies', '${CLAUDE_PLUGIN_ROOT}'), @('codex/crew/policies', '~/.crew'))) {
                $copy = Join-Path $script:Tree "$($pair[0])/$($source.Name)"
                Test-Path -LiteralPath $copy | Should -BeTrue -Because "$($pair[0]) has $($source.Name)"
                [System.IO.File]::ReadAllText($copy) | Should -BeExactly $text.Replace('{{crew}}', $pair[1])
                (Get-Content -LiteralPath $copy -TotalCount 1) | Should -BeExactly '---' -Because 'the front matter stays on the first line'
            }
        }
        $name = $sources[0].Name
        foreach ($folder in 'plugin/policies', 'codex/crew/policies') {
            Add-Content -LiteralPath (Join-Path $script:Tree "$folder/$name") -Value 'Edited by hand.'
        }
        $result = Invoke-CrewBuild $script:Tree -Verify
        $result.Code | Should -Be 1
        $result.Text | Should -Match ([regex]::Escape("plugin/policies/$name"))
        $result.Text | Should -Match ([regex]::Escape("codex/crew/policies/$name"))
    }

    It 'copies a new policy file of the kit, with the kit folder filled in, and removes the copies with it' {
        $source = Join-Path $script:Tree 'policies/brand-new.md'
        [System.IO.File]::WriteAllText($source, "---`nname: brand-new`ndescription: d`n---`n`nSee {{crew}}/roles/workflow.md.`n")
        (Invoke-CrewBuild $script:Tree).Code | Should -Be 0
        foreach ($pair in @(@('plugin/policies', '${CLAUDE_PLUGIN_ROOT}'), @('codex/crew/policies', '~/.crew'))) {
            $copy = Join-Path $script:Tree "$($pair[0])/brand-new.md"
            Test-Path -LiteralPath $copy | Should -BeTrue -Because $pair[0]
            [System.IO.File]::ReadAllText($copy) | Should -BeExactly "---`nname: brand-new`ndescription: d`n---`n`nSee $($pair[1])/roles/workflow.md.`n"
        }
        Remove-Item -LiteralPath $source
        (Invoke-CrewBuild $script:Tree).Code | Should -Be 0
        Test-Path -LiteralPath (Join-Path $script:Tree 'plugin/policies/brand-new.md') | Should -BeFalse
        Test-Path -LiteralPath (Join-Path $script:Tree 'codex/crew/policies/brand-new.md') | Should -BeFalse
    }

    It 'gives both pm skills the rule for the place of each policy file, with the paths of their kit folder' {
        foreach ($pair in @(@('plugin/skills/pm/SKILL.md', '${CLAUDE_PLUGIN_ROOT}'), @('codex/skills/crew-pm/SKILL.md', '~/.crew'))) {
            $text = Get-Content -LiteralPath (Join-Path $script:Tree $pair[0]) -Raw
            foreach ($name in 'team', 'triage', 'approvals', 'delivery', 'feedback', 'close') {
                $text | Should -Match ('`' + $name + '`') -Because "$($pair[0]) lists $name"
            }
            $text | Should -Match ([regex]::Escape("$($pair[1])/roles/workflow.md")) -Because $pair[0]
            $rule = 'When the `policies` setting of the profile lists the name, read the project''s file, `policies/<name>.md` beside the profile. Otherwise read `' + $pair[1] + '/policies/<name>.md`.'
            $text | Should -Match ([regex]::Escape($rule)) -Because $pair[0]
        }
    }

    It 'fails verify after a generated template is edited' {
        Add-Content -LiteralPath (Join-Path $script:Tree 'plugin/templates/ledger.md') -Value 'Edited by hand.'
        $result = Invoke-CrewBuild $script:Tree -Verify
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'plugin/templates/ledger\.md'
    }

    It 'carries model and effort into both clients' {
        $claude = Get-Content -LiteralPath (Join-Path $script:Tree 'plugin/agents/code-analyzer.md') -Raw
        $claude | Should -Match '(?m)^model: opus$'
        $claude | Should -Match '(?m)^effort: high$'
        $toml = Get-Content -LiteralPath (Join-Path $script:Tree 'codex/agents/crew-code-analyzer.toml') -Raw
        $toml | Should -Match '(?m)^model = "gpt-6\.1-sol"$'
        $toml | Should -Match '(?m)^model_reasoning_effort = "high"$'
    }

    It 'writes the turn limit into the Claude Code agent files only' {
        foreach ($pair in @(@('developer', 150), @('qa', 100), @('code-analyzer', 100))) {
            $claude = Get-Content -LiteralPath (Join-Path $script:Tree "plugin/agents/$($pair[0]).md") -Raw
            $claude | Should -Match "(?m)^maxTurns: $($pair[1])`$"
            $toml = Get-Content -LiteralPath (Join-Path $script:Tree "codex/agents/crew-$($pair[0]).toml") -Raw
            $toml | Should -Not -Match '(?i)max.?turns'
        }
    }

    It 'removes a stale generated file and keeps the hand-written plugin manifest' {
        Remove-Item -LiteralPath (Join-Path $script:Tree 'roles/qa.md')
        (Invoke-CrewBuild $script:Tree).Code | Should -Be 0
        Test-Path -LiteralPath (Join-Path $script:Tree 'plugin/agents/qa.md') | Should -BeFalse
        Test-Path -LiteralPath (Join-Path $script:Tree 'codex/agents/crew-qa.toml') | Should -BeFalse
        Test-Path -LiteralPath (Join-Path $script:Tree 'plugin/.claude-plugin/plugin.json') | Should -BeTrue
    }

    It 'ignores a hidden file that the system puts into a generated folder' {
        $hidden = Join-Path $script:Tree 'plugin/agents/.DS_Store'
        [System.IO.File]::WriteAllText($hidden, 'x')
        if ($IsWindows) { [System.IO.File]::SetAttributes($hidden, [System.IO.FileAttributes]::Hidden) }
        (Invoke-CrewBuild $script:Tree -Verify).Code | Should -Be 0
    }

    It 'fails on an unknown front matter key' {
        $path = Join-Path $script:Tree 'roles/developer.md'
        (Get-Content -LiteralPath $path -Raw).Replace("`nname: developer`n", "`nname: developer`nfoo: bar`n") |
            Set-Content -LiteralPath $path -NoNewline
        $result = Invoke-CrewBuild $script:Tree
        $result.Code | Should -Be 1
        $result.Text | Should -Match "unknown key 'foo'"
    }
}

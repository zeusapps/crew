# Tests for scripts/install.ps1. Every test installs into a new temporary home, never the real one.

BeforeAll {
    $script:Repo = Split-Path -Parent $PSScriptRoot
    $script:Script = Join-Path $script:Repo 'scripts/install.ps1'
    $script:Work = Join-Path ([System.IO.Path]::GetTempPath()) ("crew-install-tests-" + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $script:Work | Out-Null

    function Invoke-CrewInstall([string]$TargetHome, [string]$Root) {
        $text = & pwsh -NoProfile -File $script:Script -TargetHome $TargetHome -Root $Root 2>&1 | Out-String
        return @{ Code = $LASTEXITCODE; Text = $text }
    }

    function Write-Fixture([string]$Path, [string]$Content) {
        New-Item -ItemType Directory -Force -Path ([System.IO.Path]::GetDirectoryName($Path)) | Out-Null
        [System.IO.File]::WriteAllText($Path, $Content)
    }

    function Get-TreeHash([string]$Folder) {
        $lines = Get-ChildItem -LiteralPath $Folder -Recurse -File -Force | Sort-Object FullName | ForEach-Object {
            "$([System.IO.Path]::GetRelativePath($Folder, $_.FullName)) $((Get-FileHash -LiteralPath $_.FullName).Hash)"
        }
        return $lines -join "`n"
    }
}

AfterAll {
    Remove-Item -LiteralPath $script:Work -Recurse -Force -ErrorAction SilentlyContinue
}

Describe 'install.ps1' {
    BeforeEach {
        $script:Case = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        $script:TestHome = Join-Path $script:Case 'home'
        $script:Fixture = Join-Path $script:Case 'repo'
        New-Item -ItemType Directory -Path $script:TestHome | Out-Null
        Write-Fixture (Join-Path $script:Fixture 'codex/agents/crew-alpha.toml') 'alpha'
        Write-Fixture (Join-Path $script:Fixture 'codex/agents/crew-beta.toml') 'beta'
        Write-Fixture (Join-Path $script:Fixture 'codex/skills/crew-pm/SKILL.md') 'skill'
        Write-Fixture (Join-Path $script:Fixture 'codex/crew/roles/contract.md') 'contract'
        Write-Fixture (Join-Path $script:Fixture 'codex/crew/bin/tool.ps1') 'tool'
    }

    AfterEach {
        Remove-Item -LiteralPath $script:Case -Recurse -Force -ErrorAction SilentlyContinue
    }

    It 'installs the roles, the skill and the kit files into an empty home' {
        (Invoke-CrewInstall $script:TestHome $script:Fixture).Code | Should -Be 0
        Get-Content -LiteralPath (Join-Path $script:TestHome '.codex/agents/crew-alpha.toml') -Raw | Should -BeExactly 'alpha'
        Get-Content -LiteralPath (Join-Path $script:TestHome '.codex/agents/crew-beta.toml') -Raw | Should -BeExactly 'beta'
        Get-Content -LiteralPath (Join-Path $script:TestHome '.agents/skills/crew-pm/SKILL.md') -Raw | Should -BeExactly 'skill'
        Get-Content -LiteralPath (Join-Path $script:TestHome '.crew/roles/contract.md') -Raw | Should -BeExactly 'contract'
        Get-Content -LiteralPath (Join-Path $script:TestHome '.crew/bin/tool.ps1') -Raw | Should -BeExactly 'tool'
    }

    It 'installs the add-ons of the build under .crew/addons' {
        Copy-Item -LiteralPath (Join-Path $script:Repo 'codex/crew/addons') -Destination (Join-Path $script:Fixture 'codex/crew/addons') -Recurse
        (Invoke-CrewInstall $script:TestHome $script:Fixture).Code | Should -Be 0
        Join-Path $script:TestHome '.crew/addons/azure/addon.md' | Should -Exist
        Join-Path $script:TestHome '.crew/addons/bug-hunter/addon.md' | Should -Exist
    }

    It 'writes only under the given home and not into the repository' {
        $repoBefore = Get-TreeHash $script:Fixture
        $caseBefore = @(Get-ChildItem -LiteralPath $script:Case | Select-Object -ExpandProperty Name)
        (Invoke-CrewInstall $script:TestHome $script:Fixture).Code | Should -Be 0
        @(Get-ChildItem -LiteralPath $script:Case | Select-Object -ExpandProperty Name) | Should -Be $caseBefore
        Get-TreeHash $script:Fixture | Should -BeExactly $repoBefore
    }

    It 'keeps other roles and skills byte for byte' {
        Write-Fixture (Join-Path $script:TestHome '.codex/agents/mine.toml') 'my role'
        Write-Fixture (Join-Path $script:TestHome '.codex/config.toml') 'config'
        Write-Fixture (Join-Path $script:TestHome '.agents/skills/other/SKILL.md') 'other skill'
        $before = Get-TreeHash $script:TestHome
        (Invoke-CrewInstall $script:TestHome $script:Fixture).Code | Should -Be 0
        foreach ($line in $before -split "`n") {
            (Get-TreeHash $script:TestHome) -split "`n" | Should -Contain $line
        }
    }

    It 'removes a role, a skill and a kit file from an earlier build' {
        Write-Fixture (Join-Path $script:TestHome '.codex/agents/crew-old.toml') 'old'
        Write-Fixture (Join-Path $script:TestHome '.agents/skills/crew-old/SKILL.md') 'old'
        Write-Fixture (Join-Path $script:TestHome '.crew/templates/old.md') 'old'
        (Invoke-CrewInstall $script:TestHome $script:Fixture).Code | Should -Be 0
        Join-Path $script:TestHome '.codex/agents/crew-old.toml' | Should -Not -Exist
        Join-Path $script:TestHome '.agents/skills/crew-old' | Should -Not -Exist
        Join-Path $script:TestHome '.crew/templates/old.md' | Should -Not -Exist
        Join-Path $script:TestHome '.codex/agents/crew-alpha.toml' | Should -Exist
    }

    It 'changes no file on a second run' {
        (Invoke-CrewInstall $script:TestHome $script:Fixture).Code | Should -Be 0
        $before = Get-TreeHash $script:TestHome
        (Invoke-CrewInstall $script:TestHome $script:Fixture).Code | Should -Be 0
        Get-TreeHash $script:TestHome | Should -BeExactly $before
    }

    It 'refuses a parameter that it does not know, and writes nothing' {
        $before = Get-TreeHash $script:Case
        $text = & pwsh -NoProfile -File $script:Script -TargetHome $script:TestHome -Root $script:Fixture -TestHome $script:TestHome 2>&1 | Out-String
        $LASTEXITCODE | Should -Not -Be 0
        $text | Should -Match 'TestHome'
        @(Get-ChildItem -LiteralPath $script:TestHome -Force).Count | Should -Be 0
        Get-TreeHash $script:Case | Should -BeExactly $before
    }

    It 'fails with a message when codex/ is missing' {
        Remove-Item -LiteralPath (Join-Path $script:Fixture 'codex') -Recurse -Force
        $result = Invoke-CrewInstall $script:TestHome $script:Fixture
        $result.Code | Should -Not -Be 0
        $result.Text | Should -Match 'build'
        @(Get-ChildItem -LiteralPath $script:TestHome -Force).Count | Should -Be 0
    }

    It 'fails and empties no installed folder when the build has no skills or kit folder' {
        (Invoke-CrewInstall $script:TestHome $script:Fixture).Code | Should -Be 0
        $before = Get-TreeHash $script:TestHome
        foreach ($folder in 'skills', 'crew') {
            $broken = Join-Path $script:Case "broken-$folder"
            Copy-Item -LiteralPath $script:Fixture -Destination $broken -Recurse
            Remove-Item -LiteralPath (Join-Path $broken "codex/$folder") -Recurse -Force
            $result = Invoke-CrewInstall $script:TestHome $broken
            $result.Code | Should -Be 1
            $result.Text | Should -Match 'build'
            Get-TreeHash $script:TestHome | Should -BeExactly $before
        }
    }
}

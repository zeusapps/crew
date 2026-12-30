# Tests for scripts/crew.ps1 overlay. Each test builds a temporary Git repository (and a worktree) in the temporary folder.
# Nothing here touches the real home folder or OpenSpec's real registry: the overlay root is a temporary folder, and
# XDG_CONFIG_HOME, XDG_DATA_HOME, HOME, USERPROFILE and CODEX_HOME point at temporary folders for the whole run.

BeforeAll {
    $script:Repo = Split-Path -Parent $PSScriptRoot
    $script:Script = Join-Path $script:Repo 'scripts/crew.ps1'
    $script:Pin = (Get-Content -LiteralPath (Join-Path $script:Repo 'openspec-version.txt') -Raw).Trim()
    $script:Work = Join-Path ([System.IO.Path]::GetTempPath()) ("crew-overlay-tests-" + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $script:Work | Out-Null

    $script:SavedEnv = @{}
    $script:Isolated = @{
        XDG_CONFIG_HOME = (Join-Path $script:Work 'xdg-config')
        XDG_DATA_HOME   = (Join-Path $script:Work 'xdg-data')
        HOME            = (Join-Path $script:Work 'home')
        USERPROFILE     = (Join-Path $script:Work 'home')
        CODEX_HOME      = (Join-Path $script:Work 'home/.codex')
        OPENSPEC_TELEMETRY = '0'
    }
    foreach ($key in $script:Isolated.Keys) {
        $script:SavedEnv[$key] = [Environment]::GetEnvironmentVariable($key)
        [Environment]::SetEnvironmentVariable($key, $script:Isolated[$key])
    }
    foreach ($dir in 'xdg-config', 'xdg-data', 'home') { New-Item -ItemType Directory -Path (Join-Path $script:Work $dir) | Out-Null }

    function Invoke-Git([string]$Folder, [string[]]$GitArgs) {
        $out = & git -C $Folder @GitArgs 2>&1
        if ($LASTEXITCODE -ne 0) { throw "git $($GitArgs -join ' ') failed: $out" }
        return @($out | ForEach-Object { "$_" })
    }

    function Get-GitFirst([string]$Folder, [string[]]$GitArgs) { return @(Invoke-Git $Folder $GitArgs)[0] }

    # A repository with one commit. Returns the folder.
    function New-Repo([string]$Folder, [hashtable]$Tracked = @{}) {
        New-Item -ItemType Directory -Force -Path $Folder | Out-Null
        Invoke-Git $Folder @('init', '-q', '-b', 'main') | Out-Null
        Invoke-Git $Folder @('config', 'user.email', 'test@example.invalid') | Out-Null
        Invoke-Git $Folder @('config', 'user.name', 'Test') | Out-Null
        Invoke-Git $Folder @('config', 'core.autocrlf', 'false') | Out-Null
        $files = @{ 'README.md' = "Team repository.`n"; 'AGENTS.md' = "Team instructions.`n" } + $Tracked
        foreach ($relative in $files.Keys) {
            $path = Join-Path $Folder $relative
            New-Item -ItemType Directory -Force -Path (Split-Path -Parent $path) | Out-Null
            [System.IO.File]::WriteAllText($path, $files[$relative])
        }
        Invoke-Git $Folder @('add', '-A') | Out-Null
        Invoke-Git $Folder @('commit', '-q', '-m', 'Start') | Out-Null
        return $Folder
    }

    # Runs `crew overlay`. Returns the exit code and the output.
    function Invoke-Overlay([string]$Checkout, [string]$Root, [string[]]$More = @()) {
        $out = & pwsh -NoProfile -File $script:Script overlay $Checkout -OverlayRoot $Root @More 2>&1
        return [pscustomobject]@{ Code = $LASTEXITCODE; Text = (($out | ForEach-Object { "$_" }) -join "`n") }
    }

    # A new, empty scratch folder for one test: a repository, and the overlay root `agent-work`. The repository's folder
    # name is unique by default, because the store ids are registered for the whole run.
    function New-Case([hashtable]$Tracked = @{}, [string]$RepoName = ('r' + [guid]::NewGuid().ToString('N').Substring(0, 8))) {
        $case = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $case | Out-Null
        $repo = New-Repo (Join-Path $case $RepoName) $Tracked
        return [pscustomobject]@{ Case = $case; Repo = $repo; Root = (Join-Path $case 'agent-work'); Name = $RepoName; StoreId = "crew-$($RepoName.ToLowerInvariant())" }
    }

    function Get-Status([string]$Folder) { return @(Invoke-Git $Folder @('status', '--porcelain', '--untracked-files=all') | Where-Object { $_ }) }
    function Read-Json([string]$Path) { return (Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json) }
    function Get-Hashes([string]$Folder) {
        $table = @{}
        if (Test-Path -LiteralPath $Folder) {
            foreach ($file in Get-ChildItem -LiteralPath $Folder -Recurse -File -Force) {
                $table[[System.IO.Path]::GetRelativePath($Folder, $file.FullName)] = (Get-FileHash -LiteralPath $file.FullName).Hash
            }
        }
        return $table
    }
}

AfterAll {
    foreach ($key in $script:SavedEnv.Keys) { [Environment]::SetEnvironmentVariable($key, $script:SavedEnv[$key]) }
    Remove-Item -LiteralPath $script:Work -Recurse -Force -ErrorAction SilentlyContinue
}

Describe 'crew overlay: the overlay folder' {
    It 'first run: creates the profile and a registered store, and records both in Git for every worktree' {
        $c = New-Case -RepoName 'Team Repo'
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        $folder = Join-Path $c.Root $c.Name
        Test-Path (Join-Path $folder 'profile.md') | Should -BeTrue
        (Get-Content -LiteralPath (Join-Path $folder 'profile.md') -Raw) | Should -Be (Get-Content -LiteralPath (Join-Path $script:Repo 'templates/profile.md') -Raw)
        Test-Path (Join-Path $folder 'store/openspec/specs') | Should -BeTrue
        Test-Path (Join-Path $folder 'store/openspec/changes') | Should -BeTrue
        Test-Path (Join-Path $folder 'store/.git') | Should -BeFalse

        # The store id: lower case, characters that OpenSpec does not accept become a hyphen.
        $list = (& openspec store list --json) -join "`n" | ConvertFrom-Json
        $store = @($list.stores) | Where-Object id -eq 'crew-team-repo'
        $store | Should -Not -BeNullOrEmpty
        [System.IO.Path]::GetFullPath($store.root) | Should -Be ([System.IO.Path]::GetFullPath((Join-Path $folder 'store')))

        # A worktree of the same repository reads the same configuration.
        $tree = Join-Path $c.Case 'tree'
        Invoke-Git $c.Repo @('worktree', 'add', '-q', '-b', 'change/x', $tree) | Out-Null
        [System.IO.Path]::GetFullPath((Get-GitFirst $tree @('config', '--get', 'crew.overlay'))) | Should -Be ([System.IO.Path]::GetFullPath($folder))
        (Get-GitFirst $tree @('config', '--get', 'crew.store')) | Should -Be 'crew-team-repo'
    }

    It '-Name sets the overlay folder and the store id' {
        $c = New-Case
        $r = Invoke-Overlay $c.Repo $c.Root @('-Name', 'Other_Name 2')
        $r.Code | Should -Be 0 -Because $r.Text
        Test-Path (Join-Path $c.Root 'Other_Name 2/profile.md') | Should -BeTrue
        (Get-GitFirst $c.Repo @('config', '--get', 'crew.store')) | Should -Be 'crew-other-name-2'
    }

    It 'run again: keeps the profile and the store unchanged and says that the overlay exists' {
        $c = New-Case
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        $folder = Join-Path $c.Root $c.Name
        [System.IO.File]::WriteAllText((Join-Path $folder 'profile.md'), "My own profile.`n")
        $change = Join-Path $folder 'store/openspec/changes/demo'
        New-Item -ItemType Directory -Path $change | Out-Null
        [System.IO.File]::WriteAllText((Join-Path $change 'proposal.md'), "Demo.`n")
        $beforeTable = Get-Hashes $folder
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        $r.Text | Should -Match 'overlay exists'
        (Get-Content -LiteralPath (Join-Path $folder 'profile.md') -Raw) | Should -Be "My own profile.`n"
        (Get-Content -LiteralPath (Join-Path $change 'proposal.md') -Raw) | Should -Be "Demo.`n"
        $afterTable = Get-Hashes $folder
        foreach ($key in @($beforeTable.Keys | Where-Object { $_ -match '^(profile\.md|store[\\/]openspec)' -and $_ -notmatch 'skills' })) { $afterTable[$key] | Should -Be $beforeTable[$key] }
        $list = (& openspec store list --json) -join "`n" | ConvertFrom-Json
        @($list.stores | Where-Object id -eq $c.StoreId).Count | Should -Be 1
    }
}

Describe 'crew overlay: the client files of a checkout' {
    It 'a new worktree gets the client files and the skills, and git status shows nothing new' {
        $c = New-Case
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        Get-Status $c.Repo | Should -BeNullOrEmpty
        $tree = Join-Path $c.Case 'tree'
        Invoke-Git $c.Repo @('worktree', 'add', '-q', '-b', 'change/x', $tree) | Out-Null
        Test-Path (Join-Path $tree 'AGENTS.override.md') | Should -BeFalse
        $r = Invoke-Overlay $tree $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        $folder = [System.IO.Path]::GetFullPath((Join-Path $c.Root $c.Name))

        $settings = Read-Json (Join-Path $tree '.claude/settings.local.json')
        $settings.outputStyle | Should -Be 'crew:PM'
        @($settings.permissions.additionalDirectories | ForEach-Object { [System.IO.Path]::GetFullPath($_) }) | Should -Be @($folder)
        $override = Get-Content -LiteralPath (Join-Path $tree 'AGENTS.override.md') -Raw
        $override | Should -Match 'crew-pm'
        $override | Should -Match 'AGENTS\.md'

        foreach ($client in '.claude/skills', '.agents/skills') {
            foreach ($name in 'openspec-explore', 'openspec-propose', 'openspec-apply-change') {
                Test-Path (Join-Path $tree "$client/$name/SKILL.md") | Should -BeTrue -Because "$client/$name"
            }
        }
        Get-Status $tree | Should -BeNullOrEmpty
        Get-Status $c.Repo | Should -BeNullOrEmpty
    }

    It 'adds each exclude line once, however often it runs' {
        $c = New-Case
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        $exclude = @(Get-Content -LiteralPath (Get-GitFirst $c.Repo @('rev-parse', '--path-format=absolute', '--git-path', 'info/exclude')))
        @($exclude | Where-Object { $_ -ceq '/.claude/settings.local.json' }).Count | Should -Be 1
        @($exclude | Where-Object { $_ -ceq '/AGENTS.override.md' }).Count | Should -Be 1
        @($exclude | Where-Object { $_ -ceq '/.claude/skills/openspec-explore/' }).Count | Should -Be 1
        @($exclude | Where-Object { $_ -ceq '# crew overlay' }).Count | Should -Be 1
    }

    It 'keeps existing local settings, and adds the folder only once' {
        $c = New-Case
        $existing = '{"model":"opus","permissions":{"allow":["Bash(git status)"],"additionalDirectories":["/elsewhere"]},"outputStyle":"Explanatory"}'
        New-Item -ItemType Directory -Path (Join-Path $c.Repo '.claude') | Out-Null
        [System.IO.File]::WriteAllText((Join-Path $c.Repo '.claude/settings.local.json'), $existing)
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        $settings = Read-Json (Join-Path $c.Repo '.claude/settings.local.json')
        $settings.model | Should -Be 'opus'
        @($settings.permissions.allow) | Should -Be @('Bash(git status)')
        $settings.outputStyle | Should -Be 'crew:PM'
        @($settings.permissions.additionalDirectories).Count | Should -Be 2
        @($settings.permissions.additionalDirectories)[0] | Should -Be '/elsewhere'
    }
}

Describe 'crew overlay: nothing reaches the team''s history' {
    It 'a tracked AGENTS.override.md stops it with an error and no writes' {
        $c = New-Case @{ 'AGENTS.override.md' = "Team override.`n" }
        $head = (Get-GitFirst $c.Repo @('rev-parse', 'HEAD'))
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 1
        $r.Text | Should -Match 'error:'
        $r.Text | Should -Match 'AGENTS\.override\.md'
        $r.Text | Should -Match 'cannot use this file'
        Test-Path $c.Root | Should -BeFalse
        Test-Path (Join-Path $c.Repo '.claude') | Should -BeFalse
        (Get-Content -LiteralPath (Join-Path $c.Repo 'AGENTS.override.md') -Raw) | Should -Be "Team override.`n"
        { Invoke-Git $c.Repo @('config', '--get', 'crew.overlay') } | Should -Throw
        (Get-Content -LiteralPath (Join-Path $c.Repo '.git/info/exclude') -Raw) | Should -Not -Match 'crew overlay'
        Get-Status $c.Repo | Should -BeNullOrEmpty
        (Get-GitFirst $c.Repo @('rev-parse', 'HEAD')) | Should -Be $head
    }

    It 'a tracked skill folder or settings file also stops it' {
        $c = New-Case @{ '.claude/skills/openspec-explore/SKILL.md' = "Team skill.`n" }
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 1
        Test-Path $c.Root | Should -BeFalse
        $d = New-Case @{ '.claude/settings.local.json' = "{}`n" }
        (Invoke-Overlay $d.Repo $d.Root).Code | Should -Be 1
        Test-Path $d.Root | Should -BeFalse
    }

    It 'changes no tracked file, no .gitignore and no commit' {
        $c = New-Case @{ '.gitignore' = "bin/`n" }
        $head = (Get-GitFirst $c.Repo @('rev-parse', 'HEAD'))
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        (Get-Content -LiteralPath (Join-Path $c.Repo '.gitignore') -Raw) | Should -Be "bin/`n"
        (Get-GitFirst $c.Repo @('rev-parse', 'HEAD')) | Should -Be $head
        Get-Status $c.Repo | Should -BeNullOrEmpty
    }

    It 'an AGENTS.override.md that is not Crew''s and is not tracked stops it without writes' {
        $c = New-Case
        [System.IO.File]::WriteAllText((Join-Path $c.Repo 'AGENTS.override.md'), "My own notes.`n")
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 1
        Test-Path $c.Root | Should -BeFalse
    }

    It 'a local settings file that is not valid JSON stops it without writes' {
        $c = New-Case
        New-Item -ItemType Directory -Path (Join-Path $c.Repo '.claude') | Out-Null
        [System.IO.File]::WriteAllText((Join-Path $c.Repo '.claude/settings.local.json'), '{ not json')
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 1
        Test-Path $c.Root | Should -BeFalse
    }

    It 'a local settings file that holds <Text> and no object stops it without writes' -ForEach @(
        @{ Text = '[{"model":"opus"}]' }
        @{ Text = '[1]' }
        @{ Text = '"text"' }
        @{ Text = '5' }
    ) {
        $c = New-Case
        $local = Join-Path $c.Repo '.claude/settings.local.json'
        New-Item -ItemType Directory -Path (Split-Path -Parent $local) | Out-Null
        [System.IO.File]::WriteAllText($local, $Text)
        # A user with an agent: a command that goes on would turn it off and print a line about it.
        $user = Join-Path $script:Isolated.HOME '.claude/settings.json'
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $user) | Out-Null
        [System.IO.File]::WriteAllText($user, '{"agent":"lead"}')
        try { $r = Invoke-Overlay $c.Repo $c.Root } finally { Remove-Item -LiteralPath $user -Force }
        $r.Code | Should -Be 1 -Because $r.Text
        $r.Text | Should -Match 'is not a JSON object'
        $r.Text | Should -Not -Match 'turned off the agent|base branch'
        [System.IO.File]::ReadAllText($local) | Should -BeExactly $Text
        Test-Path $c.Root | Should -BeFalse
    }
}

Describe 'crew overlay: a missing OpenSpec' {
    It 'stops with an error before it writes anything in the checkout' {
        $c = New-Case
        # A PATH with Git and PowerShell but no openspec.
        $keep = @((Get-Command git).Source, (Get-Command pwsh).Source) | ForEach-Object { Split-Path -Parent $_ } | Select-Object -Unique
        $bin = Join-Path $c.Case 'bin'
        New-Item -ItemType Directory -Path $bin | Out-Null
        $oldPath = $env:PATH
        try {
            $env:PATH = (@($keep) | Where-Object { -not (Test-Path (Join-Path $_ 'openspec*')) }) -join [System.IO.Path]::PathSeparator
            $r = Invoke-Overlay $c.Repo $c.Root
        } finally { $env:PATH = $oldPath }
        $r.Code | Should -Be 1
        $r.Text | Should -Match 'openspec command is not installed'
        $r.Text | Should -Match ([regex]::Escape("npm install -g @fission-ai/openspec@$script:Pin"))
        Test-Path $c.Root | Should -BeFalse
        Test-Path (Join-Path $c.Repo '.claude') | Should -BeFalse
        Test-Path (Join-Path $c.Repo 'AGENTS.override.md') | Should -BeFalse
    }
}

Describe 'crew overlay: another OpenSpec version' {
    It 'a newer version stops it: both versions and the install command, and nothing is written' {
        $c = New-Case
        $exclude = Join-Path $c.Repo '.git/info/exclude'
        $excludeBefore = if (Test-Path -LiteralPath $exclude) { Get-Content -LiteralPath $exclude -Raw }
        $parts = $script:Pin.Split('.')
        $newer = "$([int]$parts[0] + 1).$($parts[1]).$($parts[2])"
        # A fake openspec first on PATH.
        $bin = Join-Path $c.Case 'bin'
        New-Item -ItemType Directory -Path $bin | Out-Null
        if ($IsWindows) { [System.IO.File]::WriteAllText((Join-Path $bin 'openspec.cmd'), "@echo off`r`necho $newer`r`n") }
        else { $file = Join-Path $bin 'openspec'; [System.IO.File]::WriteAllText($file, "#!/bin/sh`necho $newer`n"); & chmod +x $file }
        $oldPath = $env:PATH
        try {
            $env:PATH = "$bin$([System.IO.Path]::PathSeparator)$oldPath"
            $r = Invoke-Overlay $c.Repo $c.Root
        } finally { $env:PATH = $oldPath }
        $r.Code | Should -Be 1 -Because $r.Text
        $r.Text | Should -Match ([regex]::Escape("OpenSpec $newer is installed, and Crew pins $($script:Pin)."))
        $r.Text | Should -Match ([regex]::Escape("npm install -g @fission-ai/openspec@$($script:Pin)"))
        Test-Path $c.Root | Should -BeFalse
        Test-Path (Join-Path $c.Repo '.claude') | Should -BeFalse
        Test-Path (Join-Path $c.Repo '.agents') | Should -BeFalse
        Test-Path (Join-Path $c.Repo 'AGENTS.override.md') | Should -BeFalse
        { Invoke-Git $c.Repo @('config', '--get', 'crew.overlay') } | Should -Throw
        $(if (Test-Path -LiteralPath $exclude) { Get-Content -LiteralPath $exclude -Raw }) | Should -Be $excludeBefore
    }
}

Describe 'crew overlay: Crew''s workflow skills with the default OpenSpec profile' {
    It 'gives the store and the checkout exactly Crew''s workflow skills, and leaves the machine''s OpenSpec configuration alone' {
        # The isolated XDG_CONFIG_HOME is empty here: the machine has the default (core) profile.
        Test-Path (Join-Path $script:Isolated.XDG_CONFIG_HOME 'openspec/config.json') | Should -BeFalse
        # A global skill in the home folder must stay as it is.
        $global = Join-Path $script:Isolated.HOME '.claude/skills/openspec-explore'
        New-Item -ItemType Directory -Force -Path $global | Out-Null
        [System.IO.File]::WriteAllText((Join-Path $global 'SKILL.md'), "My global edit.`n")

        $c = New-Case
        # A temporary folder of its own, so that a run in parallel cannot leave a configuration folder here.
        $ownTemp = Join-Path $script:Work ('temp-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $ownTemp | Out-Null
        $savedTemp = @{ TEMP = $env:TEMP; TMP = $env:TMP }
        try {
            $env:TEMP = $ownTemp
            $env:TMP = $ownTemp
            $r = Invoke-Overlay $c.Repo $c.Root
        } finally {
            $env:TEMP = $savedTemp.TEMP
            $env:TMP = $savedTemp.TMP
        }
        $r.Code | Should -Be 0 -Because $r.Text
        $store = Join-Path $c.Root "$($c.Name)/store"
        foreach ($name in 'openspec-explore', 'openspec-propose', 'openspec-apply-change', 'openspec-verify-change', 'openspec-archive-change', 'openspec-update-change') {
            foreach ($client in '.claude/skills', '.agents/skills') {
                Test-Path (Join-Path $store "$client/$name/SKILL.md") | Should -BeTrue -Because "store $client/$name"
                Test-Path (Join-Path $c.Repo "$client/$name/SKILL.md") | Should -BeTrue -Because "checkout $client/$name"
            }
        }
        Test-Path (Join-Path $script:Isolated.XDG_CONFIG_HOME 'openspec/config.json') | Should -BeFalse
        (Get-Content -LiteralPath (Join-Path $global 'SKILL.md') -Raw) | Should -Be "My global edit.`n"
        Get-Status $c.Repo | Should -BeNullOrEmpty
        # The private configuration folder is deleted.
        @(Get-ChildItem -LiteralPath $ownTemp -Directory -Filter 'crew-openspec-config-*' -ErrorAction SilentlyContinue).Count | Should -Be 0
    }
}

Describe 'crew overlay: one way to stop' {
    It 'an invalid -Name gives "error:" and exit code 1, and writes nothing' {
        $c = New-Case
        $r = Invoke-Overlay $c.Repo $c.Root @('-Name', '!!!')
        $r.Code | Should -Be 1
        $r.Text | Should -Match 'error: The name ''!!!'' has no letter or digit'
        Test-Path $c.Root | Should -BeFalse
        { Invoke-Git $c.Repo @('config', '--get', 'crew.overlay') } | Should -Throw
    }
}

Describe 'crew overlay: an agent of the user''s own settings' {
    BeforeAll {
        # The user's own settings file, in the temporary home folder. With no text, there is no file.
        function Set-UserSettings([string]$Text) {
            $path = Join-Path $script:Isolated.HOME '.claude/settings.json'
            if (-not $Text) { Remove-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue; return }
            New-Item -ItemType Directory -Force -Path (Split-Path -Parent $path) | Out-Null
            [System.IO.File]::WriteAllText($path, $Text)
        }
        function Write-Settings([string]$Checkout, [string]$Name, [string]$Text) {
            New-Item -ItemType Directory -Force -Path (Join-Path $Checkout '.claude') | Out-Null
            [System.IO.File]::WriteAllText((Join-Path $Checkout ".claude/$Name"), $Text)
        }
        function Get-LocalSettings([string]$Checkout) { return (Read-Json (Join-Path $Checkout '.claude/settings.local.json')) }
        function Test-HasAgent([string]$Checkout) { return @((Get-LocalSettings $Checkout).PSObject.Properties.Name) -ccontains 'agent' }
        function Invoke-Check([string]$Checkout) {
            return (& pwsh -NoProfile -File $script:Script check $Checkout -OpenSpecVersion $script:Pin 2>&1 | Out-String)
        }
    }

    AfterEach { Set-UserSettings '' }

    It 'a new worktree of a user with an agent gets an empty agent, and crew check reports no agent warning' {
        Set-UserSettings '{"agent":"lead"}'
        $c = New-Case
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        $tree = Join-Path $c.Case 'tree'
        Invoke-Git $c.Repo @('worktree', 'add', '-q', '-b', 'change/x', $tree) | Out-Null
        $r = Invoke-Overlay $tree $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        Test-HasAgent $tree | Should -BeTrue
        (Get-LocalSettings $tree).agent | Should -BeExactly ''
        $r.Text | Should -Match "turned off the agent 'lead' of ~/\.claude/settings\.json"
        $check = Invoke-Check $tree
        $check | Should -Match 'still the template'
        $check | Should -Not -Match "setting 'agent'"
    }

    It 'keeps an agent that the local file already names' {
        Set-UserSettings '{"agent":"lead"}'
        $c = New-Case
        Write-Settings $c.Repo 'settings.local.json' '{"agent":"reviewer"}'
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        (Get-LocalSettings $c.Repo).agent | Should -BeExactly 'reviewer'
        $r.Text | Should -Not -Match 'turned off the agent'
        # Without the key, the same checkout gets the empty value.
        Write-Settings $c.Repo 'settings.local.json' '{}'
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        (Get-LocalSettings $c.Repo).agent | Should -BeExactly ''
    }

    It 'writes no agent key when the repository''s own settings file names an agent, and crew check still warns' {
        Set-UserSettings '{"agent":"lead"}'
        $c = New-Case @{ '.claude/settings.json' = "{`"agent`":`"team-lead`"}`n" }
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        Test-HasAgent $c.Repo | Should -BeFalse
        $r.Text | Should -Not -Match 'turned off the agent'
        Invoke-Check $c.Repo | Should -Match "warning: \.claude/settings\.json: The setting 'agent' names 'team-lead'"
        # Without the repository's key, the same checkout gets the empty value.
        Write-Settings $c.Repo 'settings.json' '{}'
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        (Get-LocalSettings $c.Repo).agent | Should -BeExactly ''
    }

    It 'writes no agent key for a user with no agent: no key, an empty value, no file, or not a JSON object' {
        $c = New-Case
        foreach ($text in '{"model":"opus"}', '{"agent":""}', '', '["agent"]', '{ not json') {
            Set-UserSettings $text
            $r = Invoke-Overlay $c.Repo $c.Root
            $r.Code | Should -Be 0 -Because "$text $($r.Text)"
            Test-HasAgent $c.Repo | Should -BeFalse -Because "the user's file is '$text'"
        }
        # With an agent, the same checkout gets the empty value.
        Set-UserSettings '{"agent":"lead"}'
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        (Get-LocalSettings $c.Repo).agent | Should -BeExactly ''
    }

    It 'run again: the empty agent stays, and the other settings are kept' {
        Set-UserSettings '{"agent":"lead"}'
        $c = New-Case
        Write-Settings $c.Repo 'settings.local.json' '{"model":"opus"}'
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        $first = Get-LocalSettings $c.Repo
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        Test-HasAgent $c.Repo | Should -BeTrue
        (Get-LocalSettings $c.Repo).agent | Should -BeExactly ''
        $second = Get-LocalSettings $c.Repo
        $second.model | Should -Be 'opus'
        $second.outputStyle | Should -Be $first.outputStyle
        @($second.permissions.additionalDirectories) | Should -Be @($first.permissions.additionalDirectories)
        $r.Text | Should -Not -Match 'turned off the agent'
    }
}

Describe 'crew overlay: the base branch of a new profile' {
    BeforeAll {
        # Writes origin/HEAD and its branch into the local repository. No remote exists, so nothing can be called.
        function Set-OriginHead([string]$Repo, [string]$Branch) {
            Invoke-Git $Repo @('update-ref', "refs/remotes/origin/$Branch", 'HEAD') | Out-Null
            Invoke-Git $Repo @('symbolic-ref', 'refs/remotes/origin/HEAD', "refs/remotes/origin/$Branch") | Out-Null
        }
        function Get-ProfilePath($Case) { return (Join-Path $Case.Root "$($Case.Name)/profile.md") }
        $script:TemplatePath = Join-Path $script:Repo 'templates/profile.md'
    }

    It 'fills the default branch of origin/HEAD, and crew check reports no base branch warning' {
        $c = New-Case
        Set-OriginHead $c.Repo 'develop'
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        $expected = (Get-Content -LiteralPath $script:TemplatePath -Raw).Replace('"defaultBranch": "main"', '"defaultBranch": "develop"')
        Get-Content -LiteralPath (Get-ProfilePath $c) -Raw | Should -BeExactly $expected
        $r.Text | Should -Match "base branch 'develop', read from origin/HEAD"
        $check = & pwsh -NoProfile -File $script:Script check $c.Repo -OpenSpecVersion $script:Pin 2>&1 | Out-String
        $check | Should -Match 'still the template'
        $check | Should -Not -Match 'commits\.defaultBranch'
    }

    It 'keeps a slash in the name of the default branch' {
        $c = New-Case
        Set-OriginHead $c.Repo 'release/next'
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        Get-Content -LiteralPath (Get-ProfilePath $c) -Raw | Should -Match '"defaultBranch": "release/next"'
    }

    It 'keeps the base branch of the template and says to check it when there is no origin/HEAD' {
        foreach ($withBranch in $false, $true) {
            $c = New-Case
            # A branch of origin without origin/HEAD.
            if ($withBranch) { Invoke-Git $c.Repo @('update-ref', 'refs/remotes/origin/develop', 'HEAD') | Out-Null }
            $r = Invoke-Overlay $c.Repo $c.Root
            $r.Code | Should -Be 0 -Because $r.Text
            Get-Content -LiteralPath (Get-ProfilePath $c) -Raw | Should -BeExactly (Get-Content -LiteralPath $script:TemplatePath -Raw)
            $r.Text | Should -Match 'no origin/HEAD.*Check commits\.defaultBranch'
        }
    }

    It 'never changes a profile that exists' {
        $c = New-Case
        Set-OriginHead $c.Repo 'develop'
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        $own = "My own profile.`n`"defaultBranch`": `"trunk`"`n"
        [System.IO.File]::WriteAllText((Get-ProfilePath $c), $own)
        $r = Invoke-Overlay $c.Repo $c.Root
        $r.Code | Should -Be 0 -Because $r.Text
        Get-Content -LiteralPath (Get-ProfilePath $c) -Raw | Should -BeExactly $own
        $r.Text | Should -Not -Match 'base branch'
        # Only a new profile is filled.
        Remove-Item -LiteralPath (Get-ProfilePath $c)
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        Get-Content -LiteralPath (Get-ProfilePath $c) -Raw | Should -Match '"defaultBranch": "develop"'
    }

    It 'the profile template has the key defaultBranch exactly once' {
        [regex]::Matches((Get-Content -LiteralPath $script:TemplatePath -Raw), '"defaultBranch"\s*:').Count | Should -Be 1
    }
}

Describe 'crew check: policies and overlay mode' {
    BeforeAll {
        function Invoke-PolicyCheck([string]$Checkout) {
            $out = & pwsh -NoProfile -File $script:Script check $Checkout -OpenSpecVersion $script:Pin -OpenSpecDryRun '{"changes":[],"notes":[],"failures":[],"asks":[]}' 2>&1 | Out-String
            return [pscustomobject]@{ Code = $LASTEXITCODE; Text = $out }
        }

        # Adds "policies": ["feedback"] to a profile.
        function Add-FeedbackPolicy([string]$ProfileFile) {
            $text = [System.IO.File]::ReadAllText($ProfileFile)
            $text | Should -Match '"addons": \[\]'
            [System.IO.File]::WriteAllText($ProfileFile, $text.Replace('"addons": []', '"addons": [], "policies": ["feedback"]'))
        }

        function Write-FeedbackPolicy([string]$Folder) {
            New-Item -ItemType Directory -Force -Path $Folder | Out-Null
            [System.IO.File]::WriteAllText((Join-Path $Folder 'feedback.md'), "---`nname: feedback`ndescription: d`n---`n`n# Feedback`n")
        }
    }

    It 'takes a policy from the overlay, in the main checkout and in a worktree' {
        $c = New-Case
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        $overlay = Join-Path $c.Root $c.Name
        Add-FeedbackPolicy (Join-Path $overlay 'profile.md')
        Write-FeedbackPolicy (Join-Path $overlay 'policies')
        $r = Invoke-PolicyCheck $c.Repo
        $r.Code | Should -Be 0 -Because $r.Text
        $r.Text | Should -Not -Match 'polic' -Because $r.Text

        $tree = Join-Path $c.Case 'tree'
        Invoke-Git $c.Repo @('worktree', 'add', '-q', '-b', 'change/x', $tree) | Out-Null
        (Invoke-Overlay $tree $c.Root).Code | Should -Be 0
        $r = Invoke-PolicyCheck $tree
        $r.Code | Should -Be 0 -Because $r.Text
        $r.Text | Should -Not -Match 'polic' -Because $r.Text
    }

    It 'reports an .agents/policies folder left in the checkout, tracked or not, and does not take a file from it' {
        $c = New-Case
        (Invoke-Overlay $c.Repo $c.Root).Code | Should -Be 0
        $overlay = [System.IO.Path]::GetFullPath((Join-Path $c.Root $c.Name))
        Add-FeedbackPolicy (Join-Path $overlay 'profile.md')
        Write-FeedbackPolicy (Join-Path $c.Repo '.agents/policies')
        $expected = 'error: \.agents/policies: .*Move the files of this folder to ''' + [regex]::Escape((Join-Path $overlay 'policies'))
        $missing = [regex]::Escape("The policy 'feedback' is in 'policies', but the file '$(Join-Path $overlay 'policies' 'feedback.md')' is missing")
        $r = Invoke-PolicyCheck $c.Repo
        $r.Code | Should -Be 1
        $r.Text | Should -Match $expected
        $r.Text | Should -Match $missing
        Invoke-Git $c.Repo @('add', '-f', '.agents/policies') | Out-Null
        $r = Invoke-PolicyCheck $c.Repo
        $r.Code | Should -Be 1
        $r.Text | Should -Match $expected
    }

    It 'takes a policy from .agents/policies in a repository with no overlay' {
        $c = New-Case
        $agents = Join-Path $c.Repo '.agents'
        New-Item -ItemType Directory -Path $agents | Out-Null
        Copy-Item -LiteralPath (Join-Path $script:Repo 'templates/profile.md') -Destination (Join-Path $agents 'profile.md')
        Add-FeedbackPolicy (Join-Path $agents 'profile.md')
        Write-FeedbackPolicy (Join-Path $agents 'policies')
        $r = Invoke-PolicyCheck $c.Repo
        $r.Code | Should -Be 0 -Because $r.Text
        $r.Text | Should -Not -Match 'polic' -Because $r.Text
    }
}

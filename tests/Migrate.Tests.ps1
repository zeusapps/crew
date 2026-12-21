# Tests for scripts/crew.ps1 migrate. Each test builds a fixture change in the temporary folder.
# The older ledgers here are small, hand-made files.

BeforeAll {
    $script:Repo = Split-Path -Parent $PSScriptRoot
    $script:Script = Join-Path $script:Repo 'scripts/crew.ps1'
    $script:Version = (Get-Content -LiteralPath (Join-Path $script:Repo 'templates/ledger.md') -TotalCount 1)
    $script:Work = Join-Path ([System.IO.Path]::GetTempPath()) ("crew-migrate-tests-" + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $script:Work | Out-Null

    function Write-File([string]$Root, [string]$Relative, [string]$Text) {
        $path = Join-Path $Root $Relative
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $path) | Out-Null
        [System.IO.File]::WriteAllText($path, $Text.Replace("`r`n", "`n"))
    }

    function Get-OldLedger([int]$Extra = 0) {
        $text = @'
# Findings: demo

Orchestrator-owned ledger.

## Current orchestrator

Advisory marker.

- Client / version: Claude Code 1.0.0
- Session identity: session-one
- Since (UTC): 2026-01-01 10:00
- Previous owner: none

## Gates

Gate A: approved. This section has no counterpart in the new format.

## Assignments and reservations

| Assignment | Role / owner | Client / model | Model override rationale | Task IDs / target | Report / evidence paths | Reserved new finding IDs | State | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code / sonnet | none | 1.1 | inline handoff | none | returned | a note |
| QA 1 | qa | Claude Code / sonnet | none | 1.1 | `qa-001.md` | QA-001-020 | reserved | |
| Analysis 1 | code-analyzer | Claude Code / opus | none | 1.1 | `analysis-001.md` | ANALYSIS-001-020 | Received | |
| Build 2 | developer | Claude Code / sonnet | none | 1.2 | inline handoff | none | assigned | |

## Summary

| ID | Source report(s) | Task / requirement | Severity | Blocking decision | Status | Owner | Latest verification |
| --- | --- | --- | --- | --- | --- | --- | --- |
| QA-001 | [QA 1](qa-001.md) | 1.1 | warning | Yes | verified | Build 2 | [QA 2](qa-002.md) |
| QA-002 | [QA 1](qa-001.md) | 1.2 | suggestion | No | deferred | step 3 | not needed |
| QA-003 | [QA 1](qa-001.md) | 1.3 | warning | Yes | assigned | Build 3 | pending |
| QA-004 | [QA 1](qa-001.md) | 1.3 | warning | Yes | resolved | Build 3 | pending |

## Finding details and history

### QA-001

A line with a pipe \| in it.
'@
        for ($i = 1; $i -le $Extra; $i++) { $text += "`n- Line $i of the history of this finding, with some words to make the line longer.`n" }
        return $text
    }

    function New-Change([string]$Name = 'demo') {
        $root = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        $change = Join-Path $root "openspec/changes/$Name"
        New-Item -ItemType Directory -Path (Join-Path $change 'reports') | Out-Null
        return @{ Root = $root; Change = $change; Reports = (Join-Path $change 'reports') }
    }

    function Invoke-Migrate([string]$Folder) {
        $text = & pwsh -NoProfile -File $script:Script migrate $Folder 2>&1 | Out-String
        return @{ Code = $LASTEXITCODE; Text = $text }
    }

    function Get-TreeHash([string]$Root) {
        $hashes = Get-ChildItem -LiteralPath $Root -Recurse -File -Force | Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' } |
            Sort-Object FullName | ForEach-Object { "$([System.IO.Path]::GetRelativePath($Root, $_.FullName)) $((Get-FileHash -LiteralPath $_.FullName).Hash)" }
        return $hashes -join "`n"
    }

    function Get-Section([string]$Text, [string]$Heading) {
        $lines = $Text -split "`n"
        $start = [array]::IndexOf($lines, "## $Heading")
        $end = $start + 1
        while ($end -lt $lines.Count -and $lines[$end] -notmatch '^## ') { $end++ }
        return ($lines[($start + 1)..($end - 1)] -join "`n")
    }
}

AfterAll {
    Remove-Item -LiteralPath $script:Work -Recurse -Force -ErrorAction SilentlyContinue
}

Describe 'crew migrate' {
    Context 'a change in progress with the older ledger' {
        BeforeEach {
            $script:C = New-Change
            $script:Old = Get-OldLedger
            Write-File $script:C.Reports 'findings.md' $script:Old
            $script:Result = Invoke-Migrate $script:C.Change
            $script:New = [System.IO.File]::ReadAllText((Join-Path $script:C.Reports 'ledger.md'))
        }

        It 'writes a current ledger, removes the older file and exits with success' {
            $script:Result.Code | Should -Be 0
            ($script:New -split "`n")[0] | Should -BeExactly $script:Version
            Test-Path -LiteralPath (Join-Path $script:C.Reports 'findings.md') | Should -BeFalse
        }

        It 'has the eight headings in order, then the older text' {
            $head = $script:New.Substring(0, $script:New.IndexOf("## Before format 1`n") + 20)
            $headings = @($head -split "`n" | Where-Object { $_ -match '^## ' })
            $headings | Should -Be @('## Now', '## Current orchestrator', '## User decisions', '## Runs', '## Findings', '## History',
                '## Follow-ups', '## Completion', '## Before format 1')
        }

        It 'keeps every line of the older ledger unchanged' {
            $lines = $script:New -split "`n"
            foreach ($line in ($script:Old -split "`n")) { $lines | Should -Contain $line }
        }

        It 'leaves the Now block and the user decisions for the PM' {
            (Get-Section $script:New 'Now') | Should -Match 'Migrated from format 0; to be filled by the PM'
            (Get-Section $script:New 'User decisions') | Should -Match 'to be filled by the PM'
        }

        It 'copies the fields of the current orchestrator' {
            $section = Get-Section $script:New 'Current orchestrator'
            $section | Should -Match '- Session identity: session-one'
            $section | Should -Not -Match 'Advisory marker'
        }

        It 'maps the runs by heading and marks what it cannot rebuild' {
            $rows = @((Get-Section $script:New 'Runs') -split "`n" | Where-Object { $_ -match '^\| (Build|QA|Analysis) ' })
            $rows.Count | Should -Be 4
            $rows[0] | Should -Be '| Build 1 | developer | Claude Code / sonnet | none | 1.1 | not recorded | not recorded | not recorded | handed off | inline handoff | none |'
            $rows[1] | Should -Be '| QA 1 | qa | Claude Code / sonnet | none | 1.1 | not recorded | not recorded | not recorded | running | `qa-001.md` | QA-001-020 |'
            $rows[2] | Should -Match '\| not recorded \| `analysis-001\.md` \|'
            $rows[3] | Should -Match '\| running \| inline handoff \|'
        }

        It 'maps the findings, open first, with the counts' {
            $section = Get-Section $script:New 'Findings'
            $section | Should -Match 'Open 2 · deferred 1 · verified 1 · dismissed 0 · duplicate 0'
            $ids = @($section -split "`n" | Where-Object { $_ -match '^\| QA-' } | ForEach-Object { ($_ -split ' \| ')[0] -replace '^\| ', '' })
            $ids | Should -Be @('QA-003', 'QA-004', 'QA-002', 'QA-001')
            $section | Should -Match '\| QA-001 \| \[QA 1\]\(qa-001\.md\) \| 1\.1 \| warning \| Yes \| verified \| Build 2 \| \[QA 2\]\(qa-002\.md\) \|'
        }

        It 'lists what it did not read' {
            $script:Result.Text | Should -Match "section 'Gates'"
            $script:Result.Text | Should -Match "section 'Finding details and history'"
            $script:Result.Text | Should -Match "Assignments column 'Notes'"
            $script:Result.Text | Should -Match '1 run state\(s\) taken as .not recorded., 1 different, for example: Received'
            $script:Result.Text | Should -Match 'finding status\(es\) counted as open: resolved'
            $script:Result.Text | Should -Not -Match "section 'Current orchestrator'"
        }

        It 'writes its own first History entry with the time and the summary, and no placeholder' {
            $history = Get-Section $script:New 'History'
            $history | Should -Match '(?m)^### \d{4}-\d{2}-\d{2} \d{2}:\d{2} · crew migrate$'
            $history | Should -Match '(?m)^- Runs: 4 run\(s\)'
            $history | Should -Match '(?m)^- Findings: 4 finding\(s\)'
            $history | Should -Match "(?m)^- Not read \(kept only under 'Before format 1'\): "
            $history | Should -Not -Match '<timestamp>|<event>'
            $script:New | Should -Not -Match '<timestamp> · <event>'
            $script:Result.Text | Should -Match 'the PM fills the Now block and the User decisions'
            $script:Result.Text | Should -Not -Match 'History entry'
        }

        It 'does nothing the second time and says the ledger is current' {
            $hash = Get-TreeHash $script:C.Root
            $again = Invoke-Migrate $script:C.Change
            $again.Code | Should -Be 0
            $again.Text | Should -Match 'current ledger'
            Get-TreeHash $script:C.Root | Should -BeExactly $hash
        }
    }

    It 'uses the given time for the History heading' {
        $c = New-Change
        Write-File $c.Reports 'findings.md' (Get-OldLedger)
        & pwsh -NoProfile -File $script:Script migrate $c.Change -Now '2026-12-21 09:30' 2>&1 | Out-Null
        $new = [System.IO.File]::ReadAllText((Join-Path $c.Reports 'ledger.md'))
        (Get-Section $new 'History') | Should -Match '(?m)^### 2026-12-21 09:30 · crew migrate$'
    }

    It 'counts and orders findings of all eight known statuses and one unknown status' {
        $c = New-Change
        $rows = @(
            @('F-01', 'duplicate'), @('F-02', 'verified'), @('F-03', 'dismissed'), @('F-04', 'deferred'),
            @('F-05', 'reported'), @('F-06', 'resolved'), @('F-07', 'assigned'),
            @('F-08', 'awaiting-verification'), @('F-09', 'awaiting-user-decision')
        ) | ForEach-Object { "| $($_[0]) | [QA 1](qa-001.md) | 1.1 | warning | No | $($_[1]) | Build 1 | pending |" }
        $text = @(
            '# Findings: demo', '', '## Summary', '',
            '| ID | Source report(s) | Task / requirement | Severity | Blocking decision | Status | Owner | Latest verification |',
            '| --- | --- | --- | --- | --- | --- | --- | --- |'
        ) + $rows + @('')
        Write-File $c.Reports 'findings.md' ($text -join "`n")
        $r = Invoke-Migrate $c.Change
        $r.Code | Should -Be 0
        $section = Get-Section ([System.IO.File]::ReadAllText((Join-Path $c.Reports 'ledger.md'))) 'Findings'
        $section | Should -Match 'Open 5 · deferred 1 · verified 1 · dismissed 1 · duplicate 1'
        $ids = @($section -split "`n" | Where-Object { $_ -match '^\| F-' } | ForEach-Object { ($_ -split ' \| ')[0] -replace '^\| ', '' })
        $ids | Should -Be @('F-05', 'F-06', 'F-07', 'F-08', 'F-09', 'F-04', 'F-01', 'F-02', 'F-03')
        $r.Text | Should -Match 'finding status\(es\) counted as open: resolved'
        $r.Text | Should -Match '9 finding\(s\): open 5, deferred 1, verified 1, dismissed 1, duplicate 1'
    }

    It 'reads older run states by their words, with the real values of the design' {
        $states = @(
            @('reserved', 'running'), @('reserved; wait for the build', 'running'), @('assigned', 'running'),
            @('assigned; DEV013 source handoff complete', 'running'), @('Running', 'running'),
            @('assigned; first returned, handed off earlier', 'running'),
            @('returned (done: build passed, full suite 2010 of 2010)', 'handed off'), @('returned (done, no defects)', 'handed off'),
            @('returned; report ready', 'handed off'), @('accepted; evidence checked', 'handed off'),
            @('accepted report; no findings', 'handed off'), @('accepted evidence; screenshots', 'handed off'),
            @('stable correction handed off; QA next', 'handed off'),
            @('returned (partial: tasks 1.1 only)', 'partial'), @('returned (partial)', 'partial'),
            @('partial returned; map/pin ready', 'partial'), @('returned partial; two tasks left', 'partial'),
            @('returned (blocked: the 1.1 test fails)', 'partial'),
            @('cancelled: never started, replaced by Build 9', 'stopped: PM'),
            @('returned; assigned to QA next', 'handed off'), @('cancelled before it was handed off', 'stopped: PM'),
            @('canceled', 'stopped: PM'),
            @('implementation released', 'not recorded')
        )
        $c = New-Change
        $i = 0
        $lines = @('# Findings: demo', '', '## Assignments and reservations', '',
            '| Assignment | Role / owner | Client / model | Model override rationale | Task IDs / target | Report / evidence paths | Reserved new finding IDs | State | Notes |',
            '| --- | --- | --- | --- | --- | --- | --- | --- | --- |')
        foreach ($s in $states) { $i++; $lines += "| Run $i | developer | Claude Code / sonnet | none | 1.1 | inline | none | $($s[0]) | |" }
        Write-File $c.Reports 'findings.md' (($lines + '') -join "`n")
        $r = Invoke-Migrate $c.Change
        $r.Code | Should -Be 0
        $rows = @((Get-Section ([System.IO.File]::ReadAllText((Join-Path $c.Reports 'ledger.md'))) 'Runs') -split "`n" | Where-Object { $_ -match '^\| Run \d' })
        $rows.Count | Should -Be $states.Count
        for ($k = 0; $k -lt $states.Count; $k++) {
            ($rows[$k] -split ' \| ')[8] | Should -BeExactly $states[$k][1] -Because $states[$k][0]
        }
        $r.Text | Should -Match "1 run state\(s\) taken as .not recorded., 1 different, for example: implementation released"
        $r.Text | Should -Match 'Runs: 23 run\(s\), 6 running, 8 handed off, 1 not recorded, 5 partial, 3 stopped: PM\.'
    }

    It 'reads a finding status by its first word and lists the shortened statuses' {
        $c = New-Change
        $statuses = @('duplicate of ANALYSIS-040', 'duplicate of ANALYSIS-001', 'deferred (known limitation in design.md)', 'verified', 'weird thing', 'awaiting-verification (QA-002)')
        $rows = @(); $n = 0
        foreach ($st in $statuses) { $n++; $rows += "| F-0$n | [QA 1](qa-001.md) | 1.1 | warning | No | $st | Build 1 | pending |" }
        $text = @('# Findings: demo', '', '## Summary', '',
            '| ID | Source report(s) | Task / requirement | Severity | Blocking decision | Status | Owner | Latest verification |',
            '| --- | --- | --- | --- | --- | --- | --- | --- |') + $rows + @('')
        Write-File $c.Reports 'findings.md' ($text -join "`n")
        $r = Invoke-Migrate $c.Change
        $r.Code | Should -Be 0
        $new = [System.IO.File]::ReadAllText((Join-Path $c.Reports 'ledger.md'))
        $section = Get-Section $new 'Findings'
        $section | Should -Match 'Open 2 · deferred 1 · verified 1 · dismissed 0 · duplicate 2'
        $section | Should -Match '\| F-06 \| .* \| awaiting-verification \| Build 1 \|'
        $section | Should -Match '\| F-01 \| .* \| duplicate \| Build 1 \|'
        $section | Should -Match '\| F-03 \| .* \| deferred \| Build 1 \|'
        $r.Text | Should -Match 'finding status\(es\) shortened to their first word: duplicate of ANALYSIS-040, duplicate of ANALYSIS-001, deferred \(known limitation in design\.md\), awaiting-verification \(QA-002\)'
        $r.Text | Should -Match 'counted as open: weird thing'
        $new | Should -Match '(?m)^\| F-01 .*duplicate of ANALYSIS-040' -Because 'the full old text stays in Before format'
    }

    It 'lists the missing sections in the same order on every run' {
        $texts = foreach ($k in 1..2) {
            $c = New-Change
            Write-File $c.Reports 'findings.md' "# Findings: demo`n`n## Gates`n`nGate A.`n"
            (Invoke-Migrate $c.Change).Text
        }
        $line = { param($t) @($t -split "`n" | Where-Object { $_ -like 'Not read*' })[0] }
        (& $line $texts[0]) | Should -BeExactly (& $line $texts[1])
        (& $line $texts[0]) | Should -Match "section 'Current orchestrator' was not found; section 'Assignments and reservations' was not found; section 'Summary' was not found"
        (& $line $texts[0]) | Should -Not -Match 'no known field'
        ((& $line $texts[0]) -split "section 'Current orchestrator'").Count | Should -Be 2
    }

    It 'reads the older headings Source and Blocking and prefers the newer ones' {
        $c = New-Change
        $text = @('# Findings: demo', '', '## Summary', '',
            '| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Latest verification |',
            '| --- | --- | --- | --- | --- | --- | --- | --- |',
            '| F-01 | [QA 1](qa-001.md) | 1.1 | warning | Yes | verified | Build 1 | pending |', '')
        Write-File $c.Reports 'findings.md' ($text -join "`n")
        $r = Invoke-Migrate $c.Change
        $r.Code | Should -Be 0
        $section = Get-Section ([System.IO.File]::ReadAllText((Join-Path $c.Reports 'ledger.md'))) 'Findings'
        $section | Should -Match '\| F-01 \| \[QA 1\]\(qa-001\.md\) \| 1\.1 \| warning \| Yes \| verified \| Build 1 \| pending \|'
        $r.Text | Should -Not -Match "Summary column"
        $both = @('# Findings: demo', '', '## Summary', '',
            '| ID | Source | Source report(s) | Task / requirement | Severity | Blocking | Blocking decision | Status | Owner | Latest verification |',
            '| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |',
            '| F-01 | older | newer | 1.1 | warning | no | yes | verified | Build 1 | pending |', '')
        $c2 = New-Change
        Write-File $c2.Reports 'findings.md' ($both -join "`n")
        (Invoke-Migrate $c2.Change).Code | Should -Be 0
        (Get-Section ([System.IO.File]::ReadAllText((Join-Path $c2.Reports 'ledger.md'))) 'Findings') | Should -Match '\| F-01 \| newer \| 1\.1 \| warning \| yes \| verified '
    }

    It 'adds the handoff word for word and removes it' {
        $c = New-Change
        $handoff = "# Handoff`n`nThe state of the change.`n`n## Open choices`n`n- Choice one`n    indented line`n"
        Write-File $c.Reports 'findings.md' (Get-OldLedger)
        Write-File $c.Reports 'handoff.md' $handoff
        $result = Invoke-Migrate $c.Change
        $result.Code | Should -Be 0
        Test-Path -LiteralPath (Join-Path $c.Reports 'handoff.md') | Should -BeFalse
        $lines = ([System.IO.File]::ReadAllText((Join-Path $c.Reports 'ledger.md')) -split "`n")
        foreach ($line in ($handoff.TrimEnd("`n") -split "`n")) { $lines | Should -Contain $line }
    }

    It 'keeps a code fence of the older text from closing the ledger fence' {
        $c = New-Change
        $four = '`' * 4
        Write-File $c.Reports 'findings.md' ((Get-OldLedger) + "`n${four}markdown`n## A heading in a fence`n${four}`n")
        (Invoke-Migrate $c.Change).Code | Should -Be 0
        $text = [System.IO.File]::ReadAllText((Join-Path $c.Reports 'ledger.md'))
        $text | Should -Match ('(?m)^' + ('`' * 5) + 'markdown$')
        $text | Should -Match ('(?m)^' + ('`' * 5) + '$')
    }

    It 'reads a CRLF ledger and keeps its lines' {
        $c = New-Change
        [System.IO.File]::WriteAllText((Join-Path $c.Reports 'findings.md'), (Get-OldLedger).Replace("`n", "`r`n"))
        (Invoke-Migrate $c.Change).Code | Should -Be 0
        $lines = ([System.IO.File]::ReadAllText((Join-Path $c.Reports 'ledger.md')) -split "`n")
        foreach ($line in ((Get-OldLedger) -split "`n")) { $lines | Should -Contain $line }
        (Get-Section ($lines -join "`n") 'Findings') | Should -Match 'Open 2 '
    }

    It 'changes nothing for a current ledger' {
        $c = New-Change
        Write-File $c.Reports 'ledger.md' "$script:Version`n`n# Ledger: demo`n"
        Write-File $c.Reports 'findings.md' (Get-OldLedger)
        $hash = Get-TreeHash $c.Root
        $result = Invoke-Migrate $c.Change
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'current ledger'
        Get-TreeHash $c.Root | Should -BeExactly $hash
    }

    It 'says there is nothing to migrate for a change with no reports' {
        $c = New-Change
        Remove-Item -LiteralPath $c.Reports
        $hash = Get-TreeHash $c.Root
        $result = Invoke-Migrate $c.Change
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'nothing to migrate'
        Get-TreeHash $c.Root | Should -BeExactly $hash
        Test-Path -LiteralPath (Join-Path $c.Change 'reports') | Should -BeFalse
    }

    It 'says there is nothing to migrate for reports without an older ledger' {
        $c = New-Change
        Write-File $c.Reports 'qa-001.md' "# QA`n"
        $hash = Get-TreeHash $c.Root
        $result = Invoke-Migrate $c.Change
        $result.Code | Should -Be 0
        $result.Text | Should -Match 'nothing to migrate'
        Get-TreeHash $c.Root | Should -BeExactly $hash
    }

    It 'refuses an archived change and changes nothing' {
        $root = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        $reports = Join-Path $root 'openspec/changes/archive/2026-01-01-demo/reports'
        New-Item -ItemType Directory -Path $reports | Out-Null
        Write-File $reports 'findings.md' (Get-OldLedger)
        $hash = Get-TreeHash $root
        $result = Invoke-Migrate (Split-Path -Parent $reports)
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'archived'
        $result.Text | Should -Match 'keep their ledgers'
        Get-TreeHash $root | Should -BeExactly $hash
    }

    It 'refuses an archived change whatever the letter case' {
        $root = Join-Path $script:Work ([guid]::NewGuid().ToString('N'))
        $reports = Join-Path $root 'openspec/Changes/ARCHIVE/2026-01-01-demo/reports'
        New-Item -ItemType Directory -Path $reports | Out-Null
        Write-File $reports 'findings.md' (Get-OldLedger)
        $hash = Get-TreeHash $root
        $result = Invoke-Migrate (Split-Path -Parent $reports)
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'archived'
        Get-TreeHash $root | Should -BeExactly $hash
    }

    It 'refuses a ledger in an unknown format and changes nothing' {
        $c = New-Change
        Write-File $c.Reports 'ledger.md' "Ledger format: 0`n"
        $hash = Get-TreeHash $c.Root
        $result = Invoke-Migrate $c.Change
        $result.Code | Should -Be 1
        $result.Text | Should -Match 'knows no older format'
        Get-TreeHash $c.Root | Should -BeExactly $hash
    }

    It 'touches no file outside the reports folder' {
        $c = New-Change
        Write-File $c.Change 'proposal.md' "Proposal.`n"
        Write-File $c.Root 'other.txt' "Other.`n"
        Write-File $c.Reports 'findings.md' (Get-OldLedger)
        Write-File $c.Reports 'qa-001.md' "# QA`n"
        $outside = { Get-TreeHash $c.Root | ForEach-Object { $_ -split "`n" } | Where-Object { $_ -notmatch '^openspec[\\/]changes[\\/]demo[\\/]reports[\\/]' } }
        $before = (& $outside) -join "`n"
        (Invoke-Migrate $c.Change).Code | Should -Be 0
        ((& $outside) -join "`n") | Should -BeExactly $before
        Test-Path -LiteralPath (Join-Path $c.Reports 'qa-001.md') | Should -BeTrue
    }

    It 'gives a usage error with exit code 2 for a missing folder' {
        & pwsh -NoProfile -File $script:Script migrate (Join-Path $script:Work 'does-not-exist') 2>&1 | Out-Null
        $LASTEXITCODE | Should -Be 2
        (& pwsh -NoProfile -File $script:Script migrate 2>&1 | Out-String) | Should -Match 'Usage: .*migrate <change folder>'
        $LASTEXITCODE | Should -Be 2
    }

    It 'shows a rename in git status after git add of the reports folder' {
        $c = New-Change
        Write-File $c.Reports 'findings.md' (Get-OldLedger 60)
        $git = @('-C', $c.Root)
        $env:GIT_CONFIG_GLOBAL = [System.IO.Path]::GetTempFileName(); $env:GIT_CONFIG_SYSTEM = $env:GIT_CONFIG_GLOBAL
        try {
            & git @git init -q
            & git @git config user.name Test
            & git @git config user.email test@example.invalid
            & git @git config commit.gpgsign false
            & git @git add -A
            & git @git commit -q -m 'older ledger'
            (Invoke-Migrate $c.Change).Code | Should -Be 0
            & git @git add openspec/changes/demo/reports
            $status = @(& git @git status --porcelain)
            $status.Count | Should -Be 1
            $status[0] | Should -Match '^R  openspec/changes/demo/reports/findings\.md -> openspec/changes/demo/reports/ledger\.md$'
        } finally {
            Remove-Item -LiteralPath $env:GIT_CONFIG_GLOBAL -Force -ErrorAction SilentlyContinue
            Remove-Item Env:GIT_CONFIG_GLOBAL, Env:GIT_CONFIG_SYSTEM
        }
    }
}

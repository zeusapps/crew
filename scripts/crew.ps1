#Requires -Version 7.0
<#
.SYNOPSIS
Crew's command line. Three subcommands: check, migrate and overlay.

.DESCRIPTION
crew.ps1 check <repository>
Reports where a repository breaks Crew's rules: a missing or invalid profile, project roles, skills, templates
or add-ons that use a Crew name or the `crew` prefix, roles that the profile does not register, settings that
Crew does not define (the old keys optionalRoles and reviewTier get a message with the key to use), add-ons
that the profile turns on but no folder holds, an addon.md with wrong front matter, an add-on whose profile
section is missing, a `policies` setting that is not a list of names, a policy name that is not one of Crew's, a
listed policy whose file is missing or whose front matter lacks name or description or gives another name than the
file's, a review setting with a role that is not a reviewer that is on, a review.final without qa (unless the project
replaces the team policy),
a review.fixRounds outside 1 to 5, a review.suggestions other than defer or fix-small, a models setting that is not one
object, names a role that is not on, or holds an unknown model, effort or overrides value, OpenSpec versions that
differ, a missing OpenSpec workflow skill, and a missing `skillsScope: project` in openspec/config.yaml. It warns when the profile is still the kit's
templates/profile.md (line endings, trailing spaces and the value of commits.defaultBranch left out). It warns about a
project's policy file that the profile does not list, and about a setting that has no effect because the project
replaces its policy and the project's file does not name the setting. It warns when a Claude Code settings file sets
`agent` to a value that is not empty: it reads .claude/settings.local.json and .claude/settings.json of the
repository and then ~/.claude/settings.json, and the first file that has the key decides. It does not see managed
settings or the --agent flag. For OpenSpec skills without a generatedBy line (OpenSpec 2),
it runs `openspec update --dry-run --json <repository>` once, and warns when the result lists a change to a file in the repository (a change to a file in the home folder does not count). When the dry run fails, the warning gives the CLI's message.
For each open change, it warns when the Now block's Stage line of the current ledger does not start with a stage
number and a dot ("1. " to "6. ") or with "Gate A" or "Gate B". In a Git repository (.git is a folder or a file) with
commits.defaultBranch set, it warns when the branch is neither a local branch nor a branch of origin.
It reports an error when commits.flow is a value other than merge or pull-request, when commits.pullRequestSkill is
not the name of a skill in the profile's skills list, when commits.pullRequestApproval is a value other than ask or
standing, and when either of these two entries is set while commits.flow is not pull-request.
It checks the value of a setting of review or commits only while Crew's default of that setting's policy is in force,
and a check that joins two settings only while both policies are defaults. The checks that review.groups and
review.final are lists, and the check for unknown keys, always apply.
When the repository's Git configuration has crew.overlay (overlay mode, see overlay below), it reads the profile from <overlay>/profile.md,
the changes from <overlay>/store/openspec/changes, and the OpenSpec skills, config and dry run from the store; problem lines name the
overlay's files by absolute path. A project's add-ons are then in <overlay>/addons/ and its policies in
<overlay>/policies/, and an .agents/addons/ or .agents/policies/ folder in the checkout is an error. It reports an error for each tracked Crew file (.agents/profile.md, .claude/settings.local.json,
AGENTS.override.md, files under openspec/), and a warning for a missing client file, skill copy or exclude line in the checked checkout, with
the advice to run crew overlay there. Without crew.overlay, nothing of this applies.
It reads and never writes.
Crew's add-ons are the folders of <kit>/addons/. A project's add-ons are in .agents/addons/<name>/addon.md, or in
<overlay>/addons/<name>/addon.md in overlay mode.
Crew's policies are the files of <kit>/policies/. A project's policy is .agents/policies/<name>.md, or
<overlay>/policies/<name>.md in overlay mode.
Each problem is one line: "<error|warning>: <file>: <what to do>". File paths are relative to the repository.
Exit code: 0 for no problem or warnings only, 1 for at least one error, 2 for a usage error.

crew.ps1 migrate <change folder>
Brings an older ledger of an open change to the current format, once. It reads the ledger's first line and the
kit's templates/ledger.md. When the ledger is current it changes nothing. When the change has no older ledger it
says so. Otherwise it writes reports/ledger.md, keeps the older text word for word in a section at the end,
fills the Current orchestrator, Runs and Findings sections where it can read the older ledger, writes the first
History entry (the UTC time, `crew migrate`, the summary lines and the Not read line), and removes the
older files. It lists what it did not read. It writes only in the change's reports/ folder and runs no Git
command. A folder under openspec/changes/archive/ is an error: archived changes keep their ledgers.
Exit code: 0 for a migration, a current ledger or nothing to migrate, 1 for an error, 2 for a usage error.

crew.ps1 overlay <checkout> [-Name <name>] [-OverlayRoot <folder>]
Sets up overlay mode for the Git checkout (or worktree): Crew keeps its files outside the team's repository. It
creates the overlay folder <OverlayRoot>/<name> (default $HOME/agent-work/<name>; the name is the folder name of the
repository's main checkout) with profile.md from the kit's template and an OpenSpec store in store/ (no Git),
registered under the id crew-<name> (lower case, any run of characters other than letters and digits becomes one
hyphen: OpenSpec wants kebab-case). It runs `openspec init --tools claude,codex --scope project` in the store to
generate the OpenSpec skills there, with a private OpenSpec configuration (a custom profile with exactly Crew's six workflows) in a
temporary folder that it deletes afterwards; the machine's OpenSpec profile and configuration are not read or changed. It records crew.overlay and crew.store with `git config --local` (every
worktree of the repository reads them). In the checkout it writes .claude/settings.local.json (outputStyle
crew:PM and the overlay folder in permissions.additionalDirectories; other settings kept), AGENTS.override.md
(the Crew PM line for Codex, and the instruction to follow AGENTS.md) and copies of the openspec skill folders into
.claude/skills/ and .agents/skills/, and adds these paths once to .git/info/exclude. Run it again in each new
worktree, and after an OpenSpec update: it keeps the profile and the store, and refreshes the rest.
When ~/.claude/settings.json sets `agent` to a value that is not empty, and neither .claude/settings.local.json nor
.claude/settings.json of the checkout has an `agent` key, it writes `"agent": ""` into the local settings and says
which agent it turned off. An `agent` of the local file or of the repository's own settings file stays.
When it writes a new profile, it sets commits.defaultBranch to the repository's default branch, read from origin/HEAD
in the local repository, with no call to the remote. With no origin/HEAD, the value of the template stays, and the
command says so. It never changes a profile that exists.
It never changes a tracked file, .gitignore or a commit. It stops with an error, before it writes anything, when
the repository tracks a path that it would write, when AGENTS.override.md exists and is not Crew's, when
.claude/settings.local.json is not a JSON object, or when the openspec command is missing or is not the pinned
version; the message gives the command that installs the pinned version. A failed OpenSpec command stops it with the CLI's message.
Exit code: 0 for a setup, 1 for an error, 2 for a usage error.

The kit folder (the pin file openspec-version.txt) is the parent of the folder that holds this script:
the repository root for scripts/crew.ps1, and the kit folder for <kit>/bin/crew.ps1.

.PARAMETER OpenSpecVersion
For tests only. Used as the installed OpenSpec CLI version instead of running `openspec --version`.

.PARAMETER OpenSpecDryRun
For tests only. Used as the output of `openspec update --dry-run --json` instead of running the command.

.PARAMETER Name
For overlay. The overlay's name, instead of the folder name of the main checkout.

.PARAMETER OverlayRoot
For overlay. The folder that holds overlays, instead of $HOME/agent-work ($HOME follows the HOME and USERPROFILE variables). Use it to keep overlays elsewhere.
#>
param(
    [Parameter(Position = 0)][string]$Command,
    [Parameter(Position = 1)][string]$Target,
    [string]$OpenSpecVersion,
    [string]$OpenSpecDryRun,
    [string]$Name,
    [string]$OverlayRoot
)

$ErrorActionPreference = 'Stop'

# --- Tables --------------------------------------------------------------------------------------------
# Crew's own names. A project may not use them, nor the `crew-` form, nor any name that starts with `crew`.
$CrewNames = @{
    role     = @('developer', 'qa', 'code-analyzer', 'bug-hunter', 'pm')
    skill    = @('pm')
    template = @('qa-report', 'analysis-report', 'bug-hunt-report', 'ledger', 'profile', 'brief')
}

# The OpenSpec skills that Crew's workflow uses. `crew check` warns for each one that a repository lacks.
$WorkflowSkills = @('openspec-explore', 'openspec-propose', 'openspec-apply-change', 'openspec-verify-change', 'openspec-archive-change', 'openspec-update-change')

# Format 0, the older ledger (the step 1 template). These names live only here, never in role text.
$Format0 = @{ Ledger = 'findings.md'; Handoff = 'handoff.md' }
# The sections of the older ledger, in the order of the older format. "Not read" lists a missing section in this order.
$Format0Sections = [ordered]@{ Orchestrator = 'Current orchestrator'; Runs = 'Assignments and reservations'; Findings = 'Summary' }
$OrchestratorFields = @('Client / version', 'Session identity', 'Since \(UTC\)', 'Previous owner')
# New column of the ledger -> older column, or a list of older headings (the first one that the older table has wins).
# A new column that is not here is `not recorded`.
$Format0RunColumns = @{
    'Run' = 'Assignment'; 'Role' = 'Role / owner'; 'Client / model' = 'Client / model'
    'Override reason' = 'Model override rationale'; 'Scope' = 'Task IDs / target'
    'Outputs' = 'Report / evidence paths'; 'Reserved IDs' = 'Reserved new finding IDs'; 'Outcome' = 'State'
}
$Format0FindingColumns = @{
    'ID' = 'ID'; 'Source' = @('Source report(s)', 'Source'); 'Task / requirement' = 'Task / requirement'; 'Severity' = 'Severity'
    'Blocking' = @('Blocking decision', 'Blocking'); 'Status' = 'Status'; 'Owner' = 'Owner'; 'Verified by' = 'Latest verification'
}
# Older run state -> outcome, by words. The first rule that matches wins. Any other state becomes `not recorded` and is listed.
$Format0StateRules = @(
    @{ Outcome = 'running'; Test = { param($w) @('reserved', 'assigned', 'running') -contains $w[0] } }
    @{ Outcome = 'partial'; Test = { param($w) $w -contains 'partial' -or $w -contains 'blocked' } }
    @{ Outcome = 'stopped: PM'; Test = { param($w) $w -contains 'cancelled' -or $w -contains 'canceled' } }
    @{ Outcome = 'handed off'; Test = { param($w) @('returned', 'accepted') -contains $w[0] -or ($w -join ' ') -match '(^| )handed off( |$)' } }
)
function Get-Format0Outcome([string]$State) {
    $words = @($State.ToLowerInvariant() -split '[^a-z]+' | Where-Object { $_ -ne '' })
    if ($words.Count -eq 0) { return $null }
    foreach ($rule in $Format0StateRules) { if (& $rule.Test $words) { return $rule.Outcome } }
    return $null
}
# Finding status -> slot: 0 open, 1 deferred, 2 verified, 3 dismissed, 4 duplicate. The count line uses the slot; the
# sort group is min(slot, 2). An unknown status gets slot 0 (counted as open) and is listed.
$FindingSlots = @{
    reported = 0; assigned = 0; 'awaiting-verification' = 0; 'awaiting-user-decision' = 0
    deferred = 1; verified = 2; dismissed = 3; duplicate = 4
}

# The required headings of the profile (templates/profile.md).
$Headings = @('Product', 'Commands', 'Layout', 'Product rules', 'Scope of robustness', 'Tests', 'Safety',
    'Settings and extensions')

# The keys of the settings block (design decision 5).
$SettingsKeys = @('addons', 'policies', 'review', 'models', 'platforms', 'clients', 'commits', 'roles', 'skills')
$EntryKeys = @{
    platforms = @('name', 'checks')
    commits   = @('defaultBranch', 'ciCheck', 'flow', 'pullRequestSkill', 'pullRequestApproval')
    roles     = @('name', 'purpose', 'when', 'findingPrefix')
    skills    = @('name', 'when')
    review    = @('groups', 'final', 'fixRounds', 'suggestions')
}
# Keys of an older format, and the message that says what to use now.
$OldKeys = @{
    optionalRoles = "Use 'addons' (the names of the add-ons that are on) instead."
    reviewTier    = "Use the 'review' setting (where roles review) instead."
}
# The front matter of an addon.md: flat `key: value` lines.
$AddonRequired = @('name', 'description', 'readers')
$AddonOptional = @('role', 'section')
# The settings that are options of a default policy. Under a replaced policy, such a setting has no effect unless the
# project's policy file names it.
$PolicySettings = [ordered]@{
    team      = @('review.groups', 'review.final')
    triage    = @('review.fixRounds', 'review.suggestions')
    approvals = @('commits.pullRequestApproval')
    delivery  = @('commits.flow', 'commits.ciCheck', 'commits.pullRequestSkill')
}
# Reviewers that need no add-on.
$BaseReviewers = @('qa', 'code-analyzer')
# The values of the `models` setting: what Claude Code's subagent start accepts, and the `overrides` values.
$ModelNames = @('haiku', 'sonnet', 'opus', 'fable')
$EffortNames = @('low', 'medium', 'high', 'xhigh', 'max')
$OverrideValues = @('ask', 'never')
# The values of commits.flow: how a change reaches the default branch.
$FlowValues = @('merge', 'pull-request')
# The values of commits.pullRequestApproval: whether the PM asks before it opens a pull request.
$ApprovalValues = @('ask', 'standing')
# The values of review.suggestions: what happens to a finding that the severity gate leaves out.
$SuggestionValues = @('defer', 'fix-small')
# ---------------------------------------------------------------------------------------------------------

$problems = [System.Collections.Generic.List[object]]::new()
function Add-Problem([string]$Kind, [string]$File, [string]$Text) {
    $problems.Add([pscustomobject]@{ Kind = $Kind; File = $File; Text = $Text })
}

# Overlay mode (set by Invoke-Check): the overlay folder and its store root. $ProfileShown names the profile in problem lines.
$script:OverlayDir = $null
$script:StoreRoot = $null
$script:ProfileShown = '.agents/profile.md'

# A path below the repository is shown relative to it; any other path (the overlay's files) is shown in full.
function Get-Relative([string]$Path) {
    $relative = [System.IO.Path]::GetRelativePath($script:Repo, $Path).Replace('\', '/')
    if ($relative -eq '..' -or $relative.StartsWith('../') -or [System.IO.Path]::IsPathRooted($relative)) { return [System.IO.Path]::GetFullPath($Path) }
    return $relative
}

function Get-Files([string]$Folder, [string]$Filter) {
    $path = Join-Path $script:Repo $Folder
    if (-not (Test-Path -LiteralPath $path -PathType Container)) { return @() }
    return @(Get-ChildItem -LiteralPath $path -Filter $Filter -File | Sort-Object Name)
}

function Get-Folders([string]$Folder, [string]$Root = $script:Repo) {
    $path = Join-Path $Root $Folder
    if (-not (Test-Path -LiteralPath $path -PathType Container)) { return @() }
    return @(Get-ChildItem -LiteralPath $path -Directory | Sort-Object Name)
}

# An error when the name is one of Crew's, in either form, or starts with `crew`.
function Test-Shadow([string]$Kind, [string]$Name, [string]$File) {
    $crew = $CrewNames[$Kind]
    if ($Name -like 'crew*') {
        Add-Problem 'error' $File "The name '$Name' starts with 'crew', which Crew reserves. Rename the $Kind."
    } elseif ($crew -contains $Name) {
        Add-Problem 'error' $File "The name '$Name' is the name of a Crew $Kind. Rename the $Kind."
    }
}

function Test-Keys($Object, [string[]]$Allowed, [string]$Where) {
    foreach ($key in $Object.Keys) {
        if ($OldKeys.Contains($key)) {
            Add-Problem 'error' $script:ProfileShown "$Where has the old key '$key'. $($OldKeys[$key])"
        } elseif ($Allowed -cnotcontains $key) {
            Add-Problem 'error' $script:ProfileShown "$Where has the key '$key', which Crew does not define. Remove it. Allowed: $($Allowed -join ', ')."
        }
    }
}

# The folder of the project's own add-ons: the overlay's addons/ in overlay mode, else .agents/addons/ of the repository.
function Get-ProjectAddonRoot {
    if ($script:OverlayDir) { return (Join-Path $script:OverlayDir 'addons') }
    return (Join-Path $script:Repo '.agents/addons')
}

function Get-ProjectAddonFolders {
    return @(Get-Folders '.' (Get-ProjectAddonRoot))
}

# The folder of the project's own policies: beside the profile, as the add-on folder is.
function Get-ProjectPolicyRoot {
    if ($script:OverlayDir) { return (Join-Path $script:OverlayDir 'policies') }
    return (Join-Path $script:Repo '.agents/policies')
}

# The one piece of advice for a checkout that overlay mode has not set up (or set up fully).
function Get-OverlayAdvice { return "Run crew overlay in this checkout ($script:Repo)." }

# The installed OpenSpec CLI version as the one way to read it: @{ Code; Text }. -OpenSpecVersion stands in for the CLI in tests.
function Get-OpenSpecVersionResult {
    if ($OpenSpecVersion) { return [pscustomobject]@{ Code = 0; Text = $OpenSpecVersion } }
    return (Invoke-OpenSpecCli @('--version'))
}

# The text of a profile with the value of commits.defaultBranch replaced. `crew overlay` fills the base branch into a new
# profile, and the comparison with the template leaves it out.
function Set-DefaultBranch([string]$Text, [string]$Branch) {
    $value = ConvertTo-Json -InputObject $Branch -Compress
    return [regex]::Replace($Text, '("defaultBranch"\s*:\s*)"(?:[^"\\]|\\.)*"', { param($match) $match.Groups[1].Value + $value })
}

# The text of a profile for the comparison with the template: line endings, trailing spaces and the base branch are left out.
function Get-ComparedText([string]$Path) {
    $lines = (Set-DefaultBranch ([System.IO.File]::ReadAllText($Path)) '') -split "`r?`n"
    return (@($lines | ForEach-Object { $_.TrimEnd() }) -join "`n").TrimEnd("`n")
}

# Warns when the profile is still the kit's template: nobody filled it.
function Test-TemplateProfile([string]$Path, [string]$Shown) {
    $template = Join-Path (Split-Path -Parent $PSScriptRoot) 'templates/profile.md'
    if (-not (Test-Path -LiteralPath $template -PathType Leaf)) { return }
    if ((Get-ComparedText $Path) -ceq (Get-ComparedText $template)) {
        Add-Problem 'warning' $Shown 'The profile is still the template. Fill every section with the facts of this project.'
    }
}

# The Claude Code settings file that decides the `agent` of a checkout, or $null when no file has the key. The files are
# read in the order of their precedence, and the first one that has the key decides. A file that is not a JSON object is
# skipped. Own is true for the user's own file.
function Get-AgentSetting([string]$Checkout) {
    $files = @(
        @{ Path = (Join-Path $Checkout '.claude/settings.local.json'); Shown = '.claude/settings.local.json'; Own = $false }
        @{ Path = (Join-Path $Checkout '.claude/settings.json'); Shown = '.claude/settings.json'; Own = $false }
        @{ Path = (Join-Path $HOME '.claude/settings.json'); Shown = '~/.claude/settings.json'; Own = $true }
    )
    foreach ($file in $files) {
        if (-not (Test-Path -LiteralPath $file.Path -PathType Leaf)) { continue }
        try { $settings = ConvertFrom-Json -InputObject (Get-Content -LiteralPath $file.Path -Raw) -AsHashtable -NoEnumerate } catch { continue }
        if ($settings -isnot [System.Collections.IDictionary] -or @($settings.Keys) -cnotcontains 'agent') { continue }
        return [pscustomobject]@{ Shown = $file.Shown; Own = $file.Own; Agent = "$($settings['agent'])" }
    }
    return $null
}

# Warns when a Claude Code settings file sets `agent`: the main session may then not be the PM.
function Test-AgentSetting {
    $setting = Get-AgentSetting $script:Repo
    if ($setting -and $setting.Agent.Trim()) {
        Add-Problem 'warning' $setting.Shown "The setting 'agent' names '$($setting.Agent)', so the main session runs as that agent and may then not be the PM. To turn it off for this checkout, set `"agent`": `"`" in .claude/settings.local.json."
    }
}

# Reads the profile. Returns the registered role names, the settings and the headings, or $null when the settings could not be read.
function Read-Profile {
    $file = $script:ProfileShown
    $path = if ($script:OverlayDir) { Join-Path $script:OverlayDir 'profile.md' } else { Join-Path $script:Repo '.agents/profile.md' }
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        $fix = if ($script:OverlayDir) { "$(Get-OverlayAdvice) Or copy templates/profile.md from the Crew kit to this file and fill it." } else { 'Copy templates/profile.md from the Crew kit to this file and fill it.' }
        Add-Problem 'error' $file "There is no profile. $fix"
        return $null
    }
    $lines = (Get-Content -LiteralPath $path -Raw) -split "`r?`n"
    Test-TemplateProfile $path $file

    # Headings, outside code fences.
    $found = [System.Collections.Generic.List[string]]::new()
    $fence = $false
    $settingsStart = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*```') { $fence = -not $fence; continue }
        if (-not $fence -and $lines[$i] -match '^##\s+(.+?)\s*$') {
            $found.Add($Matches[1])
            if ($Matches[1] -ceq 'Settings and extensions' -and $settingsStart -lt 0) { $settingsStart = $i }
        }
    }
    $missing = @($Headings | Where-Object { $found -cnotcontains $_ })
    foreach ($heading in $missing) {
        Add-Problem 'error' $file "The required section '## $heading' is missing. Add it, as in templates/profile.md."
    }
    if ($settingsStart -lt 0) { return $null }

    # The first fenced json block after the settings heading.
    $block = $null
    $inside = $false
    $text = [System.Collections.Generic.List[string]]::new()
    for ($i = $settingsStart + 1; $i -lt $lines.Count; $i++) {
        if (-not $inside -and $lines[$i] -match '^\s*```json\s*$') { $inside = $true; continue }
        if ($inside -and $lines[$i] -match '^\s*```\s*$') { $block = $text -join "`n"; break }
        if ($inside) { $text.Add($lines[$i]) }
    }
    if ($null -eq $block) {
        Add-Problem 'error' $file "The section '## Settings and extensions' has no fenced json block. Add one, as in templates/profile.md."
        return $null
    }
    try {
        $settings = ConvertFrom-Json -InputObject $block -AsHashtable -NoEnumerate
    } catch {
        Add-Problem 'error' $file "The json block does not parse: $($_.Exception.Message) Fix the json."
        return $null
    }
    if ($settings -isnot [System.Collections.IDictionary]) {
        Add-Problem 'error' $file 'The json block must be one object. Fix the json.'
        return $null
    }

    Test-Keys $settings $SettingsKeys 'The settings'
    foreach ($key in $EntryKeys.Keys) {
        if (-not $settings.Contains($key)) { continue }
        # review and commits hold one object: a list must not be unrolled into entries that pass the shape check.
        $entries = @($settings[$key])
        if ($key -in 'commits', 'review') { $entries = [object[]]::new(1); $entries[0] = $settings[$key] }
        foreach ($entry in $entries) {
            if ($entry -is [System.Collections.IDictionary]) { Test-Keys $entry $EntryKeys[$key] "An entry of '$key'" }
            else { Add-Problem 'error' $file "An entry of '$key' must be an object. Fix the json." }
        }
    }
    $names = [System.Collections.Generic.List[string]]::new()
    if ($settings.Contains('roles')) {
        foreach ($entry in @($settings['roles'])) {
            if ($entry -is [System.Collections.IDictionary] -and $entry.Contains('name')) { $names.Add([string]$entry['name']) }
        }
    }
    return [pscustomobject]@{ Names = $names.ToArray(); Settings = $settings; Headings = $found }
}

# The lines between the two '---' of a file's front matter, or $null when the file has none.
function Get-FrontMatterLines([string]$Path) {
    $lines = (Get-Content -LiteralPath $Path -Raw) -split "`r?`n"
    $end = if ($lines[0] -ceq '---') { [array]::IndexOf($lines, '---', 1) } else { -1 }
    if ($end -lt 0) { return $null }
    return , @($lines | Select-Object -Skip 1 -First ($end - 1))
}

# Reads the flat front matter of an addon.md. Returns the keys, or $null after it reports a problem.
function Read-AddonMeta([string]$Path, [string]$Shown, [string]$Folder) {
    $front = Get-FrontMatterLines $Path
    if ($null -eq $front) {
        Add-Problem 'error' $Shown "The add-on has no front matter. Start the file with '---', the keys name, description and readers, and '---'."
        return $null
    }
    $meta = @{}
    $ok = $true
    foreach ($line in $front) {
        if ($line.Trim() -eq '') { continue }
        if ($line -cnotmatch '^([a-z][a-z-]*):\s*(.+)$') {
            Add-Problem 'error' $Shown "The front matter line '$line' is not a 'key: value' line. Fix it."; $ok = $false; continue
        }
        if (($AddonRequired + $AddonOptional) -cnotcontains $Matches[1]) {
            Add-Problem 'error' $Shown "The front matter has the key '$($Matches[1])', which Crew does not define. Remove it. Allowed: $(($AddonRequired + $AddonOptional) -join ', ')."; $ok = $false; continue
        }
        $meta[$Matches[1]] = $Matches[2].Trim()
    }
    foreach ($key in $AddonRequired) {
        if (-not $meta.ContainsKey($key)) { Add-Problem 'error' $Shown "The front matter lacks the required key '$key'. Add it."; $ok = $false }
    }
    if ($meta.ContainsKey('name') -and $meta['name'] -cne $Folder) {
        Add-Problem 'error' $Shown "The front matter name '$($meta['name'])' is not the folder name '$Folder'. Make them equal."; $ok = $false
    }
    if ($ok) { return $meta } else { return $null }
}

# The errors of one listed policy file: front matter with a name and a description, and the name of the file.
function Test-PolicyFile([string]$Path, [string]$Shown, [string]$Policy) {
    $front = Get-FrontMatterLines $Path
    if ($null -eq $front) {
        Add-Problem 'error' $Shown "The policy has no front matter. Start the file with '---', the keys name and description, and '---'."
        return
    }
    $meta = @{}
    foreach ($line in $front) {
        if ($line -cmatch '^([a-z][a-z-]*):\s*(.*\S)\s*$') { $meta[$Matches[1]] = $Matches[2] }
    }
    foreach ($key in 'name', 'description') {
        if (-not $meta.ContainsKey($key)) { Add-Problem 'error' $Shown "The front matter lacks the required key '$key'. Add it." }
    }
    if ($meta.ContainsKey('name') -and $meta['name'] -cne $Policy) {
        Add-Problem 'error' $Shown "The front matter name '$($meta['name'])' is not the file's name '$Policy'. Make them equal."
    }
}

# The names of Crew's policies that the profile replaces.
function Get-ReplacedPolicies($Profile) {
    $list = $Profile.Settings['policies']
    if (-not (Test-StringList $list)) { return @() }
    return @($list | Where-Object { $CrewNames['policy'] -ccontains $_ } | Select-Object -Unique)
}

# The `policies` setting, the project's policy files, and the settings that a replaced policy leaves with no effect.
function Test-Policies($Profile) {
    $file = $script:ProfileShown
    $settings = $Profile.Settings
    $crew = @($CrewNames['policy'])
    $projectDir = Get-ProjectPolicyRoot
    # Names are compared case-sensitively, so that the result is the same on every file system.
    $found = @(if (Test-Path -LiteralPath $projectDir -PathType Container) { Get-ChildItem -LiteralPath $projectDir -Filter '*.md' -File | Sort-Object Name })
    $foundNames = @($found | ForEach-Object BaseName)

    $listed = @()
    if ($settings.Contains('policies')) {
        if (-not (Test-StringList $settings['policies'])) {
            Add-Problem 'error' $file "The setting 'policies' must be a list of policy names. Fix the json."
            return
        }
        $listed = @($settings['policies'] | Select-Object -Unique)
    }
    foreach ($name in $listed) {
        if ($crew -cnotcontains $name) {
            Add-Problem 'error' $file "The policy '$name' in 'policies' is not one of Crew's policies. Use one of: $($crew -join ', '), or remove the name."
            continue
        }
        $path = Join-Path $projectDir "$name.md"
        $shown = Get-Relative $path
        if ($foundNames -cnotcontains $name) {
            Add-Problem 'error' $file "The policy '$name' is in 'policies', but the file '$shown' is missing. Add it, for example as a copy of the kit's policies/$name.md, or remove the name."
            continue
        }
        Test-PolicyFile $path $shown $name

        $text = [string](Get-Content -LiteralPath $path -Raw)
        foreach ($setting in @($PolicySettings[$name])) {
            if (-not $setting) { continue }
            $group, $key = $setting.Split('.')
            $object = $settings[$group]
            if ($object -isnot [System.Collections.IDictionary] -or -not $object.Contains($key) -or $text.Contains($setting)) { continue }
            Add-Problem 'warning' $file "$setting has no effect: the project replaces the '$name' policy, and '$shown' does not name the setting. Name $setting in that file, or remove the entry."
        }
    }
    foreach ($item in $found) {
        $name = $item.BaseName
        if ($listed -ccontains $name) { continue }
        $fix = if ($crew -ccontains $name) { "The profile does not list '$name' in 'policies'. Add the name to turn the file on, or remove the file." }
        else { "'$name' is not one of Crew's policies. Rename the file to one of: $($crew -join ', '), and list that name in 'policies', or remove the file." }
        Add-Problem 'warning' (Get-Relative $item.FullName) "The file is not in use. $fix"
    }
}

# True when the value is a list of strings.
function Test-StringList($Value) {
    return $Value -is [System.Collections.IList] -and @($Value | Where-Object { $_ -isnot [string] }).Count -eq 0
}

# Warns when commits.defaultBranch names no local branch and no branch of origin. Reads Git only.
function Test-BaseBranch($Profile) {
    if (-not (Test-Path -LiteralPath (Join-Path $script:Repo '.git'))) { return }
    $commits = $Profile.Settings['commits']
    if ($commits -isnot [System.Collections.IDictionary] -or -not $commits.Contains('defaultBranch')) { return }
    $branch = $commits['defaultBranch']
    if ($branch -isnot [string] -or $branch -eq '') { return }
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) { return }
    foreach ($ref in "refs/heads/$branch", "refs/remotes/origin/$branch") {
        if (@(Invoke-Git $script:Repo @('rev-parse', '--verify', '--quiet', $ref) -AllowFail).Count -gt 0) { return }
    }
    Add-Problem 'warning' $script:ProfileShown "commits.defaultBranch is '$branch', but this repository has no local branch and no origin branch of that name. Fix the name, or create or fetch the branch."
}

# An error when the value of an entry of commits or review is not one of the allowed values.
function Test-AllowedValue($Object, [string]$Name, [string]$Key, [string[]]$Allowed) {
    if (-not $Object.Contains($Key)) { return }
    $value = $Object[$Key]
    if ($value -is [string] -and $Allowed -ccontains $value) { return }
    $shown = if ($value -is [string]) { "'$value'" } else { 'not a text' }
    Add-Problem 'error' $script:ProfileShown "$Name.$Key is $shown. Use one of: $($Allowed -join ', ')."
}

# True when no replaced policy owns the setting. Only then does Crew check the value of the setting.
function Test-DefaultInForce($Profile, [string]$Setting) {
    $replaced = Get-ReplacedPolicies $Profile
    return -not @($replaced | Where-Object { $PolicySettings[$_] -ccontains $Setting })
}

# The commit flow: the values of commits, and the pull request entries, which need the pull-request flow.
function Test-Flow($Profile) {
    $commits = $Profile.Settings['commits']
    if ($commits -isnot [System.Collections.IDictionary]) { return }
    $flowChecked = Test-DefaultInForce $Profile 'commits.flow'
    $approvalChecked = Test-DefaultInForce $Profile 'commits.pullRequestApproval'
    if ($flowChecked) { Test-AllowedValue $commits 'commits' 'flow' $FlowValues }
    if ($approvalChecked) { Test-AllowedValue $commits 'commits' 'pullRequestApproval' $ApprovalValues }
    if ((Test-DefaultInForce $Profile 'commits.pullRequestSkill') -and $commits.Contains('pullRequestSkill')) {
        $skill = $commits['pullRequestSkill']
        $registered = @(foreach ($entry in @($Profile.Settings['skills'])) {
                if ($entry -is [System.Collections.IDictionary] -and $entry.Contains('name')) { [string]$entry['name'] }
            })
        if ($skill -isnot [string] -or $registered -cnotcontains $skill) {
            $shown = if ($skill -is [string]) { "'$skill'" } else { 'not a text' }
            Add-Problem 'error' $script:ProfileShown "commits.pullRequestSkill is $shown, which is not the name of a skill in the profile's skills list. Register the skill in 'skills', or remove the entry."
        }
    }
    # These checks join two settings: each needs the default of both policies.
    if (-not $flowChecked -or $commits['flow'] -ceq 'pull-request') { return }
    foreach ($key in 'pullRequestSkill', 'pullRequestApproval') {
        if ((Test-DefaultInForce $Profile "commits.$key") -and $commits.Contains($key)) {
            Add-Problem 'error' $script:ProfileShown "commits.$key needs the pull-request flow. Set commits.flow to 'pull-request', or remove the entry."
        }
    }
}

# The add-on and review settings of the profile (design decision 5). $Profile is the result of Read-Profile.
function Test-Addons([string]$Kit, $Profile) {
    $file = $script:ProfileShown
    $settings = $Profile.Settings
    $kitDir = Join-Path $Kit 'addons'
    $kitNames = @($CrewNames['addon'])
    $projectDir = Get-ProjectAddonRoot
    $projectNames = @(Get-ProjectAddonFolders | ForEach-Object Name)
    $projectShown = if ($script:OverlayDir) { "$(Get-Relative $projectDir)$([System.IO.Path]::DirectorySeparatorChar)" } else { '.agents/addons/' }

    # Find the file of an add-on: Crew's first, as the name rule keeps the two apart.
    $locate = {
        param($name)
        if ($kitNames -ccontains $name) { return @{ Path = (Join-Path $kitDir "$name/addon.md"); Shown = "kit addons/$name/addon.md" } }
        if ($projectNames -ccontains $name) {
            $path = Join-Path $projectDir "$name/addon.md"
            return @{ Path = $path; Shown = (Get-Relative $path) }
        }
        return $null
    }

    $on = [System.Collections.Generic.List[string]]::new()
    if ($settings.Contains('addons')) {
        if (-not (Test-StringList $settings['addons'])) {
            Add-Problem 'error' $file "The setting 'addons' must be a list of add-on names. Fix the json."
        } else {
            foreach ($name in @($settings['addons'])) {
                if ($null -eq (& $locate $name)) {
                    Add-Problem 'error' $file "The add-on '$name' is in 'addons', but neither the kit's addons/ folder nor $projectShown holds it. Add the folder $name/addon.md, or remove the name."
                } else { $on.Add($name) }
            }
        }
    }

    # Check each add-on of the kit and of the project. Keep the role that each add-on turns on.
    $roleOf = @{}
    foreach ($name in @($kitNames) + @($projectNames | Where-Object { $kitNames -cnotcontains $_ })) {
        $where = & $locate $name
        if ($null -eq $where) { continue }
        if (-not (Test-Path -LiteralPath $where.Path -PathType Leaf)) {
            Add-Problem 'error' $where.Shown "The add-on folder '$name' has no addon.md. Add it."; continue
        }
        $meta = Read-AddonMeta $where.Path $where.Shown $name
        if ($null -eq $meta) { continue }
        if ($meta.ContainsKey('role')) { $roleOf[$name] = $meta['role'] }
        if ($on -ccontains $name -and $meta.ContainsKey('section') -and $Profile.Headings -cnotcontains $meta['section']) {
            Add-Problem 'error' $file "The add-on '$name' needs the profile section '## $($meta['section'])'. Add the section, or remove '$name' from 'addons'."
        }
    }

    $allowed = @($BaseReviewers) + @($on | Where-Object { $roleOf.ContainsKey($_) } | ForEach-Object { $roleOf[$_] }) + @($Profile.Names)

    # The models setting (design decision 3): one object. The developer may be named here, unlike in `review`.
    # It is read as one value, so a list is not unrolled into entries that pass.
    if ($settings.Contains('models')) {
        $models = $settings['models']
        if ($models -isnot [System.Collections.IDictionary]) {
            Add-Problem 'error' $file "The setting 'models' must be one object. Fix the json."
        } else {
            $modelRoles = @('developer') + $allowed
            $modelList = $ModelNames -join ', '
            $effortList = $EffortNames -join ', '
            foreach ($key in $models.Keys) {
                $value = $models[$key]
                if ($key -ceq 'overrides') {
                    if ($value -isnot [string] -or $OverrideValues -cnotcontains $value) {
                        Add-Problem 'error' $file "The 'models.overrides' entry must be one of: $($OverrideValues -join ', '). Fix the value."
                    }
                    continue
                }
                if ($modelRoles -cnotcontains $key) {
                    $owner = @($roleOf.Keys | Where-Object { $roleOf[$_] -ceq $key })
                    $fix = if ($owner.Count -gt 0) { "The role is not on. Add '$($owner[0])' to 'addons', or remove the key." } else { "Use developer, qa, code-analyzer, the role of an add-on that is on, a role that the profile registers, or overrides." }
                    Add-Problem 'error' $file "The key '$key' in 'models' is not a role that is on. $fix"
                    continue
                }
                if ($value -is [string]) { $value = [ordered]@{ model = $value } }
                if ($value -isnot [System.Collections.IDictionary]) {
                    Add-Problem 'error' $file "The value of '$key' in 'models' must be a model name or an object with 'model' and an optional 'effort'. Fix the json."
                    continue
                }
                Test-Keys $value @('model', 'effort') "The value of '$key' in 'models'"
                if (-not $value.Contains('model')) {
                    Add-Problem 'error' $file "The value of '$key' in 'models' has no 'model'. Add one of: $modelList."
                } elseif ($value['model'] -isnot [string] -or $ModelNames -cnotcontains $value['model']) {
                    $what = if ($value['model'] -is [string]) { "The model '$($value['model'])' of '$key' in 'models' is not known. Use one of: $modelList." } else { "The model of '$key' in 'models' must be a text, one of: $modelList." }
                    Add-Problem 'error' $file $what
                }
                if ($value.Contains('effort') -and ($value['effort'] -isnot [string] -or $EffortNames -cnotcontains $value['effort'])) {
                    $what = if ($value['effort'] -is [string]) { "The effort '$($value['effort'])' of '$key' in 'models' is not known. Use one of: $effortList." } else { "The effort of '$key' in 'models' must be a text, one of: $effortList." }
                    Add-Problem 'error' $file $what
                }
            }
        }
    }

    if (-not $settings.Contains('review')) { return }
    $review = $settings['review']
    if ($review -isnot [System.Collections.IDictionary]) { return }
    foreach ($key in 'groups', 'final') {
        if (-not $review.Contains($key)) { continue }
        if (-not (Test-StringList $review[$key])) {
            Add-Problem 'error' $file "The 'review.$key' entry must be a list of role names. Fix the json."; continue
        }
        if (-not (Test-DefaultInForce $Profile "review.$key")) { continue }
        foreach ($role in @($review[$key])) {
            if ($allowed -ccontains $role) { continue }
            $owner = @($roleOf.Keys | Where-Object { $roleOf[$_] -ceq $role })
            $fix = if ($owner.Count -gt 0) { "Add '$($owner[0])' to 'addons', or remove the role." } else { "Use qa, code-analyzer, the role of an add-on that is on, or a role that the profile registers." }
            Add-Problem 'error' $file "The role '$role' in 'review.$key' is not a reviewer that is on. $fix"
        }
    }
    # Only Crew's default team policy asks for qa.
    if ((Test-DefaultInForce $Profile 'review.final') -and $review.Contains('final') -and $review['final'] -is [System.Collections.IList] -and @($review['final']) -cnotcontains 'qa') {
        Add-Problem 'error' $file "The 'review.final' entry must name 'qa': every change gets one independent QA review. Add 'qa'."
    }
    if ((Test-DefaultInForce $Profile 'review.fixRounds') -and $review.Contains('fixRounds')) {
        $rounds = $review['fixRounds']
        if (($rounds -isnot [int] -and $rounds -isnot [long]) -or $rounds -lt 1 -or $rounds -gt 5) {
            Add-Problem 'error' $file "The 'review.fixRounds' entry must be a whole number from 1 to 5. Fix the number."
        }
    }
    if (Test-DefaultInForce $Profile 'review.suggestions') { Test-AllowedValue $review 'review' 'suggestions' $SuggestionValues }
}

function Get-Version([string]$Text) {
    if ($Text -match '\d+\.\d+\.\d+') { return $Matches[0] }
    return $null
}

function Compare-Version([string]$A, [string]$B) {
    return ([version]$A).CompareTo([version]$B)
}

function Test-OpenSpecName([string]$Name) {
    return ($Name -ieq 'openspec' -or $Name -like 'openspec-*')
}

# Crew's pin: the version in the kit's pin file. Throws when the file is missing or holds no version.
function Get-Pin([string]$Kit) {
    $pinFile = Join-Path $Kit 'openspec-version.txt'
    if (-not (Test-Path -LiteralPath $pinFile -PathType Leaf)) { throw "Crew's pin file '$pinFile' is missing." }
    $pin = Get-Version (Get-Content -LiteralPath $pinFile -Raw)
    if (-not $pin) { throw "Crew's pin file '$pinFile' does not hold a version like 1.13.1." }
    return $pin
}

# The one way for crew overlay to stop: Invoke-Overlay writes "error: <message>" and exits with 1.
function Stop-Crew([string]$Message) {
    throw [System.Management.Automation.ErrorRecord]::new([System.Exception]::new($Message), 'CrewStop', [System.Management.Automation.ErrorCategory]::InvalidOperation, $null)
}

# Runs `git -C <folder> <args>`; returns the output lines. Throws the Git message on a failure unless $AllowFail.
function Invoke-Git([string]$Folder, [string[]]$GitArgs, [switch]$AllowFail) {
    $out = & git -C $Folder @GitArgs 2>&1
    if ($LASTEXITCODE -ne 0 -and -not $AllowFail) { throw "git $($GitArgs -join ' ') failed: $(($out | ForEach-Object { "$_" }) -join ' ')" }
    if ($LASTEXITCODE -ne 0) { return @() }
    return @($out | ForEach-Object { "$_" })
}

# Runs the OpenSpec CLI with telemetry off. Returns the exit code and the output text. Never throws for a CLI failure.
# -CrewProfile runs it with a private XDG_CONFIG_HOME whose config.json holds a custom profile with exactly Crew's
# workflows ($WorkflowSkills), so the output does not depend on the machine's profile. The machine's own OpenSpec
# configuration is neither read nor written; the private folder is deleted afterwards.
# -DiscardStderr drops the error stream, so that text before the JSON cannot break the parse.
function Invoke-OpenSpecCli([string[]]$CliArgs, [switch]$CrewProfile, [switch]$DiscardStderr) {
    $oldTelemetry = $env:OPENSPEC_TELEMETRY
    $oldConfig = $env:XDG_CONFIG_HOME
    $private = $null
    try {
        $env:OPENSPEC_TELEMETRY = '0'
        if ($CrewProfile) {
            $private = Join-Path ([System.IO.Path]::GetTempPath()) ("crew-openspec-config-" + [guid]::NewGuid().ToString('N'))
            New-Item -ItemType Directory -Force -Path (Join-Path $private 'openspec') | Out-Null
            $ids = @($WorkflowSkills | ForEach-Object { $_ -replace '^openspec-', '' -replace '-change$', '' })
            $config = [ordered]@{ featureFlags = [ordered]@{}; profile = 'custom'; delivery = 'both'; workflows = $ids }
            [System.IO.File]::WriteAllText((Join-Path $private 'openspec/config.json'), (($config | ConvertTo-Json -Depth 5) + "`n"))
            $env:XDG_CONFIG_HOME = $private
        }
        $out = if ($DiscardStderr) { & openspec @CliArgs 2>$null } else { & openspec @CliArgs 2>&1 }
        $code = $LASTEXITCODE
    } catch {
        return [pscustomobject]@{ Code = 1; Text = $_.Exception.Message }
    } finally {
        if ($null -eq $oldTelemetry) { Remove-Item Env:OPENSPEC_TELEMETRY -ErrorAction SilentlyContinue } else { $env:OPENSPEC_TELEMETRY = $oldTelemetry }
        if ($null -eq $oldConfig) { Remove-Item Env:XDG_CONFIG_HOME -ErrorAction SilentlyContinue } else { $env:XDG_CONFIG_HOME = $oldConfig }
        if ($private) { Remove-Item -LiteralPath $private -Recurse -Force -ErrorAction SilentlyContinue }
    }
    return [pscustomobject]@{ Code = $code; Text = (($out | ForEach-Object { "$_" }) -join "`n").Trim() }
}

function Test-SamePath([string]$A, [string]$B) {
    $cmp = if ($IsWindows -or $IsMacOS) { [System.StringComparison]::OrdinalIgnoreCase } else { [System.StringComparison]::Ordinal }
    $fa = [System.IO.Path]::GetFullPath($A).TrimEnd('\', '/')
    $fb = [System.IO.Path]::GetFullPath($B).TrimEnd('\', '/')
    return [string]::Equals($fa, $fb, $cmp)
}

# Where OpenSpec's files are: the store root in overlay mode, else the repository.
function Get-SpecRoot {
    if ($script:StoreRoot) { return $script:StoreRoot }
    return $script:Repo
}

# The parsed output of `openspec update --dry-run --json`, or $null when it cannot be read. Runs the CLI once.
# `$script:DryRunMessage` holds the CLI's own message when the run failed. Telemetry is off for this one call.
function Get-DryRun {
    $script:DryRunMessage = ''
    $text = $null
    if ($OpenSpecDryRun) { $text = $OpenSpecDryRun }
    elseif (Get-Command openspec -ErrorAction SilentlyContinue) {
        # In overlay mode the store holds Crew's skills only, so the dry run uses the same profile as `crew overlay`.
        $run = Invoke-OpenSpecCli @('update', '--dry-run', '--json', (Get-SpecRoot)) -DiscardStderr -CrewProfile:([bool]$script:StoreRoot)
        $text = $run.Text
        if ($run.Code -ne 0) {
            $script:DryRunMessage = Get-CliMessage $text
            return $null
        }
    } else { return $null }
    $json = ConvertFrom-CliJson $text
    if ($null -eq $json -or -not $json.PSObject.Properties['changes']) { return $null }
    return $json
}

# True when a change of the dry run is a file in the repository: a relative path, or an absolute path below the repository.
function Test-InsideRepository($Change) {
    $path = if ($Change -is [string]) { $Change } elseif ($Change.PSObject.Properties['path']) { "$($Change.path)" } else { '' }
    if ($path -eq '') { return $true }
    if ($path -match '^~') { return $false }
    if ([System.IO.Path]::IsPathRooted($path) -or $path -match '^[A-Za-z]:') {
        $full = [System.IO.Path]::GetFullPath($path).TrimEnd('\', '/')
        $repo = [System.IO.Path]::GetFullPath((Get-SpecRoot)).TrimEnd('\', '/')
        return $full.StartsWith($repo + [System.IO.Path]::DirectorySeparatorChar, [System.StringComparison]::OrdinalIgnoreCase) -or $full.StartsWith($repo + '/', [System.StringComparison]::OrdinalIgnoreCase)
    }
    return $true
}

# The JSON object in the text of a CLI run (it starts at the first `{`), or $null.
function ConvertFrom-CliJson([string]$Text) {
    $start = $Text.IndexOf('{')
    if ($start -lt 0) { return $null }
    try { return ($Text.Substring($start) | ConvertFrom-Json -ErrorAction Stop) } catch { return $null }
}

# The CLI's own message from a failed run: status[0].message of its JSON, or else its first line of text.
function Get-CliMessage([string]$Text) {
    $json = ConvertFrom-CliJson $Text
    if ($json -and $json.PSObject.Properties['status']) {
        $first = @($json.status) | Where-Object { $_ -and $_.message } | Select-Object -First 1
        if ($first) { return "$($first.message)".Trim() }
    }
    return (($Text -split "`n" | Where-Object { $_.Trim() } | Select-Object -First 1) | ForEach-Object { "$_".Trim() })
}

function Test-Versions([string]$Pin) {
    # The fix for files that lag behind: in overlay mode `crew overlay` refreshes the store and the copies; `openspec update` does not.
    $refreshSentence = if ($script:StoreRoot) { Get-OverlayAdvice } else { 'Run openspec update in the repository.' }
    $cli = $null
    $cliMissing = $false
    if ($OpenSpecVersion -or (Get-Command openspec -ErrorAction SilentlyContinue)) {
        $text = (Get-OpenSpecVersionResult).Text
        $cli = Get-Version $text
        if (-not $cli) { Add-Problem 'warning' 'openspec' "The OpenSpec CLI version '$text' is not a version like 1.13.1, so it is not compared." }
    } else {
        $cliMissing = $true
        Add-Problem 'warning' 'openspec' 'The openspec command is not installed, so its version is unknown. Install OpenSpec.'
    }

    $skills = [System.Collections.Generic.List[object]]::new()
    $unversioned = [System.Collections.Generic.List[string]]::new()
    $present = @{ claude = [System.Collections.Generic.List[string]]::new(); codex = [System.Collections.Generic.List[string]]::new() }
    $folders = @{ claude = '.claude/skills'; codex = '.agents/skills' }
    foreach ($client in 'claude', 'codex') {
        foreach ($folder in Get-Folders $folders[$client] (Get-SpecRoot)) {
            if (-not (Test-OpenSpecName $folder.Name)) { continue }
            $skillFile = Join-Path $folder.FullName 'SKILL.md'
            if (-not (Test-Path -LiteralPath $skillFile -PathType Leaf)) { continue }
            $present[$client].Add($folder.Name)
            $head = (Get-Content -LiteralPath $skillFile -TotalCount 30) -join "`n"
            $relative = Get-Relative $skillFile
            $version = if ($head -match '(?m)^\s*generatedBy:\s*"?([^"\s]+)"?') { Get-Version $Matches[1] } else { $null }
            if ($version) { $skills.Add([pscustomobject]@{ Client = $client; File = $relative; Version = $version }) }
            else { $unversioned.Add($relative) }
        }
    }
    if ($skills.Count -eq 0 -and $unversioned.Count -eq 0) {
        if ($script:StoreRoot) { Add-Problem 'warning' (Get-Relative (Join-Path $script:StoreRoot '.claude/skills')) "The overlay store has no OpenSpec skills. $(Get-OverlayAdvice)" }
        else { Add-Problem 'warning' '.claude/skills' 'The repository has no OpenSpec skills. Run `openspec init` in it if it should use OpenSpec.' }
        return
    }

    # Skills without a version line (OpenSpec 2): one dry run for the whole repository.
    if ($unversioned.Count -gt 0) {
        $dry = Get-DryRun
        if ($null -eq $dry) {
            # With no CLI, the warning above already says what to do.
            if (-not $cliMissing) {
                $why = if ($script:DryRunMessage) { " The CLI said: $($script:DryRunMessage)" } else { '' }
                Add-Problem 'warning' $unversioned[0] "The skill's OpenSpec version is unknown: it has no 'generatedBy' value, and 'openspec update --dry-run --json' did not give a result.$why"
            }
        } else {
            $failures = @($dry.failures | Where-Object { $_ })
            if ($failures.Count -gt 0) {
                $said = @($failures | ForEach-Object { if ($_.error) { "$($_.tool): $($_.error)" } else { "$_" } }) -join '; '
                Add-Problem 'warning' $unversioned[0] "'openspec update --dry-run --json' lists $($failures.Count) failure(s). The CLI said: $said"
            }
            # Only a change inside the repository counts. A path that starts with ~ or is absolute outside it is the machine's own.
            $changes = @($dry.changes | Where-Object { Test-InsideRepository $_ })
            $lacking = @($WorkflowSkills | Where-Object {
                $name = $_
                @($changes | Where-Object { $_.action -eq 'delete' -and "$($_.path)" -match "(^|[\\/])$([regex]::Escape($name))([\\/]|$)" }).Count -gt 0
            })
            if ($lacking.Count -gt 0) {
                Add-Problem 'warning' $unversioned[0] "This machine's OpenSpec profile lacks the workflow for $(($lacking | ForEach-Object { "'$_'" }) -join ', '), so openspec update would delete it, and Crew's workflow uses it. Fix the profile with 'openspec config profile' before you run openspec update."
            } elseif ($changes.Count -gt 0) {
                $named = @($changes | Select-Object -First 3 | ForEach-Object { if ($_.path) { $_.path } else { "$_" } }) -join ', '
                Add-Problem 'warning' $unversioned[0] "The repository's OpenSpec files are behind the CLI: openspec update would change $($changes.Count) file(s), for example $named. $refreshSentence"
            }
        }
    }

    foreach ($client in 'claude', 'codex') {
        if ($present[$client].Count -eq 0) { continue }
        foreach ($name in $WorkflowSkills) {
            if ($present[$client] -contains $name) { continue }
            if ($script:StoreRoot) {
                Add-Problem 'warning' (Get-Relative (Join-Path $script:StoreRoot $folders[$client])) "The overlay store lacks the OpenSpec skill '$name', and Crew's workflow uses it. $refreshSentence"
            } else {
                Add-Problem 'warning' $folders[$client] "The OpenSpec skill '$name' is missing, and Crew's workflow uses it. Add its workflow with 'openspec config profile', then run openspec update in the repository."
            }
        }
    }
    $config = Join-Path (Get-SpecRoot) 'openspec/config.yaml'
    $text = if (Test-Path -LiteralPath $config -PathType Leaf) { Get-Content -LiteralPath $config -Raw } else { '' }
    if ($text -notmatch '(?m)^skillsScope:\s*"?project"?\s*(#.*)?$') {
        Add-Problem 'warning' (Get-Relative $config) "The file does not say 'skillsScope: project', so OpenSpec may offer to move the skills out of the project. Add the line skillsScope: project."
    }

    $advice = [System.Collections.Generic.List[string]]::new()
    if ($cli -and (Compare-Version $cli $Pin) -ne 0) { $advice.Add("Update the OpenSpec CLI to $Pin.") }
    $first = $null
    foreach ($skill in $skills) {
        $order = Compare-Version $skill.Version $Pin
        if ($order -eq 0) { continue }
        if (-not $first) { $first = $skill.File }
        if ($order -lt 0) { $advice.Add("Update the repository's skills after Crew is on $Pin.") }
        else { $advice.Add("The repository is newer than Crew's pin: update Crew first, then move the pin.") }
    }
    if ($advice.Count -eq 0) { return }

    $parts = @("CLI: $(if ($cli) { $cli } else { 'unknown' })", "Crew pin: $Pin")
    foreach ($client in 'claude', 'codex') {
        $versions = @($skills | Where-Object Client -eq $client | ForEach-Object Version | Sort-Object -Unique)
        if ($versions.Count -gt 0) { $parts += "$client skills: $($versions -join ', ')" }
    }
    $file = if ($first) { $first } else { 'openspec-version.txt' }
    Add-Problem 'warning' $file "OpenSpec versions differ. $($parts -join '; '). $((@($advice | Select-Object -Unique)) -join ' ')"
}

# --- Ledger helpers ------------------------------------------------------------------------------------------
function Get-KitTemplateLines {
    $kit = Split-Path -Parent $PSScriptRoot
    $file = Join-Path $kit 'templates/ledger.md'
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) { throw "Crew's ledger template '$file' is missing." }
    return @(([System.IO.File]::ReadAllText($file) -replace "`r`n", "`n") -split "`n")
}

# The first line of a file, or $null when the file is missing or empty.
function Get-FirstLine([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { return $null }
    $text = [System.IO.File]::ReadAllText($Path)
    return ($text -split "`r?`n")[0]
}

# Is the ledger of a change current? Takes the change's reports folder and the first line of the kit's ledger template.
# Returns the ledger's first line (or $null) and whether it equals the template's line (case-sensitive).
function Get-LedgerState([string]$Reports, [string]$Version) {
    $first = Get-FirstLine (Join-Path $Reports 'ledger.md')
    return [pscustomobject]@{ First = $first; Current = ($null -ne $first -and $first -ceq $Version) }
}

function Update-Fence([string]$Line, [ref]$Fence) {
    if ($Fence.Value) {
        if ($Line -match '^\s*(`{3,}|~{3,})\s*$' -and $Matches[1][0] -eq $Fence.Value[0] -and $Matches[1].Length -ge $Fence.Value.Length) { $Fence.Value = $null }
    } elseif ($Line -match '^\s*(`{3,}|~{3,})') {
        $Fence.Value = $Matches[1]
    }
}

# Splits lines at the "## " headings outside code fences. Returns the lines before the first heading and the sections.
function Split-Sections([string[]]$Lines) {
    $preamble = [System.Collections.Generic.List[string]]::new()
    $sections = [System.Collections.Generic.List[object]]::new()
    $current = $null
    $fence = $null
    foreach ($line in $Lines) {
        Update-Fence $line ([ref]$fence)
        if (-not $fence -and $line -match '^##\s+(.+?)\s*$') {
            $current = [pscustomobject]@{ Heading = $Matches[1]; Lines = [System.Collections.Generic.List[string]]::new() }
            $sections.Add($current)
        } elseif ($current) { $current.Lines.Add($line) }
        else { $preamble.Add($line) }
    }
    return [pscustomobject]@{ Preamble = $preamble; Sections = $sections }
}

function Remove-EdgeBlanks([string[]]$Lines) {
    $list = [System.Collections.Generic.List[string]]::new($Lines)
    while ($list.Count -gt 0 -and $list[0].Trim() -eq '') { $list.RemoveAt(0) }
    while ($list.Count -gt 0 -and $list[$list.Count - 1].Trim() -eq '') { $list.RemoveAt($list.Count - 1) }
    return $list.ToArray()
}

function Split-Cells([string]$Line) {
    $text = $Line.Trim()
    if ($text.StartsWith('|')) { $text = $text.Substring(1) }
    if ($text.EndsWith('|') -and -not $text.EndsWith('\|')) { $text = $text.Substring(0, $text.Length - 1) }
    return , @([regex]::Split($text, '(?<!\\)\|') | ForEach-Object { $_.Trim() })
}

# The first table of the lines: its header cells and its rows, as cell arrays. $null when there is none.
function Get-FirstTable([string[]]$Lines) {
    for ($i = 0; $i -lt $Lines.Count - 1; $i++) {
        if ($Lines[$i].Trim().StartsWith('|') -and $Lines[$i + 1] -match '^\s*\|?\s*:?-+:?\s*(\|\s*:?-+:?\s*)*\|?\s*$') {
            $rows = [System.Collections.Generic.List[object]]::new()
            for ($j = $i + 2; $j -lt $Lines.Count -and $Lines[$j].Trim().StartsWith('|'); $j++) { $rows.Add((Split-Cells $Lines[$j])) }
            return [pscustomobject]@{ Header = (Split-Cells $Lines[$i]); Rows = $rows }
        }
    }
    return $null
}

function Get-ColumnIndex([string[]]$Header, [string]$Name) {
    for ($i = 0; $i -lt $Header.Count; $i++) { if ($Header[$i] -ieq $Name) { return $i } }
    return -1
}

# Maps the rows of an older table to the new columns, by heading text. $Convert changes a mapped cell by its new column.
function ConvertTo-NewRows($Table, [string[]]$NewHeader, [hashtable]$Map, [scriptblock]$Convert, [string]$Where, $Notes) {
    $index = @{}
    foreach ($name in $NewHeader) {
        $index[$name] = -1
        foreach ($old in @($Map[$name])) {
            if (-not $old) { continue }
            $found = Get-ColumnIndex $Table.Header $old
            if ($found -ge 0) { $index[$name] = $found; break }
        }
    }
    foreach ($name in $Table.Header) {
        if (@($Map.Values | ForEach-Object { $_ }) -inotcontains $name) { $Notes.Add("$Where column '$name'") }
    }
    $rows = [System.Collections.Generic.List[object]]::new()
    $skipped = 0
    foreach ($cells in $Table.Rows) {
        if ($cells.Count -ne $Table.Header.Count) { $skipped++; continue }
        if ($cells[0] -match '^<.*>$') { continue }
        $row = [ordered]@{}
        foreach ($name in $NewHeader) {
            $value = if ($index[$name] -ge 0) { $cells[$index[$name]] } else { '' }
            $row[$name] = & $Convert $name $value ($index[$name] -ge 0)
        }
        $rows.Add([pscustomobject]$row)
    }
    if ($skipped -gt 0) { $Notes.Add("$skipped $Where row(s) whose cell count differs from the header") }
    return , $rows
}

function Format-Rows([string[]]$Header, $Rows) {
    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.Add('| ' + ($Header -join ' | ') + ' |')
    $lines.Add('| ' + ((1..$Header.Count | ForEach-Object { '---' }) -join ' | ') + ' |')
    foreach ($row in $Rows) { $lines.Add('| ' + (($Header | ForEach-Object { $row.$_ }) -join ' | ') + ' |') }
    return $lines
}

function Format-Embedded([string]$Title, [string]$Text) {
    $longest = 0
    foreach ($m in [regex]::Matches($Text, '`+')) { if ($m.Length -gt $longest) { $longest = $m.Length } }
    $fence = '`' * [Math]::Max(4, $longest + 1)
    return @("### $Title", '', "${fence}markdown") + @(($Text.TrimEnd("`n") -split "`n")) + @($fence)
}

function Test-Archived([string]$Folder) {
    $parts = @($Folder.Replace('\', '/').Split('/') | Where-Object { $_ -ne '' })
    for ($i = 0; $i -lt $parts.Count - 2; $i++) {
        if ($parts[$i] -ieq 'openspec' -and $parts[$i + 1] -ieq 'changes' -and $parts[$i + 2] -ieq 'archive') { return $true }
    }
    return $false
}

# The migrate subcommand. Returns the exit code.
function Invoke-Migrate([string]$Folder, [string]$Shown) {
    $say = { param($t) [Console]::Out.WriteLine($t) }
    $fail = { param($t) [Console]::Error.WriteLine("crew migrate: $t") }
    if (Test-Archived $Folder) {
        & $fail "'$Shown' is an archived change. Archived changes keep their ledgers. Nothing was changed."
        return 1
    }
    $template = Get-KitTemplateLines
    $version = $template[0]
    if ($version -notmatch '^Ledger format: (\d+)$') { throw "Crew's ledger template does not start with a version line like 'Ledger format: 1'." }
    $number = $Matches[1]

    $reports = Join-Path $Folder 'reports'
    $ledgerPath = Join-Path $reports 'ledger.md'
    $oldPath = Join-Path $reports $Format0.Ledger
    $handoffPath = Join-Path $reports $Format0.Handoff
    $state = Get-LedgerState $reports $version
    $first = $state.First
    if ($state.Current) {
        & $say "crew migrate: $Shown has a current ledger ($version). Nothing was changed."
        return 0
    }
    if (-not (Test-Path -LiteralPath $oldPath -PathType Leaf)) {
        if ($null -ne $first) {
            & $fail "$Shown/reports/ledger.md starts with '$first', not '$version', and this script knows no older format for it. Nothing was changed."
            return 1
        }
        $extra = if (Test-Path -LiteralPath $handoffPath -PathType Leaf) { " The file reports/$($Format0.Handoff) is not a ledger and was left as it is." } else { '' }
        & $say "crew migrate: $Shown has no older ledger, so there is nothing to migrate.$extra Create reports/ledger.md from the kit's templates/ledger.md."
        return 0
    }
    if ($null -ne $first) {
        & $fail "$Shown/reports holds both ledger.md (not current) and $($Format0.Ledger). Remove one by hand first. Nothing was changed."
        return 1
    }

    # Format 0 -> the current format.
    $oldText = [System.IO.File]::ReadAllText($oldPath) -replace "`r`n", "`n"
    $handoffText = if (Test-Path -LiteralPath $handoffPath -PathType Leaf) { [System.IO.File]::ReadAllText($handoffPath) -replace "`r`n", "`n" } else { $null }
    $old = Split-Sections @($oldText -split "`n")
    $notes = [System.Collections.Generic.List[string]]::new()
    $notRead = [System.Collections.Generic.List[string]]::new()
    $readSections = [System.Collections.Generic.List[string]]::new()
    foreach ($section in $old.Sections) {
        $known = $Format0Sections.Values | Where-Object { $_ -ieq $section.Heading }
        if ($known -and -not $readSections.Contains($known)) { $readSections.Add($known) }
        else { $notRead.Add("section '$($section.Heading)'") }
    }
    $find = { param($name) @($old.Sections | Where-Object { $_.Heading -ieq $name })[0] }

    $tpl = Split-Sections @($template | Select-Object -Skip 1)
    $title = (Split-Path -Leaf (Resolve-Path -LiteralPath $Folder).Path)
    $chunks = [System.Collections.Generic.List[object]]::new()
    $chunks.Add(@($version))
    $chunks.Add(@(Remove-EdgeBlanks @($tpl.Preamble | ForEach-Object { $_ -replace '^# Ledger: <change>$', "# Ledger: $title" })))
    $summary = [ordered]@{}
    foreach ($section in $tpl.Sections) {
        $body = @(Remove-EdgeBlanks $section.Lines)
        switch ($section.Heading) {
            { $_ -in 'Now', 'User decisions' } {
                $note = 'Migrated from format 0; to be filled by the PM'
                if ($_ -eq 'Now') { $body = @($note) }
                else { $table = Get-FirstTable $body; $body = @($note, '') + @(Format-Rows $table.Header @()) }
            }
            'Current orchestrator' {
                $src = & $find $Format0Sections.Orchestrator
                $kept = if ($src) { @($src.Lines | Where-Object { $_ -match "^\s*-\s+($($OrchestratorFields -join '|')):" } | ForEach-Object { $_.TrimEnd() }) } else { @() }
                if ($kept.Count -gt 0) { $body = $kept } elseif ($src) { $notRead.Add("section '$($Format0Sections.Orchestrator)': no known field") }
            }
            'Runs' {
                $src = & $find $Format0Sections.Runs
                $table = Get-FirstTable $body
                $oldTable = if ($src) { Get-FirstTable $src.Lines } else { $null }
                if ($oldTable) {
                    $odd = [System.Collections.Generic.List[string]]::new()
                    $convert = {
                        param($name, $value, $mapped)
                        if ($name -eq 'Outcome') {
                            $state = Get-Format0Outcome $value
                            if (-not $state) { if ($mapped -and $value -ne '') { $odd.Add($value) }; return 'not recorded' }
                            return $state
                        }
                        if (-not $mapped -or $value -eq '') { return 'not recorded' }
                        return $value
                    }
                    $rows = ConvertTo-NewRows $oldTable $table.Header $Format0RunColumns $convert 'Assignments' $notRead
                    $body = @(Format-Rows $table.Header $rows)
                    $running = @($rows | Where-Object Outcome -eq 'running').Count
                    $others = @($rows | Group-Object Outcome | Where-Object Name -ne 'running' | ForEach-Object { "$($_.Count) $($_.Name)" })
                    $summary['Runs'] = "$($rows.Count) run(s), $running running" + $(if ($others.Count -gt 0) { ", $($others -join ', ')" } else { '' })
                    if ($odd.Count -gt 0) {
                        $kinds = @($odd | Select-Object -Unique)
                        $examples = @($kinds | Select-Object -First 5 | ForEach-Object { if ($_.Length -gt 30) { $_.Substring(0, 30) + '...' } else { $_ } })
                        $notRead.Add("$($odd.Count) run state(s) taken as 'not recorded', $($kinds.Count) different, for example: $($examples -join ', ')")
                    }
                } else {
                    $body = @(Format-Rows $table.Header @())
                    if ($src) { $notRead.Add("section '$($Format0Sections.Runs)': no table") }
                }
            }
            'Findings' {
                $src = & $find $Format0Sections.Findings
                $table = Get-FirstTable $body
                $oldTable = if ($src) { Get-FirstTable $src.Lines } else { $null }
                $rows = @()
                $counts = @(0, 0, 0, 0, 0)   # open, deferred, verified, dismissed, duplicate
                if ($oldTable -and (Get-ColumnIndex $oldTable.Header 'ID') -ge 0) {
                    $unknown = [System.Collections.Generic.List[string]]::new()
                    $shortened = [System.Collections.Generic.List[string]]::new()
                    $convert = { param($name, $value, $mapped) if (-not $mapped -or $value -eq '') { 'not recorded' } else { $value } }
                    $list = ConvertTo-NewRows $oldTable $table.Header $Format0FindingColumns $convert 'Summary' $notRead
                    $position = 0
                    $rows = @($list | ForEach-Object {
                        $slot = $FindingSlots[$_.Status.ToLowerInvariant()]
                        if ($null -eq $slot -and $_.Status -match '^([A-Za-z-]+)') {
                            $slot = $FindingSlots[$Matches[1].ToLowerInvariant()]
                            if ($null -ne $slot) { $shortened.Add($_.Status); $_.Status = $Matches[1].ToLowerInvariant() }
                        }
                        if ($null -eq $slot) { $slot = 0; $unknown.Add($_.Status) }
                        $counts[$slot]++
                        [pscustomobject]@{ Group = [Math]::Min($slot, 2); Position = $position++; Row = $_ }
                    } | Sort-Object Group, Position | ForEach-Object Row)
                    if ($shortened.Count -gt 0) { $notRead.Add("finding status(es) shortened to their first word: $((@($shortened | Select-Object -Unique)) -join ', ')") }
                    if ($unknown.Count -gt 0) { $notRead.Add("finding status(es) counted as open: $((@($unknown | Select-Object -Unique)) -join ', ')") }
                } elseif ($oldTable) {
                    $notRead.Add("section '$($Format0Sections.Findings)': the table has no ID column")
                } elseif ($src) {
                    $notRead.Add("section '$($Format0Sections.Findings)': no table")
                }
                $line = "Open $($counts[0]) · deferred $($counts[1]) · verified $($counts[2]) · dismissed $($counts[3]) · duplicate $($counts[4])"
                $plain = "open $($counts[0]), deferred $($counts[1]), verified $($counts[2]), dismissed $($counts[3]), duplicate $($counts[4])"
                $body = @($line, '') + @(Format-Rows $table.Header $rows)
                $summary['Findings'] = "$($rows.Count) finding(s): $plain"
            }
        }
        if ($section.Heading -eq 'History') { $historyIndex = $chunks.Count }
        $chunks.Add(@("## $($section.Heading)", '') + $body)
    }
    foreach ($name in $Format0Sections.Values) {
        if (-not (& $find $name)) { $notRead.Add("section '$name' was not found") }
    }
    $notReadLine = if ($notRead.Count -eq 0) { 'Not read: nothing.' } else { "Not read (kept only under 'Before format $number'): $($notRead -join '; ')." }
    # The first History entry is the migration itself: the UTC time, then the summary lines and the Not read line.
    if ($null -ne $historyIndex) {
        $stamp = [DateTime]::UtcNow.ToString('yyyy-MM-dd HH:mm', [cultureinfo]::InvariantCulture)
        $entry = @("## History", '', "### $stamp · crew migrate", '')
        foreach ($key in $summary.Keys) { $entry += "- ${key}: $($summary[$key])." }
        $entry += "- $notReadLine"
        $chunks[$historyIndex] = $entry
    }
    $before = @("## Before format $number", '', 'The older ledger and handoff, word for word. The PM reads them to fill the Now block and the User decisions.', '')
    $before += Format-Embedded $Format0.Ledger $oldText
    if ($null -ne $handoffText) { $before += @('') + (Format-Embedded $Format0.Handoff $handoffText) }
    $chunks.Add($before)

    $out = (($chunks | ForEach-Object { $_ -join "`n" }) -join "`n`n") + "`n"
    [System.IO.File]::WriteAllText($ledgerPath, $out, [System.Text.UTF8Encoding]::new($false))
    Remove-Item -LiteralPath $oldPath -Force
    $removed = $Format0.Ledger
    if ($null -ne $handoffText) { Remove-Item -LiteralPath $handoffPath -Force; $removed += ", $($Format0.Handoff)" }

    & $say "crew migrate: $Shown`: migrated format 0 to format $number."
    & $say "Wrote reports/ledger.md. Removed reports/$($removed -replace ', ', ', reports/')."
    foreach ($key in $summary.Keys) { & $say "${key}: $($summary[$key])." }
    & $say $notReadLine
    & $say 'Next: the PM fills the Now block and the User decisions from the older text.'
    return 0
}

function Test-Ledgers {
    $version = (Get-KitTemplateLines)[0]
    foreach ($dir in Get-Folders 'openspec/changes' (Get-SpecRoot)) {
        if ($dir.Name -ieq 'archive') { continue }
        $reports = Join-Path $dir.FullName 'reports'
        if (-not (Test-Path -LiteralPath $reports -PathType Container)) { continue }
        if (@(Get-ChildItem -LiteralPath $reports -File -Recurse).Count -eq 0) { continue }
        $folder = Get-Relative $dir.FullName
        if (-not (Get-LedgerState $reports $version).Current) {
            Add-Problem 'warning' $folder "The change's ledger is missing or is not in the current format. Run: crew.ps1 migrate $folder"
            continue
        }
        # The Stage line of the Now block starts with a stage number and a dot, or with Gate A or Gate B.
        # Only the number or the gate is checked, not the stage name (design decision 8).
        $lines = [System.IO.File]::ReadAllText((Join-Path $reports 'ledger.md')) -split "`r?`n"
        $now = @((Split-Sections $lines).Sections | Where-Object { $_.Heading -ceq 'Now' })[0]
        if (-not $now) { continue }
        $line = @($now.Lines | Where-Object { $_ -match '^- Stage:' })[0]
        if ($line -and $line -notmatch '^- Stage: (([1-6]\. )|(Gate [AB]))') {
            Add-Problem 'warning' $folder "The Stage line of the ledger's Now block must start with a stage number and name of the PM loop ('1. Plan' to '6. Close'), or with 'Gate A' or 'Gate B'. It is: '$($line.Trim())'"
        }
    }
}

# The checks of overlay mode (design decision 8): Crew files that the repository tracks, and client files
# that this checkout lacks. Reads Git and files, and writes nothing.
# The files that crew overlay writes in a checkout (besides the skill copies), and the marker above its exclude lines.
$OverlayClientFiles = @('.claude/settings.local.json', 'AGENTS.override.md')
$OverlayClientSkills = @('.claude/skills', '.agents/skills')
$OverlayMarker = '# crew overlay'

# The exclude lines of overlay mode, in order: the client files, then one line for each OpenSpec skill folder of the store.
function Get-OverlayExcludeLines([string]$StoreRoot) {
    $lines = [System.Collections.Generic.List[string]]::new()
    foreach ($path in $OverlayClientFiles) { $lines.Add("/$path") }
    foreach ($client in $OverlayClientSkills) {
        foreach ($dir in Get-Folders $client $StoreRoot | Where-Object { Test-OpenSpecName $_.Name }) { $lines.Add("/$client/$($dir.Name)/") }
    }
    return $lines.ToArray()
}

# The repository's exclude file (shared by the worktrees), or $null.
function Get-ExcludePath([string]$Folder, [switch]$AllowFail) {
    return (Invoke-Git $Folder @('rev-parse', '--path-format=absolute', '--git-path', 'info/exclude') -AllowFail:$AllowFail | Select-Object -First 1)
}

function Test-Overlay {
    $fix = Get-OverlayAdvice
    $crewFiles = @('.agents/profile.md') + $OverlayClientFiles
    $trackedFiles = @(Invoke-Git $script:Repo (@('ls-files', '--') + $crewFiles) -AllowFail)
    foreach ($path in $crewFiles) {
        if ($trackedFiles -ccontains $path) {
            Add-Problem 'error' $path "The repository tracks this Crew file, but overlay mode keeps Crew files out of the repository. Remove it from the index with 'git rm --cached $path' and do not commit it."
        }
    }
    $specs = @(Invoke-Git $script:Repo @('ls-files', '--', 'openspec') -AllowFail)
    if ($specs.Count -gt 0) {
        Add-Problem 'error' 'openspec' "The repository tracks $($specs.Count) file(s) under openspec/, for example '$($specs[0])', but overlay mode keeps OpenSpec's files in the overlay's store. Remove them from the index with 'git rm -r --cached openspec' and do not commit them."
    }

    if (Test-Path -LiteralPath (Join-Path $script:Repo '.agents/addons') -PathType Container) {
        Add-Problem 'error' '.agents/addons' "Overlay mode keeps the project's add-ons in the overlay. Move the add-ons of this folder to '$(Get-ProjectAddonRoot)' and delete the folder."
    }
    if (Test-Path -LiteralPath (Join-Path $script:Repo '.agents/policies') -PathType Container) {
        Add-Problem 'error' '.agents/policies' "Overlay mode keeps the project's policies in the overlay. Move the files of this folder to '$(Get-ProjectPolicyRoot)' and delete the folder."
    }

    if (-not (Test-Path -LiteralPath $script:StoreRoot -PathType Container)) {
        Add-Problem 'warning' $script:StoreRoot "The overlay has no store folder. $fix"
    }
    foreach ($path in $OverlayClientFiles) {
        if (-not (Test-Path -LiteralPath (Join-Path $script:Repo $path) -PathType Leaf)) {
            Add-Problem 'warning' $path "This checkout has no $path, which overlay mode needs. $fix"
        }
    }

    # The copies of the store's OpenSpec skills, and the exclude lines that hide them.
    foreach ($client in $OverlayClientSkills) {
        foreach ($dir in Get-Folders $client $script:StoreRoot | Where-Object { Test-OpenSpecName $_.Name }) {
            $copy = Join-Path $script:Repo "$client/$($dir.Name)/SKILL.md"
            $source = Join-Path $dir.FullName 'SKILL.md'
            if (-not (Test-Path -LiteralPath $copy -PathType Leaf)) {
                Add-Problem 'warning' "$client/$($dir.Name)" "This checkout has no copy of the store's skill '$($dir.Name)'. $fix"
            } elseif ((Test-Path -LiteralPath $source -PathType Leaf) -and (Get-FileHash -LiteralPath $copy).Hash -ne (Get-FileHash -LiteralPath $source).Hash) {
                Add-Problem 'warning' "$client/$($dir.Name)" "The checkout's copy of the skill '$($dir.Name)' differs from the store's. $fix"
            }
        }
    }
    $excludePath = Get-ExcludePath $script:Repo -AllowFail
    $have = if ($excludePath -and (Test-Path -LiteralPath $excludePath -PathType Leaf)) { @(Get-Content -LiteralPath $excludePath) } else { @() }
    $missing = @(Get-OverlayExcludeLines $script:StoreRoot | Where-Object { $have -cnotcontains $_ })
    if ($missing.Count -gt 0) {
        Add-Problem 'warning' '.git/info/exclude' "The file lacks $($missing.Count) line(s) of overlay mode, for example '$($missing[0])', so Git may show Crew's files as untracked. $fix"
    }
}

# ---------------------------------------------------------------------------------------------------------

function Invoke-Check {
    $kit = Split-Path -Parent $PSScriptRoot
    $pin = Get-Pin $kit

    $CrewNames['addon'] = @(Get-ChildItem -LiteralPath (Join-Path $kit 'addons') -Directory -ErrorAction SilentlyContinue | ForEach-Object Name | Sort-Object)
    $CrewNames['policy'] = @(Get-ChildItem -LiteralPath (Join-Path $kit 'policies') -Filter '*.md' -File -ErrorAction SilentlyContinue | ForEach-Object BaseName | Sort-Object)
    # Overlay mode: the repository's Git configuration names the overlay folder.
    $overlay = $null
    if ((Test-Path -LiteralPath (Join-Path $script:Repo '.git')) -and (Get-Command git -ErrorAction SilentlyContinue)) {
        $overlay = Invoke-Git $script:Repo @('config', '--local', '--get', 'crew.overlay') -AllowFail | Select-Object -First 1
    }
    if ($overlay) {
        $script:OverlayDir = [System.IO.Path]::GetFullPath($overlay).TrimEnd('\', '/')
        $script:StoreRoot = Join-Path $script:OverlayDir 'store'
        $script:ProfileShown = Join-Path $script:OverlayDir 'profile.md'
    }
    $profile = Read-Profile
    $registered = if ($profile) { $profile.Names } else { $null }
    if ($profile) { Test-Addons $kit $profile; Test-Policies $profile; Test-BaseBranch $profile; Test-Flow $profile }
    if ($overlay) { Test-Overlay }
    Test-AgentSetting

    # Project roles
    $roles = [System.Collections.Generic.List[object]]::new()
    foreach ($file in Get-Files '.claude/agents' '*.md') {
        $head = (Get-Content -LiteralPath $file.FullName -TotalCount 30) -join "`n"
        $name = if ($head -match '(?ms)\A---\s*\n.*?^name:\s*"?([^"\r\n]+?)"?\s*$') { $Matches[1] } else { $file.BaseName }
        $roles.Add([pscustomobject]@{ Name = $name; File = (Get-Relative $file.FullName) })
    }
    foreach ($file in Get-Files '.codex/agents' '*.toml') {
        $text = Get-Content -LiteralPath $file.FullName -Raw
        $name = if ($text -match '(?m)^\s*name\s*=\s*"([^"]+)"') { $Matches[1] } else { $file.BaseName }
        $roles.Add([pscustomobject]@{ Name = $name; File = (Get-Relative $file.FullName) })
    }
    foreach ($role in $roles) {
        Test-Shadow 'role' $role.Name $role.File
        if ($null -ne $registered -and $registered -notcontains $role.Name) {
            Add-Problem 'error' $role.File "The role '$($role.Name)' is not in the profile's roles list. Register it in '## Settings and extensions', or remove the role."
        }
    }

    # Project skills and templates
    foreach ($folder in '.claude/skills', '.agents/skills') {
        foreach ($dir in Get-Folders $folder) {
            if (Test-OpenSpecName $dir.Name) { continue }
            Test-Shadow 'skill' $dir.Name "$folder/$($dir.Name)"
        }
    }
    foreach ($file in Get-Files '.agents/templates' '*.md') {
        Test-Shadow 'template' $file.BaseName (Get-Relative $file.FullName)
    }
    foreach ($dir in Get-ProjectAddonFolders) { Test-Shadow 'addon' $dir.Name (Get-Relative $dir.FullName) }

    Test-Ledgers
    Test-Versions $pin

    foreach ($problem in $problems) { [Console]::Out.WriteLine("$($problem.Kind): $($problem.File): $($problem.Text)") }
    if ($problems.Count -eq 0) { [Console]::Out.WriteLine('crew check: no problems.') }
    return $(if (@($problems | Where-Object Kind -eq 'error').Count -gt 0) { 1 } else { 0 })
}

# ---------------------------------------------------------------------------------------------------------
# crew overlay
# The shared helpers it uses (Stop-Crew, Invoke-Git, Invoke-OpenSpecCli, Test-SamePath) are with the other helpers above.

$OverlayLine = 'In Codex, the main agent is the PM and uses the `crew-pm` skill before the first repository work. Read and follow `AGENTS.md` in this folder: it holds the team''s instructions.'

# The repository's default branch as origin/HEAD of the local repository names it, or $null. No call to the remote.
function Get-DefaultBranch([string]$Folder) {
    $head = Invoke-Git $Folder @('symbolic-ref', '--quiet', '--short', 'refs/remotes/origin/HEAD') -AllowFail | Select-Object -First 1
    if ($head -match 'origin/(.+)$') { return $Matches[1] }
    return $null
}

# Writes a new profile from the kit's template, with the repository's default branch as its base branch.
function New-OverlayProfile([string]$Kit, [string]$Checkout, [string]$ProfileFile) {
    $template = Join-Path $Kit 'templates/profile.md'
    $branch = Get-DefaultBranch $Checkout
    if ($branch) {
        [System.IO.File]::WriteAllText($ProfileFile, (Set-DefaultBranch ([System.IO.File]::ReadAllText($template)) $branch))
        [Console]::Out.WriteLine("crew overlay: the new profile has the base branch '$branch', read from origin/HEAD.")
    } else {
        Copy-Item -LiteralPath $template -Destination $ProfileFile
        [Console]::Out.WriteLine("crew overlay: this repository has no origin/HEAD, so the new profile keeps the base branch of the template. Check commits.defaultBranch in $ProfileFile.")
    }
}

# Runs the setup. A stop (Stop-Crew) writes "error: <message>" and gives exit code 1.
function Invoke-Overlay([string]$Checkout) {
    try { return (Invoke-OverlayCore $Checkout) } catch {
        if ($_.FullyQualifiedErrorId -eq 'CrewStop') {
            [Console]::Error.WriteLine("error: $($_.Exception.Message)")
            return 1
        }
        throw
    }
}

# OpenSpec accepts a store id in kebab-case: lowercase letters, numbers and single hyphens between them.
function ConvertTo-StoreId([string]$Name) {
    $slug = ($Name.ToLowerInvariant() -replace '[^a-z0-9]+', '-').Trim('-')
    if (-not $slug) { Stop-Crew "The name '$Name' has no letter or digit, so it cannot make a store id. Give another name with -Name." }
    return "crew-$slug"
}

# The folder that holds the overlays: -OverlayRoot, or ~/agent-work. $HOME follows the home variables (HOME, USERPROFILE).
function Resolve-OverlayRoot {
    if ($OverlayRoot) { return $OverlayRoot }
    return (Join-Path $HOME 'agent-work')
}

function Invoke-OverlayCore([string]$Checkout) {
    $kit = Split-Path -Parent $PSScriptRoot
    $pin = Get-Pin $kit

    # --- Read only: find the repository, the names, and every reason to stop. Nothing is written here. ---
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Stop-Crew 'The git command is not installed.' }
    $top = (Invoke-Git $Checkout @('rev-parse', '--show-toplevel') -AllowFail | Select-Object -First 1)
    if (-not $top) { Stop-Crew "'$Checkout' is not in a Git repository." }
    $top = [System.IO.Path]::GetFullPath($top)
    $common = Invoke-Git $top @('rev-parse', '--path-format=absolute', '--git-common-dir') | Select-Object -First 1
    $main = Split-Path -Parent ([System.IO.Path]::GetFullPath($common).TrimEnd('\', '/'))
    $defaultName = Split-Path -Leaf $main

    $configured = Invoke-Git $top @('config', '--local', '--get', 'crew.overlay') -AllowFail | Select-Object -First 1
    $configuredStore = Invoke-Git $top @('config', '--local', '--get', 'crew.store') -AllowFail | Select-Object -First 1
    if ($Name) {
        $folder = Join-Path (Resolve-OverlayRoot) $Name
        $storeId = ConvertTo-StoreId $Name
    } elseif ($configured -and $configuredStore) {
        $folder = $configured
        $storeId = $configuredStore
    } else {
        $folder = Join-Path (Resolve-OverlayRoot) $defaultName
        $storeId = ConvertTo-StoreId $defaultName
    }
    $folder = [System.IO.Path]::GetFullPath($folder).TrimEnd('\', '/')
    $storeRoot = Join-Path $folder 'store'

    # A tracked path stops the command: it never changes a file that the repository tracks.
    $tracked = @(Invoke-Git $top (@('ls-files', '--') + $OverlayClientFiles + '.claude/skills/openspec' + '.claude/skills/openspec-*' + '.agents/skills/openspec' + '.agents/skills/openspec-*'))
    if ($tracked.Count -gt 0) {
        Stop-Crew "The repository tracks '$($tracked[0])'. Overlay mode cannot use this file in this repository, and nothing was changed."
    }

    $settingsPath = Join-Path $top '.claude/settings.local.json'
    $settings = [pscustomobject]@{}
    if (Test-Path -LiteralPath $settingsPath -PathType Leaf) {
        $raw = Get-Content -LiteralPath $settingsPath -Raw
        if ($raw.Trim()) {
            try { $settings = ConvertFrom-Json -InputObject $raw -NoEnumerate -ErrorAction Stop } catch { Stop-Crew "'.claude/settings.local.json' is not valid JSON ($($_.Exception.Message)). Fix it, then run crew overlay again." }
            # [pscustomobject] also matches a wrapped text or number. The full type name matches an object only.
            if ($settings -isnot [System.Management.Automation.PSCustomObject]) { Stop-Crew "'.claude/settings.local.json' is not a JSON object. Fix it, then run crew overlay again." }
        }
    }
    $overridePath = Join-Path $top 'AGENTS.override.md'
    if ((Test-Path -LiteralPath $overridePath -PathType Leaf) -and -not (Get-Content -LiteralPath $overridePath -Raw).Contains('`crew-pm`')) {
        Stop-Crew "'AGENTS.override.md' exists and is not Crew's. Move it away, then run crew overlay again. Codex would read it in place of AGENTS.md."
    }

    # OpenSpec must be there, at the pinned version.
    $install = "Install OpenSpec $pin with: npm install -g @fission-ai/openspec@$pin"
    if (-not (Get-Command openspec -ErrorAction SilentlyContinue)) { Stop-Crew "The openspec command is not installed. $install" }
    $versionResult = Get-OpenSpecVersionResult
    if ($versionResult.Code -ne 0) { Stop-Crew "openspec --version failed: $(Get-CliMessage $versionResult.Text)" }
    $installed = Get-Version $versionResult.Text
    if ($installed -ne $pin) { Stop-Crew "OpenSpec $installed is installed, and Crew pins $pin. $install" }
    $list = Invoke-OpenSpecCli @('store', 'list', '--json')
    if ($list.Code -ne 0) { Stop-Crew "openspec store list failed: $(Get-CliMessage $list.Text)" }
    $registeredRoot = $null
    $listJson = ConvertFrom-CliJson $list.Text
    if ($listJson -and $listJson.PSObject.Properties['stores']) {
        $entry = @($listJson.stores) | Where-Object { $_.id -ceq $storeId } | Select-Object -First 1
        if ($entry) { $registeredRoot = "$($entry.root)" }
    }
    if ($registeredRoot -and -not (Test-SamePath $registeredRoot $storeRoot)) {
        Stop-Crew "The OpenSpec store '$storeId' is registered at '$registeredRoot', not at '$storeRoot'. Use -Name for another name, or remove that store with OpenSpec."
    }

    # --- Writes. The overlay folder first, then the repository's local Git files, then the checkout. ---
    $existed = (Test-Path -LiteralPath (Join-Path $folder 'profile.md') -PathType Leaf) -and $registeredRoot
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
    $profileFile = Join-Path $folder 'profile.md'
    if (-not (Test-Path -LiteralPath $profileFile -PathType Leaf)) {
        New-OverlayProfile $kit $top $profileFile
    }
    if (-not $registeredRoot) {
        $setup = Invoke-OpenSpecCli @('store', 'setup', $storeId, '--path', $storeRoot, '--no-init-git', '--json')
        if ($setup.Code -ne 0) { Stop-Crew "openspec store setup failed: $(Get-CliMessage $setup.Text)" }
    }
    # The store's skills: `openspec init` in the store root writes project skills for both clients (skillsScope: project).
    # -CrewProfile gives exactly Crew's workflows whatever profile the machine has, and leaves the machine's OpenSpec configuration alone.
    $init = Invoke-OpenSpecCli @('init', $storeRoot, '--tools', 'claude,codex', '--scope', 'project', '--force', '--no-animation') -CrewProfile
    if ($init.Code -ne 0) { Stop-Crew "openspec init failed in the store: $(Get-CliMessage $init.Text)" }
    $absent = @($WorkflowSkills | Where-Object { -not (Test-Path -LiteralPath (Join-Path $storeRoot ".claude/skills/$_/SKILL.md") -PathType Leaf) -or -not (Test-Path -LiteralPath (Join-Path $storeRoot ".agents/skills/$_/SKILL.md") -PathType Leaf) })
    if ($absent.Count -gt 0) {
        Stop-Crew "openspec init did not write the skill(s) $(($absent | ForEach-Object { "'$_'" }) -join ', ') in the store. Crew's workflow uses them. Check that OpenSpec supports a custom profile with these workflows ('openspec config profile'), then run crew overlay again."
    }

    Invoke-Git $top @('config', '--local', 'crew.overlay', $folder) | Out-Null
    Invoke-Git $top @('config', '--local', 'crew.store', $storeId) | Out-Null

    # Client files.
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $settingsPath) | Out-Null
    $settings | Add-Member -NotePropertyName outputStyle -NotePropertyValue 'crew:PM' -Force
    if (-not $settings.PSObject.Properties['permissions'] -or $settings.permissions -isnot [pscustomobject]) {
        $settings | Add-Member -NotePropertyName permissions -NotePropertyValue ([pscustomobject]@{}) -Force
    }
    $dirs = @()
    if ($settings.permissions.PSObject.Properties['additionalDirectories']) { $dirs = @($settings.permissions.additionalDirectories) }
    if (-not ($dirs | Where-Object { "$_" -ceq $folder })) { $dirs += $folder }
    $settings.permissions | Add-Member -NotePropertyName additionalDirectories -NotePropertyValue @($dirs) -Force
    # An `agent` of the user's own settings makes the main session another agent than the PM. A key in one of the
    # checkout's files decides before the user's file, so it stays.
    $agent = Get-AgentSetting $top
    $turnOff = $agent -and $agent.Own -and $agent.Agent.Trim()
    if ($turnOff) { $settings | Add-Member -NotePropertyName agent -NotePropertyValue '' -Force }
    [System.IO.File]::WriteAllText($settingsPath, (($settings | ConvertTo-Json -Depth 20) + "`n"))
    [System.IO.File]::WriteAllText($overridePath, $OverlayLine + "`n")
    if ($turnOff) { [Console]::Out.WriteLine("crew overlay: turned off the agent '$($agent.Agent)' of $($agent.Shown) for this checkout: .claude/settings.local.json now has `"agent`": `"`".") }

    # Skill copies: Crew's workflow skills for both clients, replaced on each run.
    foreach ($client in $OverlayClientSkills) {
        $source = Join-Path $storeRoot $client
        if (-not (Test-Path -LiteralPath $source -PathType Container)) { continue }
        foreach ($dir in Get-ChildItem -LiteralPath $source -Directory | Where-Object { Test-OpenSpecName $_.Name }) {
            $target = Join-Path $top "$client/$($dir.Name)"
            if (Test-Path -LiteralPath $target) { Remove-Item -LiteralPath $target -Recurse -Force }
            New-Item -ItemType Directory -Force -Path (Split-Path -Parent $target) | Out-Null
            Copy-Item -LiteralPath $dir.FullName -Destination $target -Recurse
        }
    }

    # Exclude lines, each once.
    $excludePath = Get-ExcludePath $top
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $excludePath) | Out-Null
    $have = if (Test-Path -LiteralPath $excludePath -PathType Leaf) { @(Get-Content -LiteralPath $excludePath) } else { @() }
    $missing = @(Get-OverlayExcludeLines $storeRoot | Where-Object { $have -cnotcontains $_ })
    if ($missing.Count -gt 0) {
        $add = @()
        if ($have -cnotcontains $OverlayMarker) { $add += $OverlayMarker }
        $add += $missing
        $prefix = if ($have.Count -gt 0 -and (Get-Content -LiteralPath $excludePath -Raw) -notmatch "\n$") { "`n" } else { '' }
        [System.IO.File]::AppendAllText($excludePath, $prefix + ($add -join "`n") + "`n")
    }

    if ($existed) { [Console]::Out.WriteLine("crew overlay: the overlay exists: $folder (store $storeId). Client files and skills refreshed in $top.") }
    else { [Console]::Out.WriteLine("crew overlay: set up $folder (store $storeId). Client files and skills written in $top.") }
    return 0
}

$usage = 'Usage: crew.ps1 check <repository> | crew.ps1 migrate <change folder> | crew.ps1 overlay <checkout> [-Name <name>]'
if (@('check', 'migrate', 'overlay') -cnotcontains $Command) {
    $why = if ($Command) { "Unknown subcommand '$Command'." } else { 'No subcommand.' }
    [Console]::Error.WriteLine("crew: $why $usage")
    exit 2
}
if (-not $Target -or -not (Test-Path -LiteralPath $Target -PathType Container)) {
    [Console]::Error.WriteLine("crew: '$Target' is not a folder. $usage")
    exit 2
}
$script:Repo = (Resolve-Path -LiteralPath $Target).Path
try {
    $code = switch ($Command) {
        'migrate' { Invoke-Migrate $script:Repo $Target }
        'overlay' { Invoke-Overlay $script:Repo }
        default { Invoke-Check }
    }
} catch {
    [Console]::Error.WriteLine("crew: $($_.Exception.Message)")
    $code = 2
}
exit $code
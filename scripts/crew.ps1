#Requires -Version 7.0
<#
.SYNOPSIS
Crew's command line. One subcommand: check.

.DESCRIPTION
crew.ps1 check <repository>
Reports where a repository breaks Crew's rules: a missing or invalid profile, project roles, skills or
templates that use a Crew name or the `crew` prefix, roles that the profile does not register, settings
that Crew does not define, and OpenSpec versions that differ. It reads and never writes.
Each problem is one line: "<error|warning>: <file>: <what to do>". File paths are relative to the repository.
Exit code: 0 for no problem or warnings only, 1 for at least one error, 2 for a usage error.

The kit folder (the pin file openspec-version.txt) is the parent of the folder that holds this script:
the repository root for scripts/crew.ps1, and the kit folder for <kit>/bin/crew.ps1.

.PARAMETER OpenSpecVersion
For tests only. Used as the installed OpenSpec CLI version instead of running `openspec --version`.
#>
param(
    [Parameter(Position = 0)][string]$Command,
    [Parameter(Position = 1)][string]$Repository,
    [string]$OpenSpecVersion
)

$ErrorActionPreference = 'Stop'

# --- Tables --------------------------------------------------------------------------------------------
# Crew's own names. A project may not use them, nor the `crew-` form, nor any name that starts with `crew`.
$CrewNames = @{
    role     = @('developer', 'qa', 'code-analyzer', 'pm')
    skill    = @('pm')
    template = @('qa-report', 'analysis-report', 'findings', 'profile')
}

# The required headings of the profile (templates/profile.md).
$Headings = @('Product', 'Commands', 'Layout', 'Product rules', 'Scope of robustness', 'Tests', 'Safety',
    'Settings and extensions')

# The keys of the settings block (design decision 5).
$SettingsKeys = @('optionalRoles', 'platforms', 'clients', 'commits', 'roles', 'skills')
$EntryKeys = @{
    platforms = @('name', 'checks')
    commits   = @('defaultBranch', 'ciCheck')
    roles     = @('name', 'purpose', 'when', 'reviewTier', 'findingPrefix')
    skills    = @('name', 'when')
}
# ---------------------------------------------------------------------------------------------------------

$problems = [System.Collections.Generic.List[object]]::new()
function Add-Problem([string]$Kind, [string]$File, [string]$Text) {
    $problems.Add([pscustomobject]@{ Kind = $Kind; File = $File; Text = $Text })
}

function Get-Relative([string]$Path) {
    return [System.IO.Path]::GetRelativePath($script:Repo, $Path).Replace('\', '/')
}

function Get-Files([string]$Folder, [string]$Filter) {
    $path = Join-Path $script:Repo $Folder
    if (-not (Test-Path -LiteralPath $path -PathType Container)) { return @() }
    return @(Get-ChildItem -LiteralPath $path -Filter $Filter -File | Sort-Object Name)
}

function Get-Folders([string]$Folder) {
    $path = Join-Path $script:Repo $Folder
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
        if ($Allowed -cnotcontains $key) {
            Add-Problem 'error' '.agents/profile.md' "$Where has the key '$key', which Crew does not define. Remove it. Allowed: $($Allowed -join ', ')."
        }
    }
}

# Reads the profile. Returns the registered role names, or $null when the settings could not be read.
function Read-Profile {
    $file = '.agents/profile.md'
    $path = Join-Path $script:Repo $file
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        Add-Problem 'error' $file 'There is no profile. Copy templates/profile.md from the Crew kit to this file and fill it.'
        return $null
    }
    $lines = (Get-Content -LiteralPath $path -Raw) -split "`r?`n"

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
        foreach ($entry in @($settings[$key])) {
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
    return , $names.ToArray()
}

function Get-Version([string]$Text) {
    if ($Text -match '\d+\.\d+\.\d+') { return $Matches[0] }
    return $null
}

function Compare-Version([string]$A, [string]$B) {
    return ([version]$A).CompareTo([version]$B)
}

function Test-Versions([string]$Pin) {
    $cli = $null
    if ($OpenSpecVersion -or (Get-Command openspec -ErrorAction SilentlyContinue)) {
        $text = if ($OpenSpecVersion) { $OpenSpecVersion } else { (& openspec --version) -join ' ' }
        $cli = Get-Version $text
        if (-not $cli) { Add-Problem 'warning' 'openspec' "The OpenSpec CLI version '$text' is not a version like 1.13.1, so it is not compared." }
    } else {
        Add-Problem 'warning' 'openspec' 'The openspec command is not installed, so its version is unknown. Install OpenSpec.'
    }

    $skills = [System.Collections.Generic.List[object]]::new()
    $unknown = 0
    foreach ($client in @(@('claude', '.claude/skills'), @('codex', '.agents/skills'))) {
        foreach ($folder in Get-Folders $client[1]) {
            if ($folder.Name -notlike 'openspec-*') { continue }
            $skillFile = Join-Path $folder.FullName 'SKILL.md'
            if (-not (Test-Path -LiteralPath $skillFile -PathType Leaf)) { continue }
            $head = (Get-Content -LiteralPath $skillFile -TotalCount 30) -join "`n"
            $relative = Get-Relative $skillFile
            $version = if ($head -match '(?m)^\s*generatedBy:\s*"?([^"\s]+)"?') { Get-Version $Matches[1] } else { $null }
            if ($version) {
                $skills.Add([pscustomobject]@{ Client = $client[0]; File = $relative; Version = $version })
            } else {
                $unknown++
                Add-Problem 'warning' $relative "The skill's OpenSpec version is unknown: its 'generatedBy' value is missing or is not a version like 1.13.1. Run openspec update in the repository."
            }
        }
    }
    if ($skills.Count -eq 0 -and $unknown -eq 0) {
        Add-Problem 'warning' '.claude/skills' 'The repository has no OpenSpec skills. Run `openspec init` in it if it should use OpenSpec.'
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

function Invoke-Check {
    $kit = Split-Path -Parent $PSScriptRoot
    $pinFile = Join-Path $kit 'openspec-version.txt'
    if (-not (Test-Path -LiteralPath $pinFile -PathType Leaf)) { throw "Crew's pin file '$pinFile' is missing." }
    $pin = Get-Version (Get-Content -LiteralPath $pinFile -Raw)
    if (-not $pin) { throw "Crew's pin file '$pinFile' does not hold a version like 1.13.1." }

    $registered = Read-Profile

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
            if ($dir.Name -like 'openspec-*') { continue }
            Test-Shadow 'skill' $dir.Name "$folder/$($dir.Name)"
        }
    }
    foreach ($file in Get-Files '.agents/templates' '*.md') {
        Test-Shadow 'template' $file.BaseName (Get-Relative $file.FullName)
    }

    Test-Versions $pin

    foreach ($problem in $problems) { [Console]::Out.WriteLine("$($problem.Kind): $($problem.File): $($problem.Text)") }
    if ($problems.Count -eq 0) { [Console]::Out.WriteLine('crew check: no problems.') }
    return $(if (@($problems | Where-Object Kind -eq 'error').Count -gt 0) { 1 } else { 0 })
}

if ($Command -ne 'check') {
    $why = if ($Command) { "Unknown subcommand '$Command'." } else { 'No subcommand.' }
    [Console]::Error.WriteLine("crew: $why Usage: crew.ps1 check <repository>")
    exit 2
}
if (-not $Repository -or -not (Test-Path -LiteralPath $Repository -PathType Container)) {
    [Console]::Error.WriteLine("crew: '$Repository' is not a folder. Usage: crew.ps1 check <repository>")
    exit 2
}
$script:Repo = (Resolve-Path -LiteralPath $Repository).Path
try {
    $code = Invoke-Check
} catch {
    [Console]::Error.WriteLine("crew: $($_.Exception.Message)")
    $code = 2
}
exit $code

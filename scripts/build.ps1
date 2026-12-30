#Requires -Version 7.0
<#
.SYNOPSIS
Makes the Claude Code plugin files and the Codex files from the sources.

.DESCRIPTION
Sources: roles/*.md, roles/pm-output-style.md, skills/, templates/*.md, addons/*/addon.md, policies/*.md and scripts/.
Generated: plugin/ (except plugin/.claude-plugin/), opsx/commands/ and codex/. Generated files are committed.
Without -Verify the build writes the files and removes generated files that no source makes any more.
With -Verify it writes nothing, names each file that differs, is missing or should not exist,
and exits with 1 when there is one.

.PARAMETER Root
The repository to build. Default: the repository that holds this script.

.PARAMETER Verify
Check only.
#>
param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot),
    [switch]$Verify
)

$ErrorActionPreference = 'Stop'

# --- Tables: add a row here to copy one more file -------------------------------------------------
# From: source file (a wildcard is allowed, then To is a folder). To: path inside the kit folder.
# Every row is copied into codex/crew/. Claude: false for a file that the plugin does not need.
# Mark: false for a file that is copied as its text, with no generated comment (templates, add-ons, policies and the version pin).
$CopyTable = @(
    @{ From = 'roles/contract.md'; To = 'roles/contract.md'; Claude = $true }
    @{ From = 'roles/workflow.md'; To = 'roles/workflow.md'; Claude = $true }
    @{ From = 'roles/pm.md'; To = 'roles/pm.md'; Claude = $false }
    @{ From = 'docs/how-to.md'; To = 'docs/how-to.md'; Claude = $true }
    @{ From = 'docs/ledger.md'; To = 'docs/ledger.md'; Claude = $true }
    @{ From = 'templates/*.md'; To = 'templates'; Claude = $true; Mark = $false }
    @{ From = 'addons/*/addon.md'; To = 'addons'; Claude = $true; Mark = $false }
    @{ From = 'policies/*.md'; To = 'policies'; Claude = $true; Mark = $false }
    @{ From = 'scripts/review-identity.ps1'; To = 'bin/review-identity.ps1'; Claude = $true }
    @{ From = 'scripts/crew.ps1'; To = 'bin/crew.ps1'; Claude = $true }
    @{ From = 'openspec-version.txt'; To = 'openspec-version.txt'; Claude = $true; Mark = $false }
)

# Each PM skill: the client's own part, then the shared part.
$SkillTable = @(
    @{ Body = 'skills/pm.claude.md'; Name = 'pm'; Out = 'plugin/skills/pm/SKILL.md'; Client = 'claude' }
    @{ Body = 'skills/pm.codex.md'; Name = 'crew-pm'; Out = 'codex/skills/crew-pm/SKILL.md'; Client = 'codex' }
)
$SkillShared = 'skills/pm.shared.md'

# The opsx plugin: one command for each OpenSpec workflow skill. /opsx:<Name> runs the skill.
# Hint: shown after the command name. Description: one line for the command list.
$OpsxTable = @(
    @{ Name = 'propose'; Skill = 'openspec-propose'; Hint = '[what to build]'; Description = 'Propose a change with all its planning files in one step' }
    @{ Name = 'explore'; Skill = 'openspec-explore'; Hint = '[topic]'; Description = 'Think an idea through before or during a change' }
    @{ Name = 'new'; Skill = 'openspec-new-change'; Hint = '[change name]'; Description = 'Start a new change' }
    @{ Name = 'continue'; Skill = 'openspec-continue-change'; Hint = '[change name]'; Description = 'Make the next planning file of a change' }
    @{ Name = 'apply'; Skill = 'openspec-apply-change'; Hint = '[change name]'; Description = 'Work through the tasks of a change' }
    @{ Name = 'update'; Skill = 'openspec-update-change'; Hint = '[change name]'; Description = 'Revise the planning files of a change' }
    @{ Name = 'ff'; Skill = 'openspec-ff-change'; Hint = '[change name]'; Description = 'Make all planning files of a change at once' }
    @{ Name = 'sync'; Skill = 'openspec-sync-specs'; Hint = '[change name]'; Description = 'Sync the delta specs of a change into the main specs' }
    @{ Name = 'archive'; Skill = 'openspec-archive-change'; Hint = '[change name]'; Description = 'Archive a finished change' }
    @{ Name = 'bulk-archive'; Skill = 'openspec-bulk-archive-change'; Hint = '[change names]'; Description = 'Archive several finished changes at once' }
    @{ Name = 'verify'; Skill = 'openspec-verify-change'; Hint = '[change name]'; Description = 'Check that the work matches the change files' }
    @{ Name = 'onboard'; Skill = 'openspec-onboard'; Hint = ''; Description = 'Walk through one full OpenSpec cycle' }
)

# Files in roles/ that are not specialist roles.
$NotRoles = @('contract', 'pm', 'workflow', 'pm-output-style')

# Folders that the build owns. Everything in them is generated.
$GeneratedFolders = @('plugin/agents', 'plugin/output-styles', 'plugin/skills', 'plugin/roles',
    'plugin/templates', 'plugin/addons', 'plugin/policies', 'plugin/bin', 'plugin/docs', 'opsx/commands', 'codex')

$CrewVariable = @{ claude = '${CLAUDE_PLUGIN_ROOT}'; codex = '~/.crew' }
$KitFolder = @{ claude = 'plugin'; codex = 'codex/crew' }
# ---------------------------------------------------------------------------------------------------

$utf8 = [System.Text.UTF8Encoding]::new($false)
$outputs = [ordered]@{}

function Read-Text([string]$Relative) {
    $path = Join-Path $Root $Relative
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Source file '$Relative' is missing." }
    return ([System.IO.File]::ReadAllText($path, $utf8) -replace "`r`n", "`n").TrimEnd() + "`n"
}

# Reads flat "key: value" front matter. Returns the keys and the body.
function Read-Document([string]$Relative, [string[]]$Required, [string[]]$Optional) {
    $lines = (Read-Text $Relative) -split "`n"
    if ($lines[0] -ne '---') { throw "$Relative must start with front matter ('---')." }
    $end = [array]::IndexOf($lines, '---', 1)
    if ($end -lt 0) { throw "$Relative has no closing '---' for its front matter." }
    $meta = [ordered]@{}
    foreach ($line in $lines[1..($end - 1)]) {
        if ($line.Trim() -eq '') { continue }
        if ($line -cnotmatch '^([a-z][a-z-]*):\s*(.+)$') {
            throw "$Relative front matter: '$line' is not a 'key: value' line."
        }
        $key = $Matches[1]
        if (($Required + $Optional) -cnotcontains $key) {
            throw "$Relative front matter: unknown key '$key'. Allowed: $(($Required + $Optional) -join ', ')."
        }
        if ($meta.Contains($key)) { throw "$Relative front matter: key '$key' appears twice." }
        $meta[$key] = $Matches[2].Trim()
    }
    foreach ($key in $Required) {
        if (-not $meta.Contains($key)) { throw "$Relative front matter: required key '$key' is missing." }
    }
    $body = ($lines[($end + 1)..($lines.Length - 1)] -join "`n").Trim()
    return @{ Meta = $meta; Body = $body }
}

function Get-Mark([string[]]$Sources, [string]$Style) {
    $text = "Generated by scripts/build.ps1 from $($Sources -join ', '). Do not edit; edit the sources and run the build."
    if ($Style -eq 'hash') { return "# $text" }
    return "<!-- $text -->"
}

# Writes the front matter, the mark and the body of a Markdown output.
function Format-Markdown([string]$Front, [string]$Mark, [string]$Body) {
    if ($Front) { return "$Front`n$Mark`n`n$($Body.Trim())`n" }
    return "$Mark`n`n$($Body.Trim())`n"
}

function Format-FrontMatter($Pairs) {
    $out = @('---')
    foreach ($key in $Pairs.Keys) {
        $value = $Pairs[$key]
        if ($value -cmatch '^[A-Za-z0-9]' -and $value -cnotmatch ': | #|:$') { $out += "${key}: $value" }
        else { $out += "${key}: `"$($value.Replace('\', '\\').Replace('"', '\"'))`"" }
    }
    $out += '---'
    return $out -join "`n"
}

function Format-TomlString([string]$Value) {
    if ($Value -cmatch '[\x00-\x1F\x7F]') { throw "A TOML value holds a control character: '$Value'." }
    return '"' + $Value.Replace('\', '\\').Replace('"', '\"') + '"'
}

function Add-Output([string]$Path, [string]$Content, [string]$Client) {
    if ($outputs.Contains($Path)) { throw "Two sources make '$Path'." }
    $Content = $Content.Replace('{{crew}}', $CrewVariable[$Client])
    if ($Content.Contains('{{crew}}')) { throw "'$Path' still holds {{crew}}." }
    $outputs[$Path] = $Content
}

function Invoke-Build {
    $script:Root = (Resolve-Path -LiteralPath $script:Root).Path

    $contract = (Read-Text 'roles/contract.md').Trim()
    $pm = (Read-Text 'roles/pm.md').Trim()
    $style = Read-Document 'roles/pm-output-style.md' @('name', 'description') @()
    foreach ($pair in @(@('roles/pm.md', $pm), @('roles/pm-output-style.md', $style.Body))) {
        if ($pair[1].Contains('{{crew}}')) { throw "$($pair[0]) must not hold {{crew}}: its text goes into the output style." }
    }

    # Specialist roles
    $roleFiles = Get-ChildItem -LiteralPath (Join-Path $Root 'roles') -Filter '*.md' -File |
        Where-Object { $NotRoles -cnotcontains $_.BaseName } | Sort-Object { $_.Name } -CaseSensitive
    foreach ($file in $roleFiles) {
        $source = "roles/$($file.Name)"
        $role = Read-Document $source @('name', 'description', 'claude-model', 'claude-max-turns', 'codex-model') @('claude-effort', 'codex-effort')
        $meta = $role.Meta
        if ($meta['name'] -cne $file.BaseName) { throw "$source front matter: name '$($meta['name'])' must equal the file name '$($file.BaseName)'." }
        $instructions = "$($role.Body)`n`n$contract"
        $sources = @($source, 'roles/contract.md')

        $front = [ordered]@{ name = $meta['name']; description = $meta['description']; model = $meta['claude-model'] }
        if ($meta.Contains('claude-effort')) { $front['effort'] = $meta['claude-effort'] }
        $front['maxTurns'] = $meta['claude-max-turns']
        Add-Output "plugin/agents/$($meta['name']).md" `
        (Format-Markdown (Format-FrontMatter $front) (Get-Mark $sources 'html') $instructions) 'claude'

        $codexText = $instructions.Replace('{{crew}}', $CrewVariable['codex'])
        if ($codexText.Contains("'''")) { throw "$source cannot go into TOML: the text holds three single quotes." }
        if ($codexText -cmatch '[\x00-\x08\x0B-\x1F\x7F]') { throw "$source cannot go into TOML: the text holds a control character." }
        $toml = @((Get-Mark $sources 'hash'), "name = $(Format-TomlString "crew-$($meta['name'])")",
            "description = $(Format-TomlString $meta['description'])", "model = $(Format-TomlString $meta['codex-model'])")
        if ($meta.Contains('codex-effort')) { $toml += "model_reasoning_effort = $(Format-TomlString $meta['codex-effort'])" }
        $toml += "developer_instructions = '''", $codexText.Trim(), "'''"
        Add-Output "codex/agents/crew-$($meta['name']).toml" (($toml -join "`n") + "`n") 'codex'
    }

    # PM output style
    Add-Output 'plugin/output-styles/pm.md' `
    (Format-Markdown (Format-FrontMatter $style.Meta) (Get-Mark @('roles/pm-output-style.md', 'roles/pm.md') 'html') "$($style.Body)`n`n$pm") 'claude'

    # PM skills
    $shared = (Read-Text $SkillShared).Trim()
    foreach ($skill in $SkillTable) {
        $doc = Read-Document $skill.Body @('description') @()
        $front = Format-FrontMatter ([ordered]@{ name = $skill.Name; description = $doc.Meta['description'] })
        Add-Output $skill.Out (Format-Markdown $front (Get-Mark @($skill.Body, $SkillShared) 'html') "$($doc.Body)`n`n$shared") $skill.Client
    }

    # The opsx commands
    foreach ($row in $OpsxTable) {
        $front = [ordered]@{ description = $row.Description; 'disable-model-invocation' = 'true' }
        if ($row.Hint) { $front['argument-hint'] = $row.Hint }
        $body = "Run the ``$($row.Skill)`` skill with the user's words: `$ARGUMENTS`n`nIf that skill is not installed in this repository, say so and stop. Do not do the work another way."
        Add-Output "opsx/commands/$($row.Name).md" (Format-Markdown (Format-FrontMatter $front) (Get-Mark @('scripts/build.ps1') 'html') $body) 'claude'
    }

    # Copies
    foreach ($row in $CopyTable) {
        if ($row.From.Contains('*')) {
            # The wildcard may stand in a folder name too (addons/*/addon.md). To keeps the path below the first folder.
            $found = @(Get-ChildItem -Path (Join-Path $Root $row.From) -File -ErrorAction SilentlyContinue |
                    ForEach-Object { [System.IO.Path]::GetRelativePath($Root, $_.FullName).Replace('\', '/') } | Sort-Object -CaseSensitive)
            $pairs = @($found | ForEach-Object { @{ From = $_; To = "$($row.To)/$($_.Substring($_.IndexOf('/') + 1))" } })
        } else {
            $pairs = @(@{ From = $row.From; To = $row.To })
        }
        foreach ($pair in $pairs) {
            $text = (Read-Text $pair.From).TrimEnd()
            $isScript = $pair.From.EndsWith('.ps1')
            $mark = Get-Mark @($pair.From) $(if ($isScript) { 'hash' } else { 'html' })
            if ($row.ContainsKey('Mark') -and -not $row.Mark) {
                $content = "$text`n"    # no mark: the file is its source text
            } elseif ($isScript) {
                $lines = [System.Collections.Generic.List[string]]($text -split "`n")
                $lines.Insert($(if ($lines[0] -like '#Requires*') { 1 } else { 0 }), $mark)
                $content = ($lines -join "`n") + "`n"
            } else {
                $content = Format-Markdown '' $mark $text
            }
            Add-Output "$($KitFolder['codex'])/$($pair.To)" $content 'codex'
            if ($row.Claude) { Add-Output "$($KitFolder['claude'])/$($pair.To)" $content 'claude' }
        }
    }

    # Compare with the tree
    $problems = [System.Collections.Generic.List[string]]::new()
    $changed = [System.Collections.Generic.List[string]]::new()
    foreach ($path in $outputs.Keys) {
        $full = Join-Path $Root $path
        $wanted = $utf8.GetBytes($outputs[$path])
        if (-not (Test-Path -LiteralPath $full -PathType Leaf)) { $problems.Add("missing: $path"); $changed.Add($path); continue }
        if ([Convert]::ToBase64String([System.IO.File]::ReadAllBytes($full)) -cne [Convert]::ToBase64String($wanted)) {
            $problems.Add("differs from its sources: $path"); $changed.Add($path)
        }
    }
    $stale = [System.Collections.Generic.List[string]]::new()
    foreach ($folder in $GeneratedFolders) {
        $folderPath = Join-Path $Root $folder
        if (-not (Test-Path -LiteralPath $folderPath)) { continue }
        foreach ($file in Get-ChildItem -LiteralPath $folderPath -Recurse -File) {   # no -Force: the system's hidden files are not ours
            $relative = [System.IO.Path]::GetRelativePath($Root, $file.FullName).Replace('\', '/')
            if (-not $outputs.Contains($relative)) { $stale.Add($relative); $problems.Add("no source makes it any more: $relative") }
        }
    }

    if ($Verify) {
        if ($problems.Count -gt 0) {
            $problems | ForEach-Object { [Console]::Out.WriteLine($_) }
            [Console]::Out.WriteLine("Out of date: $($problems.Count) file(s). Run scripts/build.ps1.")
            return 1
        }
        [Console]::Out.WriteLine("Up to date: $($outputs.Count) generated files.")
        return 0
    }

    foreach ($path in $changed) {
        $full = Join-Path $Root $path
        New-Item -ItemType Directory -Force -Path ([System.IO.Path]::GetDirectoryName($full)) | Out-Null
        [System.IO.File]::WriteAllBytes($full, $utf8.GetBytes($outputs[$path]))
    }
    foreach ($path in $stale) { Remove-Item -LiteralPath (Join-Path $Root $path) -Force }
    foreach ($folder in $GeneratedFolders) {
        $folderPath = Join-Path $Root $folder
        if (-not (Test-Path -LiteralPath $folderPath)) { continue }
        Get-ChildItem -LiteralPath $folderPath -Recurse -Directory -Force |
            Sort-Object { $_.FullName.Length } -Descending |
            Where-Object { -not (Get-ChildItem -LiteralPath $_.FullName -Force) } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName -Force }
    }
    [Console]::Out.WriteLine("Built $($outputs.Count) generated files: $($changed.Count) written, $($stale.Count) removed.")
    return 0
}

try {
    $code = Invoke-Build
} catch {
    [Console]::Error.WriteLine("build: $($_.Exception.Message)")
    $code = 1
}
exit $code

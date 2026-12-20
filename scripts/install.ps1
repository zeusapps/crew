#Requires -Version 7.0
<#
.SYNOPSIS
Installs the Codex files of the kit for one user.

.DESCRIPTION
Copies codex/agents/crew-*.toml to <TargetHome>/.codex/agents/, each folder in codex/skills/ to
<TargetHome>/.agents/skills/<name>/ and codex/crew/ to <TargetHome>/.crew/.
Removes Crew's files that the build no longer contains: crew-*.toml files in the agents folder,
crew-* folders in the skills folder and any file under .crew/. The crew prefix is reserved for
Crew. Other files are never changed or removed. Reads only from -Root, writes only under -TargetHome.

.PARAMETER TargetHome
The folder to install into. Default: the user's home folder.

.PARAMETER Root
The repository that holds the built files. Default: the repository that holds this script.
#>
[CmdletBinding()]
param(
    [string]$TargetHome = $HOME,
    [string]$Root = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'

# Copies the files of $Source into $Target, then removes the files under $Target that $Source
# does not hold and that $Owns accepts. Returns the counts.
function Sync-Files([string]$Label, [System.IO.FileInfo[]]$Files, [string]$SourceRoot, [string]$Target, [scriptblock]$Owns) {
    $copied = 0; $removed = 0
    $wanted = @{}
    foreach ($file in $Files) {
        $relative = [System.IO.Path]::GetRelativePath($SourceRoot, $file.FullName)
        $wanted[$relative] = $true
        $destination = Join-Path $Target $relative
        New-Item -ItemType Directory -Force -Path ([System.IO.Path]::GetDirectoryName($destination)) | Out-Null
        [System.IO.File]::WriteAllBytes($destination, [System.IO.File]::ReadAllBytes($file.FullName))
        $copied++
    }
    if (Test-Path -LiteralPath $Target -PathType Container) {
        foreach ($existing in Get-ChildItem -LiteralPath $Target -Recurse -File -Force) {
            $relative = [System.IO.Path]::GetRelativePath($Target, $existing.FullName)
            if (-not $wanted.ContainsKey($relative) -and (& $Owns $relative)) {
                Remove-Item -LiteralPath $existing.FullName -Force
                $removed++
            }
        }
        Get-ChildItem -LiteralPath $Target -Recurse -Directory -Force |
            Sort-Object { $_.FullName.Length } -Descending |
            Where-Object { -not (Get-ChildItem -LiteralPath $_.FullName -Force) -and (& $Owns ([System.IO.Path]::GetRelativePath($Target, $_.FullName))) } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName -Force }
    }
    [Console]::Out.WriteLine("${Label}: $copied copied, $removed removed.")
}

function Invoke-Install {
    $codex = Join-Path $Root 'codex'
    $roles = if (Test-Path -LiteralPath (Join-Path $codex 'agents') -PathType Container) {
        @(Get-ChildItem -LiteralPath (Join-Path $codex 'agents') -Filter 'crew-*.toml' -File)
    } else { @() }
    if ($roles.Count -eq 0) { throw "No built Codex roles in '$codex'. Run scripts/build.ps1 first." }

    foreach ($folder in 'skills', 'crew') {
        if (-not (Test-Path -LiteralPath (Join-Path $codex $folder) -PathType Container)) {
            throw "No built '$folder' folder in '$codex'. Run scripts/build.ps1 first."
        }
    }

    $allFiles = { param($p) $true }
    $crewOnly = { param($p) $p -clike 'crew-*' }
    $tomlOnly = { param($p) $p -clike 'crew-*.toml' }

    $agentsRoot = Join-Path $codex 'agents'
    Sync-Files 'agents' $roles $agentsRoot (Join-Path $TargetHome '.codex/agents') $tomlOnly

    $skillsRoot = Join-Path $codex 'skills'
    $skills = @(Get-ChildItem -LiteralPath $skillsRoot -Recurse -File -Force)
    Sync-Files 'skills' $skills $skillsRoot (Join-Path $TargetHome '.agents/skills') $crewOnly

    $kitRoot = Join-Path $codex 'crew'
    $kit = @(Get-ChildItem -LiteralPath $kitRoot -Recurse -File -Force)
    Sync-Files 'kit' $kit $kitRoot (Join-Path $TargetHome '.crew') $allFiles
}

try {
    Invoke-Install
    $code = 0
} catch {
    [Console]::Error.WriteLine("install: $($_.Exception.Message)")
    $code = 1
}
exit $code

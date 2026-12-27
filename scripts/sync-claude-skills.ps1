<#
.SYNOPSIS
  Refresh .claude/skills from the canonical skills/ tree.

.DESCRIPTION
  skills/ is the source of truth. This script copies each SKILL.md into
  .claude/skills/<name>/SKILL.md and fails if any copy still differs.
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$skillsRoot = Join-Path $repoRoot 'skills'
$claudeRoot = Join-Path $repoRoot '.claude\skills'
$utf8 = New-Object System.Text.UTF8Encoding $false

function Get-SkillFiles {
  Get-ChildItem -Path $skillsRoot -Recurse -Filter SKILL.md |
    Where-Object { $_.FullName -notmatch '\\_templates\\' }
}

$copied = 0
foreach ($file in Get-SkillFiles) {
  $name = $file.Directory.Name
  $destDir = Join-Path $claudeRoot $name
  New-Item -ItemType Directory -Force -Path $destDir | Out-Null
  $text = [System.IO.File]::ReadAllText($file.FullName) -replace "`r`n", "`n" -replace "`r", "`n"
  if (-not $text.EndsWith("`n")) { $text += "`n" }
  [System.IO.File]::WriteAllText((Join-Path $destDir 'SKILL.md'), $text, $utf8)
  $copied++
  Write-Host "refreshed $name"

  $references = Join-Path $file.Directory.FullName 'references'
  if (Test-Path $references) {
    $destReferences = Join-Path $destDir 'references'
    New-Item -ItemType Directory -Force -Path $destReferences | Out-Null
    Get-ChildItem -Path $references -File | ForEach-Object {
      $refText = [System.IO.File]::ReadAllText($_.FullName) -replace "`r`n", "`n" -replace "`r", "`n"
      if (-not $refText.EndsWith("`n")) { $refText += "`n" }
      [System.IO.File]::WriteAllText((Join-Path $destReferences $_.Name), $refText, $utf8)
    }
    Write-Host "refreshed $name references"
  }
}

$drift = @()
foreach ($file in Get-SkillFiles) {
  $name = $file.Directory.Name
  $left = [System.IO.File]::ReadAllText($file.FullName) -replace "`r`n", "`n" -replace "`r", "`n"
  $right = [System.IO.File]::ReadAllText((Join-Path $claudeRoot "$name\SKILL.md")) -replace "`r`n", "`n" -replace "`r", "`n"
  if (-not $left.EndsWith("`n")) { $left += "`n" }
  if (-not $right.EndsWith("`n")) { $right += "`n" }
  if ($left -ne $right) { $drift += $name }
}

Write-Host "Copied $copied skills."
if ($drift.Count -gt 0) {
  Write-Host 'Drift remains:'
  $drift | ForEach-Object { Write-Host "  $_" }
  exit 1
}

Write-Host 'Canonical skills and Claude copies match.'
exit 0

<#
.SYNOPSIS
  Detects development stacks on this PC and reports or adds missing skill files.

.DESCRIPTION
  Scans common project folders for stack markers, compares them with
  skills/development/stack-catalog.yaml, and checks skills/development plus
  .claude/skills. Work stacks (.NET, React, PHP) are always required.
  Use -Apply to copy missing skills from skills/development/_templates.

.EXAMPLE
  powershell -File scripts/sync-stack-skills.ps1

.EXAMPLE
  powershell -File scripts/sync-stack-skills.ps1 -Apply
#>
[CmdletBinding()]
param(
  [string[]]$ScanRoot,
  [switch]$Apply
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$catalogPath = Join-Path $repoRoot 'skills\development\stack-catalog.yaml'
$skillsRoot = Join-Path $repoRoot 'skills\development'
$claudeSkillsRoot = Join-Path $repoRoot '.claude\skills'
$templateRoot = Join-Path $skillsRoot '_templates'

if (-not (Test-Path $catalogPath)) {
  throw "Missing catalog: $catalogPath"
}

function Get-DefaultScanRoots {
  $candidates = @(
    (Join-Path $env:USERPROFILE 'Desktop'),
    (Join-Path $env:USERPROFILE 'Documents'),
    (Join-Path $env:USERPROFILE 'source'),
    (Join-Path $env:USERPROFILE 'repos'),
    (Join-Path $env:USERPROFILE 'Projects'),
    (Join-Path $env:USERPROFILE 'dev')
  )
  return $candidates | Where-Object { Test-Path $_ }
}

function Test-IgnoredPath([string]$Path) {
  return $Path -match '\\(node_modules|vendor|bin|obj|\.git|dist|\.angular|packages)\\'
}

function Read-Catalog([string]$Path) {
  $stacks = [ordered]@{}
  $work = New-Object System.Collections.Generic.List[string]
  $section = ''
  $current = $null
  $listName = $null

  foreach ($raw in Get-Content -Path $Path) {
    $line = $raw.TrimEnd()
    if ($line -match '^\s*#' -or $line -match '^\s*$') { continue }

    if ($line -eq 'stacks:') { $section = 'stacks'; continue }
    if ($line -eq 'work_stacks:') { $section = 'work'; $current = $null; continue }

    if ($section -eq 'work' -and $line -match '^\s*-\s+(\S+)\s*$') {
      $work.Add($Matches[1])
      continue
    }

    if ($section -eq 'stacks' -and $line -match '^  ([A-Za-z0-9_-]+):\s*$') {
      $current = $Matches[1]
      $stacks[$current] = @{
        markers = New-Object System.Collections.Generic.List[string]
        skills  = New-Object System.Collections.Generic.List[string]
      }
      $listName = $null
      continue
    }

    if ($null -eq $current) { continue }

    if ($line -match '^\s+markers:\s*$') { $listName = 'markers'; continue }
    if ($line -match '^\s+skills:\s*$') { $listName = 'skills'; continue }
    if ($line -match '^\s+markers:\s*\[\]\s*$') { $listName = $null; continue }

    if ($listName -and $line -match '^\s+-\s+"?([^"]+)"?\s*$') {
      $stacks[$current][$listName].Add($Matches[1])
    }
  }

  return @{ Stacks = $stacks; Work = $work }
}

function Test-PackageJsonMarker([string]$File, [string]$Needle) {
  $text = Get-Content -Path $File -Raw
  return $text -match [regex]::Escape('"' + $Needle + '"')
}

function Find-StackHits($catalog, [string[]]$roots) {
  $hits = @{}
  foreach ($stackName in $catalog.Stacks.Keys) {
    $hits[$stackName] = New-Object System.Collections.Generic.List[string]
  }

  foreach ($root in $roots) {
    $files = Get-ChildItem -Path $root -Recurse -File -ErrorAction SilentlyContinue |
      Where-Object { -not (Test-IgnoredPath $_.FullName) }

    foreach ($file in $files) {
      foreach ($stackName in $catalog.Stacks.Keys) {
        foreach ($marker in $catalog.Stacks[$stackName].markers) {
          $matched = $false
          if ($marker -like 'package.json:*') {
            if ($file.Name -eq 'package.json') {
              $matched = Test-PackageJsonMarker $file.FullName ($marker.Substring(13))
            }
          } elseif ($marker.StartsWith('*.')) {
            $matched = $file.Name -like $marker
          } else {
            $matched = $file.Name -eq $marker
          }

          if ($matched -and -not $hits[$stackName].Contains($file.FullName)) {
            $hits[$stackName].Add($file.FullName)
          }
        }
      }
    }
  }

  return $hits
}

function Test-SkillPresent([string]$Name) {
  $canonical = Join-Path $skillsRoot "$Name\SKILL.md"
  $claude = Join-Path $claudeSkillsRoot "$Name\SKILL.md"
  return (Test-Path $canonical) -and (Test-Path $claude)
}

function Copy-SkillFromTemplate([string]$Name) {
  $template = Join-Path $templateRoot "$Name\SKILL.md"
  if (-not (Test-Path $template)) {
    return $false
  }

  $canonicalDir = Join-Path $skillsRoot $Name
  $claudeDir = Join-Path $claudeSkillsRoot $Name
  New-Item -ItemType Directory -Force -Path $canonicalDir, $claudeDir | Out-Null
  Copy-Item -Force $template (Join-Path $canonicalDir 'SKILL.md')
  Copy-Item -Force $template (Join-Path $claudeDir 'SKILL.md')
  return $true
}

$catalog = Read-Catalog $catalogPath
$roots = if ($ScanRoot -and $ScanRoot.Count -gt 0) { $ScanRoot } else { Get-DefaultScanRoots }
$hits = Find-StackHits $catalog $roots

$detected = New-Object System.Collections.Generic.List[string]
foreach ($stackName in $catalog.Stacks.Keys) {
  if ($stackName -eq 'shared') { continue }
  if ($hits[$stackName].Count -gt 0) { $detected.Add($stackName) }
}

$requiredStacks = New-Object System.Collections.Generic.List[string]
foreach ($stack in $catalog.Work) { if (-not $requiredStacks.Contains($stack)) { $requiredStacks.Add($stack) } }
foreach ($stack in $detected) { if (-not $requiredStacks.Contains($stack)) { $requiredStacks.Add($stack) } }
if (-not $requiredStacks.Contains('shared')) { $requiredStacks.Add('shared') }

$requiredSkills = New-Object System.Collections.Generic.List[string]
foreach ($stack in $requiredStacks) {
  foreach ($skill in $catalog.Stacks[$stack].skills) {
    if (-not $requiredSkills.Contains($skill)) { $requiredSkills.Add($skill) }
  }
}

Write-Host "Scan roots:"
$roots | ForEach-Object { Write-Host "  $_" }
Write-Host "Detected PC stacks: $($detected -join ', ')"
Write-Host "Required stacks: $($requiredStacks -join ', ')"

$missing = @()
foreach ($skill in $requiredSkills) {
  if (-not (Test-SkillPresent $skill)) { $missing += $skill }
}

if ($missing.Count -eq 0) {
  Write-Host 'No missing skill files.'
  exit 0
}

Write-Host 'Missing skills:'
$missing | ForEach-Object { Write-Host "  $_" }

if (-not $Apply) {
  Write-Host 'Re-run with -Apply to add missing skills from skills/development/_templates.'
  exit 1
}

$failed = @()
foreach ($skill in $missing) {
  if (Copy-SkillFromTemplate $skill) {
    Write-Host "Added $skill"
  } else {
    $failed += $skill
    Write-Host "No template for $skill"
  }
}

if ($failed.Count -gt 0) { exit 2 }
exit 0

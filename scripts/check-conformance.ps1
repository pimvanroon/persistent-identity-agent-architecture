<#
.SYNOPSIS
  Check protocol files without changing them.

.DESCRIPTION
  Verifies required identity files, mailbox envelope fields, and secret-like
  strings. Prints findings and exits 0 on pass, 1 on failure.
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$failures = New-Object System.Collections.Generic.List[string]
$notes = New-Object System.Collections.Generic.List[string]

function Add-Failure([string]$Message) { $failures.Add($Message) }
function Add-Note([string]$Message) { $notes.Add($Message) }

$requiredAgentFiles = @(
  'SOUL.md','PRINCIPLES.md','RESPONSIBILITIES.md','BOUNDARIES.md',
  'MEMORY.md','PLAN.md','PULSE.md'
)

$agentsRoot = Join-Path $repoRoot 'agents'
if (-not (Test-Path $agentsRoot)) {
  Add-Failure 'Missing agents/'
} else {
  $agents = Get-ChildItem -Path $agentsRoot -Directory
  if ($agents.Count -eq 0) { Add-Failure 'No agent folders found' }
  foreach ($agent in $agents) {
    foreach ($file in $requiredAgentFiles) {
      $path = Join-Path $agent.FullName $file
      if (-not (Test-Path $path) -or (Get-Item $path).Length -eq 0) {
        Add-Failure "$($agent.Name) missing or empty $file"
      }
    }
    $logs = Get-ChildItem -Path (Join-Path $agent.FullName 'LOG') -Filter '*.md' -ErrorAction SilentlyContinue
    if (-not $logs) { Add-Failure "$($agent.Name) has no LOG day file" }
    foreach ($dir in @('inbox','inbox\processed','outbox')) {
      if (-not (Test-Path (Join-Path $agent.FullName $dir))) {
        Add-Failure "$($agent.Name) missing $dir"
      }
    }
  }
}

$exampleRoot = Join-Path $repoRoot 'docs\examples'
Get-ChildItem -Path $exampleRoot -Filter '*.md' -ErrorAction SilentlyContinue |
  Where-Object { $_.Name -match 'task|result|report' } |
  ForEach-Object {
    $text = Get-Content -Path $_.FullName -Raw
    foreach ($field in @('id','from','to','status','created')) {
      if ($text -notmatch "(?m)\*\*$field\*\*") {
        Add-Failure "$($_.Name) missing envelope field $field"
      }
    }
  }

Get-ChildItem -Path $exampleRoot -Filter '*approval*.md' -ErrorAction SilentlyContinue |
  ForEach-Object {
    $text = Get-Content -Path $_.FullName -Raw
    if ($text -notmatch '(?m)\*\*id\*\*') { Add-Failure "$($_.Name) missing approval id" }
    if ($text -notmatch '(?m)\*\*decision\*\*') { Add-Failure "$($_.Name) missing approval decision" }
    if ($text -match '(?m)\*\*decision\*\*:\s*pending') {
      Add-Note "$($_.Name) has a pending human decision"
    }
  }

$secretPattern = '(?i)(api[_-]?key|password|secret|token|connectionstring)\s*[:=]\s*[''"][^''"]{8,}[''"]|-----BEGIN (?:RSA |OPENSSH |EC )?PRIVATE KEY-----|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|sk-[A-Za-z0-9]{20,}'
$scanRoots = @('agents','skills','docs','policy','scripts')
foreach ($relative in $scanRoots) {
  $root = Join-Path $repoRoot $relative
  if (-not (Test-Path $root)) { continue }
  Get-ChildItem -Path $root -Recurse -File -Include *.md,*.yaml,*.yml,*.ps1 |
    Where-Object { $_.FullName -notmatch '\\_templates\\' } |
    ForEach-Object {
      $text = Get-Content -Path $_.FullName -Raw -ErrorAction SilentlyContinue
      if ($text -and $text -match $secretPattern) {
        Add-Failure "Possible secret in $($_.FullName.Substring($repoRoot.Length + 1))"
      }
    }
}

$requiredDocs = @(
  'CLAUDE.md',
  'claude.tasks.yaml',
  'docs\backlog\protocol.tasks.yaml',
  'skills\identity\SKILL.md',
  'docs\specifications\CONFORMANCE.md'
)
foreach ($relative in $requiredDocs) {
  if (-not (Test-Path (Join-Path $repoRoot $relative))) {
    Add-Failure "Missing $relative"
  }
}

Write-Host 'Conformance check'
if ($notes.Count -gt 0) {
  Write-Host 'Notes:'
  $notes | ForEach-Object { Write-Host "  $_" }
}
if ($failures.Count -gt 0) {
  Write-Host 'Failures:'
  $failures | ForEach-Object { Write-Host "  $_" }
  exit 1
}

Write-Host 'Pass'
exit 0

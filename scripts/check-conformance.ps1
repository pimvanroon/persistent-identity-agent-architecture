<#
.SYNOPSIS
  Check protocol files without changing them.

.DESCRIPTION
  Verifies required identity files, every real mailbox file, task ids, review
  independence, the example files, and secret-like strings. Prints findings and exits 0 on pass, 1 on failure.
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$failures = New-Object System.Collections.Generic.List[string]
$notes = New-Object System.Collections.Generic.List[string]

. (Join-Path $PSScriptRoot 'protocol-rules.ps1')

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

# Real mailbox files, including processed ones.
$allMail = @(Get-AllMail $repoRoot)
$legacy = 0
foreach ($mail in $allMail) {
  $strict = [string]$mail.Fields['created'] -ge $script:StrictFrom
  if (-not $strict) { $legacy++ }
  foreach ($problem in @(Test-Mail $mail $allMail $strict)) {
    Add-Failure "$($mail.Path): $problem"
  }
  if ($mail.Fields['decision'] -eq 'pending') { Add-Note "$($mail.Path) has a pending human decision" }
}
if ($legacy -gt 0) {
  Add-Note "$legacy mailbox files predate $($script:StrictFrom): task id and review rules not applied"
}

$exampleRoot = Join-Path $repoRoot 'docs/examples'
Get-ChildItem -Path $exampleRoot -Filter '*.md' -ErrorAction SilentlyContinue |
  Where-Object { $_.Name -match 'task|result|report' } |
  ForEach-Object {
    $fields = Read-Envelope (Read-ProtocolText $_.FullName)
    foreach ($field in @('id','from','to','status','created')) {
      if (-not $fields[$field]) { Add-Failure "$($_.Name) missing envelope field $field" }
    }
  }

Get-ChildItem -Path $exampleRoot -Filter '*approval*.md' -ErrorAction SilentlyContinue |
  ForEach-Object {
    $fields = Read-Envelope (Read-ProtocolText $_.FullName)
    if (-not $fields['id']) { Add-Failure "$($_.Name) missing approval id" }
    if (-not $fields['decision']) { Add-Failure "$($_.Name) missing approval decision" }
    if ($fields['decision'] -eq 'pending') { Add-Note "$($_.Name) has a pending human decision" }
  }

# Secrets: protocol folders plus Markdown and YAML in the repository root.
$scanFiles = @(Get-ChildItem -Path $repoRoot -File | Where-Object { $_.Extension -match '^\.(md|ya?ml)$' })
foreach ($relative in @('agents','skills','docs','policy','scripts','.claude')) {
  $root = Join-Path $repoRoot $relative
  if (-not (Test-Path $root)) { continue }
  $scanFiles += @(Get-ChildItem -Path $root -Recurse -File |
    Where-Object { $_.Extension -match '^\.(md|ya?ml|ps1|json)$' })
}
foreach ($file in $scanFiles) {
  if (Test-SecretText (Read-ProtocolText $file.FullName)) {
    Add-Failure "Possible secret in $($file.FullName.Substring($repoRoot.Length + 1))"
  }
}

$requiredDocs = @(
  'CLAUDE.md',
  'claude.tasks.yaml',
  'skills\identity\SKILL.md',
  'docs\specifications\CONFORMANCE.md',
  'scripts\protocol-rules.ps1',
  '.claude\settings.json',
  '.claude\hooks\protocol-guard.ps1'
)
foreach ($relative in $requiredDocs) {
  if (-not (Test-Path (Join-Path $repoRoot $relative))) {
    Add-Failure "Missing $relative"
  }
}

# A repository that only installs the protocol has no protocol backlog.
if (-not (Test-Path (Join-Path $repoRoot 'docs\backlog\protocol.tasks.yaml'))) {
  Add-Note 'No protocol backlog (optional)'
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

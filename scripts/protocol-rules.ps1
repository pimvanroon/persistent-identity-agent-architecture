<#
.SYNOPSIS
  Shared protocol rules for the conformance check and the Claude Code guard.

.DESCRIPTION
  Dot-source this file. It defines functions only and changes nothing.
  Used by scripts/check-conformance.ps1 and .claude/hooks/protocol-guard.ps1,
  so both apply the same envelope, task id, review and secret rules.
#>

# Mail created before this date predates the task id and review rules.
# The conformance check still validates its envelope. The guard ignores this date.
$script:StrictFrom = '2026-12-29'

$script:TaskIdPattern = '^\d{4}-\d{2}-\d{2}-[a-z0-9]+(-[a-z0-9]+)*-[A-Z]+\d+(-\d+)*$'
$script:RequestIdPattern = '^\d{4}-\d{2}-\d{2}-[a-z0-9]+(-[a-z0-9]+)*$'

$script:SecretPatterns = @(
  '-----BEGIN (?:[A-Z]+ )*PRIVATE KEY-----',
  '\bgh[pousr]_[A-Za-z0-9]{20,}',
  '\bgithub_pat_[A-Za-z0-9_]{20,}',
  '\bsk-[A-Za-z0-9_-]{20,}',
  '\b(?:AKIA|ASIA)[A-Z0-9]{16}\b',
  '\bxox[abprs]-[A-Za-z0-9-]{10,}',
  '\beyJ[A-Za-z0-9_-]{10,}\.eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}'
)
$script:SecretKey = '(?i)(?:api[_-]?key|access[_-]?key|account[_-]?key|password|passwd|pwd|wachtwoord|secret|token|connection[_-]?string)'

function Test-PlaceholderValue([string]$Value) {
  return $Value -match '^(?:[<\[{$%(]|\*{3}|\.{3}|x{4})' -or
    $Value -match '(?i)^(?:your|example|placeholder|changeme|redacted|process\.env|env[:.])'
}

# True when the text contains a value that looks like a credential.
function Test-SecretText([string]$Text) {
  if (-not $Text) { return $false }
  foreach ($pattern in $script:SecretPatterns) {
    if ($Text -cmatch $pattern) { return $true }
  }

  $lead = $script:SecretKey + '["''`*]*[ \t]*[:=][ \t*]*'
  foreach ($match in [regex]::Matches($Text, $lead + '(["''`])([^"''`\r\n]{8,})\1')) {
    if (-not (Test-PlaceholderValue $match.Groups[2].Value)) { return $true }
  }
  # Unquoted values need a letter plus a digit or symbol, so prose does not match.
  foreach ($match in [regex]::Matches($Text, $lead + '([^\s"''`;,]{8,})')) {
    $value = $match.Groups[1].Value
    if ((Test-PlaceholderValue $value) -or $value -match '^[\w./\\-]+\.(?:md|ya?ml|json|ps1|cs|ts|tsx|php)$') { continue }
    if ($value -match '[A-Za-z]' -and $value -match '[0-9!@#$%^&+?]') { return $true }
  }
  return $false
}

function Read-ProtocolText([string]$Path) {
  return [System.IO.File]::ReadAllText($Path)
}

# Reads "- **field**: value" lines above the first "## " heading.
function Read-Envelope([string]$Text) {
  $fields = @{}
  foreach ($line in ($Text -split "\r?\n")) {
    if ($line -match '^##\s') { break }
    if ($line -match '^\s*-\s+\*\*([A-Za-z-]+)\*\*:\s*(.*?)\s*$') {
      $name = $Matches[1].ToLowerInvariant()
      if (-not $fields.ContainsKey($name)) { $fields[$name] = $Matches[2] }
    }
  }
  return $fields
}

# Splits agents/<agent>/<box>/... Returns $null for paths that are not mail.
function Get-MailLocation([string]$RelativePath) {
  $path = $RelativePath -replace '\\', '/'
  if ($path -match '^agents/([^/]+)/inbox/(?:processed/(?:[^/]+/)?)?([^/]+\.md)$') {
    return @{ Agent = $Matches[1]; Box = 'inbox'; Name = $Matches[2] }
  }
  if ($path -match '^agents/([^/]+)/outbox/([^/]+\.md)$') {
    return @{ Agent = $Matches[1]; Box = 'outbox'; Name = $Matches[2] }
  }
  return $null
}

# True for a path, relative to its repository root, that holds tests in a .NET,
# React, Angular or PHP repository. Test runner configuration does not count.
function Test-TestPath([string]$RelativePath) {
  $path = $RelativePath -replace '\\', '/'
  if ($path -match '(?i)(?:^|/)(?:node_modules|vendor|bin|obj|\.git|\.github)/') { return $false }
  $folder = '(?:__tests__|__mocks__|spec|e2e|cypress|(?:[\w.-]+\.)?(?:Unit|Integration|Functional|Architecture|Acceptance|EndToEnd|E2E)?Tests?)'
  return $path -match "(?i)(?:^|/)$folder/" -or $path -match '(?i)[^/]\.(?:test|spec)\.[cm]?[jt]sx?$'
}

# Returns '' when the reviewer may run this shell command, otherwise the reason.
# Allowed: one read-only git command, or filing its own inbox task.
function Test-ReviewerCommand([string]$Command, [string]$Root) {
  $text = $Command.Trim()
  if ($text -match '[\r\n;&|<>$`(){}]') {
    return 'use one plain command, without chaining, redirection, variables or substitution'
  }

  if ($text -cmatch '^git(?: --no-pager)?(?: -C (?:"[^"]+"|''[^'']+''|[^\s"''-]\S*))?(?: --no-pager)? (?:diff|log|show|status|ls-files|rev-parse)(?: |$)') {
    # Quotes and escapes disappear in the shell, so options are checked without them.
    $bare = $text -replace '["''\\\u2018-\u201F]', ''
    if ($bare -match '(?:^|\s)--(?:ou|ext|textc)') { return 'this git option can write a file or start a program' }
    return ''
  }

  $path = ($text -replace '\\', '/') -replace '["'']', ''
  $prefix = [regex]::Escape(($Root -replace '\\', '/').TrimEnd('/') + '/')
  $inbox = "(?:\./|$prefix)?agents/reviewer/inbox/"
  $day = $inbox + 'processed/\d{4}-\d{2}-\d{2}'
  $task = '[A-Za-z0-9][A-Za-z0-9._-]*\.md'
  if ($path -match "(?i)^mkdir (?:-p )?$day/?$" -or
      $path -match "(?i)^New-Item (?:-ItemType Directory |-Force |-Path )*$day/?(?: -ItemType Directory| -Force)*$" -or
      $path -match "(?i)^(?:git mv|mv|Move-Item)(?: -Path| -LiteralPath)? $inbox$task(?: -Destination)? $day/(?:$task)?$") {
    return ''
  }
  return 'only git diff, log, show, status, ls-files and rev-parse are allowed, plus moving your own inbox task to processed'
}

# Every mailbox file in the workspace, with its parsed envelope.
function Get-AllMail([string]$RepoRoot) {
  $agentsRoot = Join-Path $RepoRoot 'agents'
  if (-not (Test-Path -LiteralPath $agentsRoot)) { return }
  $prefix = (Get-Item -LiteralPath $RepoRoot).FullName.TrimEnd('\', '/').Length + 1
  foreach ($file in Get-ChildItem -LiteralPath $agentsRoot -Recurse -File -Filter '*.md') {
    $relative = $file.FullName.Substring($prefix) -replace '\\', '/'
    $location = Get-MailLocation $relative
    if ($null -eq $location) { continue }
    $text = Read-ProtocolText $file.FullName
    [pscustomobject]@{
      Path = $relative; Agent = $location.Agent; Box = $location.Box
      Name = $location.Name; Text = $text; Fields = (Read-Envelope $text)
    }
  }
}

function New-Mail([string]$RelativePath, [string]$Text) {
  $location = Get-MailLocation $RelativePath
  if ($null -eq $location) { return $null }
  return [pscustomobject]@{
    Path = ($RelativePath -replace '\\', '/'); Agent = $location.Agent; Box = $location.Box
    Name = $location.Name; Text = $Text; Fields = (Read-Envelope $Text)
  }
}

# Checks one mailbox file against the rules and the rest of the mail.
# Writes one string per problem.
function Test-Mail($Mail, $AllMail, [bool]$Strict) {
  $f = $Mail.Fields
  $isApproval = $Mail.Box -eq 'outbox' -and $Mail.Text -match '^\s*#\s+Approval\b'

  if ($isApproval) {
    foreach ($name in @('id', 'requested-action', 'requester', 'risk', 'decision', 'human-decision')) {
      if (-not $f[$name]) { "missing approval field $name" }
    }
    if ($f['decision'] -and $f['decision'] -notmatch '^(pending|approved|rejected)$') {
      "approval decision must be pending, approved or rejected"
    }
    return
  }

  $missing = @('id', 'from', 'to', 'status', 'created') | Where-Object { -not $f[$_] }
  if ($missing) {
    "missing envelope field $($missing -join ', ')"
    return
  }

  if ($f['created'] -notmatch '^\d{4}-\d{2}-\d{2}$') { "created must be YYYY-MM-DD" }

  if ($Mail.Box -eq 'inbox') {
    if ($f['to'] -ne $Mail.Agent) { "to is '$($f['to'])' but the file is in the inbox of $($Mail.Agent)" }
    if ($f['status'] -ne 'pending') { "inbox status must be pending" }
    if ($f['approval'] -notmatch '^(not-required|pending|approved|rejected)$') {
      "approval must be not-required, pending, approved or rejected"
    }

    $clash = @($AllMail | Where-Object {
      $_.Box -eq 'inbox' -and $_.Path -ne $Mail.Path -and $_.Fields['id'] -eq $f['id'] -and
      ($_.Name -ne $Mail.Name -or $_.Agent -ne $Mail.Agent)
    })
    if ($clash.Count -gt 0) { "task id $($f['id']) is already used by $($clash[0].Path)" }
  } else {
    if ($f['from'] -ne $Mail.Agent) { "from is '$($f['from'])' but the file is in the outbox of $($Mail.Agent)" }
    if ($f['status'] -notmatch '^(completed|blocked|needs-approval)$') {
      "result status must be completed, blocked or needs-approval"
    }

    $task = @($AllMail | Where-Object {
      $_.Box -eq 'inbox' -and $_.Agent -eq $Mail.Agent -and $_.Fields['id'] -eq $f['id']
    })
    if ($f['status'] -eq 'completed' -and $task.Count -gt 0 -and $task[0].Fields['approval'] -match '^(pending|rejected)$') {
      $decided = @($AllMail | Where-Object {
        $_.Text -match '^\s*#\s+Approval\b' -and $_.Fields['id'] -eq $f['id'] -and $_.Fields['decision'] -eq 'approved'
      })
      if ($decided.Count -eq 0) { "completed while approval is $($task[0].Fields['approval'])" }
    }

    # A verdict belongs to a finished test or review, not to one that stopped early.
    if ($Strict) {
      $judges = $Mail.Agent -match '^(tester|reviewer)$' -or ($task.Count -gt 0 -and $task[0].Fields['kind'] -eq 'review')
      if ($f['status'] -eq 'completed') {
        if ($judges -and $f['verdict'] -notmatch '^(pass|changes-needed)$') {
          "a completed test or review result needs verdict pass or changes-needed"
        }
      } elseif ($f['verdict']) {
        "verdict is only for a completed result, and status is $($f['status'])"
      }
    }
  }

  if (-not $Strict) { return }

  $toHuman = $Mail.Box -eq 'outbox' -and $f['to'] -eq 'human'
  if ($f['id'] -cnotmatch $script:TaskIdPattern -and -not ($toHuman -and $f['id'] -cmatch $script:RequestIdPattern)) {
    "id '$($f['id'])' must be <request id>-<task id>, such as 2026-12-29-add-export-T001"
  }

  if ($Mail.Box -ne 'inbox') { return }

  if ($f['kind'] -notmatch '^(work|review)$') {
    "kind must be work or review"
  } elseif ($Mail.Agent -eq 'reviewer' -and $f['kind'] -ne 'review') {
    "reviewer only takes tasks with kind review"
  } elseif ($f['kind'] -eq 'review') {
    $reviewed = @("$($f['reviews'])" -split '[,\s]+' | Where-Object { $_ })
    if ($reviewed.Count -eq 0) { "a review must name every reviewed task id in reviews" }
    foreach ($id in $reviewed) {
      $source = @($AllMail | Where-Object { $_.Box -eq 'inbox' -and $_.Fields['id'] -eq $id })
      if ($source.Count -eq 0) { "reviews names unknown task $id" }
      foreach ($item in $source) {
        if ($item.Agent -eq $Mail.Agent) {
          "$($Mail.Agent) did $id and cannot review it. Pick an agent that did none of the reviewed tasks, or ask the human"
        }
      }
    }
  }
}

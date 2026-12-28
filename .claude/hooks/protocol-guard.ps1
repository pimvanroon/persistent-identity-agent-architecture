<#
.SYNOPSIS
  PreToolUse guard for the identity protocol.

.DESCRIPTION
  Denies: secrets in protocol files, invalid mailbox files, and a specialist
  subagent writing in another agent's folder.
  Asks the human: recording an approval, reading or changing another agent's
  private memory, and shell commands that name protected files or private memory.
  See docs/specifications/ENFORCEMENT.md for what this does not cover.
#>
$ErrorActionPreference = 'Stop'

function Write-Decision([string]$Decision, [string]$Reason) {
  @{ hookSpecificOutput = @{
      hookEventName = 'PreToolUse'
      permissionDecision = $Decision
      permissionDecisionReason = "Protocol guard: $Reason"
  } } | ConvertTo-Json -Depth 4 -Compress
  exit 0
}

try {
  $root = (Get-Item -LiteralPath (Join-Path $PSScriptRoot '..\..')).FullName.TrimEnd('\', '/')
  . (Join-Path $root 'scripts/protocol-rules.ps1')

  $reader = New-Object System.IO.StreamReader([Console]::OpenStandardInput(), (New-Object System.Text.UTF8Encoding $false))
  $call = $reader.ReadToEnd() | ConvertFrom-Json
  $tool = [string]$call.tool_name
  $toolInput = $call.tool_input

  if ($tool -eq 'Bash' -or $tool -eq 'PowerShell') {
    $command = ([string]$toolInput.command) -replace '\\', '/'
    if ($command -match '(?i)agents/[^\s"'']*?/MEMORY(?:\.md|/)') {
      Write-Decision 'ask' 'this command names private agent memory.'
    }
    if ($command -match '(?i)(?:SOUL|PRINCIPLES|RESPONSIBILITIES|BOUNDARIES|PULSE)\.md|\.claude/(?:settings|hooks|agents)|protocol-rules\.ps1|WORKSPACE_POLICY\.md' -and
        $command -notmatch '^\s*(?:cat|head|tail|ls|dir|type|Get-Content|git (?:diff|log|show|status))\b[^|;&>]*$') {
      Write-Decision 'ask' 'this command names a protected protocol file.'
    }
    exit 0
  }

  $path = [string]$toolInput.file_path
  if (-not $path) { $path = [string]$toolInput.path }
  if (-not $path) { exit 0 }
  if (-not [System.IO.Path]::IsPathRooted($path)) { $path = Join-Path ([string]$call.cwd) $path }
  $path = [System.IO.Path]::GetFullPath($path)
  if (-not $path.StartsWith($root + [System.IO.Path]::DirectorySeparatorChar, [System.StringComparison]::OrdinalIgnoreCase)) { exit 0 }
  $relative = $path.Substring($root.Length + 1) -replace '\\', '/'

  $writes = $tool -eq 'Write' -or $tool -eq 'Edit'
  $owner = ''
  if ($relative -match '^agents/([^/]+)/') { $owner = $Matches[1] }
  $agentType = [string]$call.agent_type
  $isFleetSubagent = $agentType -and (Test-Path -LiteralPath (Join-Path $root "agents/$agentType/SOUL.md"))

  if ($writes) {
    $newText = [string]$toolInput.content
    if ($tool -eq 'Edit') { $newText = [string]$toolInput.new_string }

    if ($relative -match '^(?:agents|skills|docs|policy|scripts|\.claude)/' -or $relative -match '^[^/]+\.(?:md|ya?ml)$') {
      if (Test-SecretText $newText) {
        Write-Decision 'deny' "the text for $relative looks like it contains a secret. Record only that a secret was present."
      }
    }

    if ($isFleetSubagent -and $owner -and $owner -ne $agentType -and $relative -notmatch '^agents/[^/]+/inbox/') {
      Write-Decision 'deny' "$agentType may not write in agents/$owner/. Use its inbox."
    }

    if ($tool -eq 'Write') {
      $mail = New-Mail $relative $newText
      if ($null -ne $mail) {
        $problems = @(Test-Mail $mail @(Get-AllMail $root) $true)
        if ($problems.Count -gt 0) {
          Write-Decision 'deny' "$relative is not a valid mailbox file: $($problems -join '; '). See skills/identity/references/mailbox-envelope.md."
        }
      }
    }
  }

  # An approval is the human's word, so the human confirms the record itself.
  if ($writes -and $owner -and $newText -match '(?im)^\s*-\s+\*\*(?:decision|approval)\*\*:\s*approved\s*$') {
    Write-Decision 'ask' "$relative records a human approval. Confirm only if you gave it."
  }

  # Private memory. A fleet subagent is its own type. Any other session belongs
  # to the first agent whose memory it opens; a second agent needs the human.
  if ($relative -match '^agents/[^/]+/MEMORY(?:\.md$|/|$)' -and (Test-Path -LiteralPath $path)) {
    $active = $agentType
    if (-not $isFleetSubagent) {
      $key = ("$($call.session_id)-$($call.agent_id)") -replace '[^A-Za-z0-9-]', ''
      $claimDir = Join-Path ([System.IO.Path]::GetTempPath()) 'claude-protocol-guard'
      $claim = Join-Path $claimDir $key
      if (Test-Path -LiteralPath $claim) {
        $active = [System.IO.File]::ReadAllText($claim).Trim()
      } else {
        [void][System.IO.Directory]::CreateDirectory($claimDir)
        [System.IO.File]::WriteAllText($claim, $owner)
        $active = $owner
      }
    }
    if ($active -ne $owner) {
      Write-Decision 'ask' "$active wants to open the private memory of $owner ($relative)."
    }
  }
  exit 0
} catch {
  Write-Decision 'ask' "the guard failed and could not check this call: $($_.Exception.Message)"
}

# Enforcement

`SOUL.md`, `BOUNDARIES.md` and prompts describe intent. The controls below act on a session whether or not the agent follows the prompts. They cover the common mistakes. They are not a security boundary.

## What runs

| Rule | Control | Effect |
| --- | --- | --- |
| Protected identity files, `CLAUDE.md`, `policy/` and the controls themselves change only with approval | `permissions.ask` in `.claude/settings.json` | The human gets a prompt |
| Push, hard reset and clean need approval | `permissions.ask` | The human gets a prompt |
| No secrets in protocol files | `.claude/hooks/protocol-guard.ps1` | The write is denied |
| Mailbox files are valid, task ids are unique, reviews are independent | `.claude/hooks/protocol-guard.ps1` | The write is denied, with the reason |
| A specialist subagent writes only in its own folder and in inboxes | `.claude/hooks/protocol-guard.ps1` | The write is denied |
| An approval record in `agents/` that says `approved` comes from the human | `.claude/hooks/protocol-guard.ps1` | The human gets a prompt |
| Private memory stays with its owner | `.claude/hooks/protocol-guard.ps1` | The human gets a prompt |

A session that is not a specialist subagent belongs to the first agent whose memory it opens. Opening another agent's memory in that session asks the human.

`scripts/check-conformance.ps1` applies the same mailbox and secret rules to the files on disk. Both use `scripts/protocol-rules.ps1`.

## What it does not cover

- A shell command or script that changes files without naming a protected path. The conformance check finds invalid mail and secrets afterwards.
- A broad search over `agents/` that returns lines from private memory.
- An edit of an existing mailbox file. Only the conformance check validates the result.
- Secrets without a recognizable key or format.
- Product, architecture and other consequential decisions that are not a file change. These still depend on the approval protocol.
- A session outside Claude Code, a session started in another folder, or a permission mode that skips prompts.
- A computer without `powershell.exe`. The guard does not run there. The permission rules still do.

## Turning it on

Claude Code reads `.claude/settings.json` at the start of a session. Start a new session after a change, and check with `/hooks` and `/permissions`.

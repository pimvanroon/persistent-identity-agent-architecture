# Enforcement

`SOUL.md`, `BOUNDARIES.md` and prompts describe intent. The controls below act on a session whether or not the agent follows the prompts. They cover the common mistakes. They are not a security boundary.

## What runs

| Rule | Control | Effect |
| --- | --- | --- |
| Protected identity files, `CLAUDE.md`, `policy/` including `WORKSPACE_MODE.yaml`, and the controls themselves change only with approval | `permissions.ask` in `.claude/settings.json` | The human gets a prompt |
| A shell command that names a protected identity file, `WORKSPACE_POLICY.md`, `protocol-rules.ps1`, the controls in `.claude/` or private memory needs approval, often also when it only reads | `.claude/hooks/protocol-guard.ps1` | The human gets a prompt |
| A shell command that may change `CLAUDE.md`, a file in `policy/` or `scripts/check-conformance.ps1` needs approval. Plain reading, `git add`, `git commit` and running the check do not | `.claude/hooks/protocol-guard.ps1` | The human gets a prompt |
| Push, hard reset and clean need approval | `permissions.ask`, and `.claude/hooks/protocol-guard.ps1` for forms such as `git -C <folder> push` | The human gets a prompt |
| No secrets in protocol files | `.claude/hooks/protocol-guard.ps1` | The write is denied |
| Mailbox files are valid, task ids are unique, reviews are independent | `.claude/hooks/protocol-guard.ps1` | The write is denied, with the reason |
| The reviewer takes only reviews, and a completed test or review has a verdict | `.claude/hooks/protocol-guard.ps1` | The write is denied, with the reason |
| The `reviewer` subagent writes only in `agents/reviewer/`, also outside the workspace, and its shell runs only read-only git commands and the move of its own inbox task | `.claude/hooks/protocol-guard.ps1` | The call is denied |
| The `tester` subagent writes only in `agents/tester/` and in test folders and test files of a git repository | `.claude/hooks/protocol-guard.ps1` | The write is denied |
| The `documenter` subagent writes only in `README.md`, `docs/` and `agents/documenter/` | `.claude/hooks/protocol-guard.ps1` | The write is denied |
| `reviewer` and `tester` have no MCP, notebook or subagent tools | `tools` in `.claude/agents/` | The tool is not available |
| Inside `agents/`, a specialist subagent writes only in its own folder and in inboxes | `.claude/hooks/protocol-guard.ps1` | The write is denied |
| An approval record in `agents/` that says `approved` comes from the human | `.claude/hooks/protocol-guard.ps1` | The human gets a prompt |
| Private memory stays with its owner | `.claude/hooks/protocol-guard.ps1` | The human gets a prompt |

## When it asks

According to the Claude Code documentation, read on 2026-12-28, a prompt from a `permissions.ask` rule or from the guard goes to the human, also in auto mode. The auto mode classifier does not answer it. A run without anyone to ask, such as `claude -p`, denies the call.

- Agents read identity files with the Read tool, because a shell command that names them asks each time.
- A less common read of the other protected files can ask without need, such as copying `CLAUDE.md` to another folder.
- Claude cannot see the prompt or who answered it. Only the human can confirm that it appeared.
- One approval covers the whole command. A script that copies many files gives one prompt, which names the command and not each protected file. Read the command, and check the result with `git diff`.
- Approval of a prompt is not an approval record. Consequential changes still need one in `LOG/` or an outbox.

A session that is not a specialist subagent belongs to the first agent whose memory it opens. Opening another agent's memory in that session asks the human.

`scripts/check-conformance.ps1` applies the same mailbox and secret rules to the files on disk. Both use `scripts/protocol-rules.ps1`. The guard applies the task id, review and verdict rules to all new mail. The check applies them to mail created from 2026-12-29.

## What it does not cover

- A shell command or script that changes files without naming a protected path, such as a wildcard, a whole parent folder or a path built in a variable. The conformance check finds invalid mail and secrets afterwards.
- Push, hard reset and clean through a git alias, a script or another program.
- The tester's shell. It needs one to run tests, so a command, script or test can still change product code. The reviewer checks the diff.
- The reviewer and tester limits in a session that only activates the identity. They apply to the subagents, and to a session started with `claude --agent reviewer`.
- Test folders are recognized by name, such as `tests/`, `__tests__/`, `Shop.Tests/` or `cart.test.ts`. Product code in a folder with such a name is not protected. Test runner configuration outside such a folder is.
- The order of the flow. The guard does not check that a test or review took place, or that `reviews` names every task.
- A broad search over `agents/` that returns lines from private memory.
- An edit of an existing mailbox file. Only the conformance check validates the result.
- Secrets without a recognizable key or format.
- Product, architecture and other consequential decisions that are not a file change. These still depend on the approval protocol.
- A session outside Claude Code, a session started in another folder, or a permission mode that skips prompts.
- A computer without `powershell.exe`. The guard does not run there. The permission rules still do.

## Turning it on

The guard has its own list of protected files. When you add an `Edit` rule to `permissions.ask`, add the file to the guard too. Otherwise a shell command can still change it without a prompt.

Claude Code reads `.claude/settings.json` at the start of a session. Start a new session after a change, and check with `/hooks` and `/permissions`.

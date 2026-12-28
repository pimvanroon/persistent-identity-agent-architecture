# Set up this architecture in a new repository

Use this guide to install Persistent Identity Agent Architecture in a new repository, or to add it to an existing application repository.

The source of truth is this protocol workspace. Copy the protocol files. Do not copy this workspace's agent memory, logs or protocol backlog into the new repository.

## What you need

- Git
- Claude Code, or another Claude runtime that can read `CLAUDE.md` and `.claude/skills/`
- A copy of this protocol workspace
- Windows PowerShell (`powershell.exe`) for the guard hook and the scripts. Without it the guard does not run

## 1. Create or open the target repository

For a new repository:

```bash
mkdir my-project
cd my-project
git init
```

Create the target outside this workspace's `docs/` tree. Copying `docs/` into a nested folder inside this repository recopies the trial into itself.

For an existing .NET, React, Angular or PHP repository, open that repository root. Keep its application files. Add the protocol files beside them.

## 2. Copy the protocol files

From this protocol workspace, copy these paths into the target repository root:

| Path | Why |
| --- | --- |
| `CLAUDE.md` | Loads the identity protocol at the start of every Claude session |
| `skills/` | Canonical identity, intake, detection, coordinator and development skills |
| `.claude/` | Claude Code project skills, permission rules, the protocol guard hook and the specialist subagents |
| `policy/` | Workspace governance |
| `docs/` | Architecture, specifications, examples and setup docs |
| `scripts/` | Skill refresh, stack scan and conformance check |
| `.gitignore` | Keeps secrets and local files out of git |
| `.gitattributes` | Keeps Markdown and YAML line endings stable |

Example, from the target repository, with this protocol workspace as the source:

```bash
cp -R "/path/to/Persistent Identity Agent Architecture/CLAUDE.md" .
cp -R "/path/to/Persistent Identity Agent Architecture/skills" .
cp -R "/path/to/Persistent Identity Agent Architecture/.claude" .
cp -R "/path/to/Persistent Identity Agent Architecture/policy" .
cp -R "/path/to/Persistent Identity Agent Architecture/docs" .
cp -R "/path/to/Persistent Identity Agent Architecture/scripts" .
cp "/path/to/Persistent Identity Agent Architecture/.gitignore" .
cp "/path/to/Persistent Identity Agent Architecture/.gitattributes" .
```

On Windows PowerShell:

```powershell
$src = "C:\path\to\persistent-identity-agent-architecture"
Copy-Item "$src\CLAUDE.md" .
Copy-Item "$src\skills" . -Recurse
Copy-Item "$src\.claude" . -Recurse
Copy-Item "$src\policy" . -Recurse
Copy-Item "$src\docs" . -Recurse
Copy-Item "$src\scripts" . -Recurse
Copy-Item "$src\.gitignore" .
Copy-Item "$src\.gitattributes" .
```

If the target repository already has a `.gitignore`, merge the secret and OS rules. Do not overwrite application ignore rules.

If the target repository already has a `.claude/settings.json`, merge the `permissions.ask` and `hooks` entries. Do not overwrite the file.

## 3. Leave this workspace's private state behind

Do not copy:

- `agents/` from this workspace
- `claude.tasks.yaml` from this workspace
- `docs/backlog/protocol.tasks.yaml` from this workspace
- any `.env`, key, token or local secret file

This workspace's agents, memory and logs belong to this protocol project. The new repository births its own fleet. After copying `docs/`, delete `docs/backlog/protocol.tasks.yaml` if it came from this workspace. The new repository does not need a protocol backlog, and the conformance check passes without one.

Clear the checkboxes and the live run results in `docs/specifications/CONFORMANCE.md`. They describe this workspace, not the new repository.

## 4. Add the protocol README section

If the target repository has no README, copy `README.md` and rewrite the title and purpose for that project.

If it already has a README, add a short section that points to:

- `README.md` for the usage order, rewritten for that project if needed
- `CLAUDE.md`
- `docs/development/GETTING_STARTED.md`
- `docs/development/SETUP_NEW_REPOSITORY.md`

Keep the application README content. Add the protocol; do not replace the product docs.

## 5. Create a fresh tasks file

Copy the template and rewrite it for the new repository:

```bash
cp docs/examples/claude.tasks.template.yaml claude.tasks.yaml
```

Then, in Claude, convert the first story, pictures and notes into that file. Follow `skills/task-intake/SKILL.md`.

## 6. Birth the fleet

Open the target repository in Claude.

Birth the coordinator first:

```
Create a new coordinator using your identity skill. You are responsible for fleet coherence in this repository.
```

Follow `skills/identity/references/genesis.md` and `skills/identity/references/coordinator-genesis.md`. Wait for the human to choose the name.

Then birth the specialists the repository needs. The core fleet is:

| Agent | Domain |
| --- | --- |
| `architect` | Architecture and design |
| `developer` | Implementation |
| `security` | Security review and boundaries |
| `tester` | Unit, integration and end-to-end tests against the acceptance criteria |
| `reviewer` | Independent, read-only review |
| `documenter` | Human-facing documentation |

Keep the names `tester`, `reviewer` and `documenter`. The guard and the mail rules recognize these agents by name.

Each new agent needs the full identity folder:

- `SOUL.md`, `PRINCIPLES.md`, `RESPONSIBILITIES.md`, `BOUNDARIES.md`
- `MEMORY.md`, `PLAN.md`, `PULSE.md`
- `LOG/YYYY-MM-DD.md`
- `inbox/`, `inbox/processed/`, `outbox/`

Each specialist also needs a subagent file `.claude/agents/[name].md`. Files for `architect`, `developer`, `security`, `tester`, `reviewer` and `documenter` came with the copy. Rename, add or remove files so they match the agents you birth.

Update coordinator `MEMORY.md` with the fleet table for this repository.

## 7. Confirm Claude can load the protocol

In the target repository, start a Claude session and check:

1. `CLAUDE.md` is loaded
2. `skills/identity/SKILL.md` is available
3. `.claude/skills/` contains `identity`, `task-intake`, `agent-detect` and `coordinator`
4. `scripts/sync-claude-skills.ps1` has refreshed those copies from `skills/`
5. `/hooks` and `/permissions` show the rules from `docs/specifications/ENFORCEMENT.md`
6. If the repository is .NET, React, Angular or PHP, `.claude/skills/` also contains the matching development skills

## 8. Run the first request

Follow the usage order in `README.md`:

1. Convert the story, pictures and notes into `claude.tasks.yaml`
2. Open the repository so `CLAUDE.md` loads the identity protocol
3. Detect or name the agent, then confirm unless that role is `yolo`
4. Activate the confirmed identity
5. Execute the open tasks. Application code goes from `developer` to `tester` to `reviewer` until the last required verdict is `pass`
6. Load development skills when the work is application code
7. Wait for human approval when the decision is consequential
8. Inscribe `LOG/` and `MEMORY.md`, then remove each completed task from the tasks file
9. Run Pulse or Dream only when the human grants it
10. Review with `scripts/check-conformance.ps1` and `docs/specifications/CONFORMANCE.md`

See `docs/development/GETTING_STARTED.md`.

## 9. Review the installation

Run `scripts/check-conformance.ps1`, then use `docs/specifications/CONFORMANCE.md`. The check fails until the fleet exists.

Also check:

- [ ] Protocol files are present at the repository root
- [ ] This workspace's `agents/`, `claude.tasks.yaml` and `docs/backlog/protocol.tasks.yaml` were not copied
- [ ] Coordinator and the needed specialists exist in the new repository
- [ ] Every specialist has a subagent file, and `.claude/agents/` names no agent that was not born
- [ ] `claude.tasks.yaml` describes this repository's work
- [ ] No secrets are present in identity, memory, logs, mailbox, tasks or skills
- [ ] Claude loads `CLAUDE.md` in the new repository

## Existing application repositories

For a .NET, React, Angular or PHP repository:

1. Keep the application source, tests and lockfiles
2. Add the protocol files from step 2
3. Birth the fleet
4. After activation, load `skills/development/stack-detect/SKILL.md` before changing application code

The protocol guides the work. It does not replace the application's own build and test commands.

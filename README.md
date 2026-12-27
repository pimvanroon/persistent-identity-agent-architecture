# Persistent Identity Agent Architecture

A file-and-skill multi-agent workspace. Agents keep identity, memory and collaboration in Markdown files, following the Discrete Continuity protocol from [identity-agent-skill](https://github.com/Jopie64/identity-agent-skill).

Claude is the runtime. Any model that can follow the skill can activate an identity. Application work on .NET, React, Angular or PHP repositories uses the development skills after an identity is active.

This workspace is a git repository. The private remote is [pimvanroon/persistent-identity-agent-architecture](https://github.com/pimvanroon/persistent-identity-agent-architecture).

## Set up a new repository

See `docs/development/SETUP_NEW_REPOSITORY.md`.

## How to use this workspace

Follow these steps in order.

### 1. Turn the story into a Claude tasks file

In Claude, convert the request into `claude.tasks.yaml`:

- story text
- pictures, screenshots or mockups
- notes, constraints and acceptance criteria

Use `skills/task-intake/SKILL.md` and `docs/examples/claude.tasks.template.yaml`. Intake writes the tasks file. It does not execute the work.

This workspace's protocol backlog is `docs/backlog/protocol.tasks.yaml`.

### 2. Open this workspace in Claude

Start a Claude session in this repository. `CLAUDE.md` loads the identity protocol: `skills/identity/SKILL.md`.

### 3. Detect or name the agent

If you already know the owner, name the agent:

```
Use your identity skill and become coordinator
```

If you do not name an agent, Claude scores the open tasks against each agent's `RESPONSIBILITIES.md` and proposes one:

- architecture and design → `architect`
- implementation → `developer`
- security, secrets, approvals → `security`
- work that crosses those domains → `coordinator`

Confirm the proposal, or name a different agent. Detection recommends. You confirm.

See `docs/specifications/AGENT_DETECTION.md`.

If the identity does not exist yet, ask for genesis. The agent proposes names, waits for your choice, then creates `agents/[name]/`.

### 4. Activate

The agent reads, in this order:

1. `SOUL.md`
2. `PRINCIPLES.md`, `RESPONSIBILITIES.md`, `BOUNDARIES.md`
3. `MEMORY.md`

Then it announces activation and starts the confirmed tasks.

### 5. Execute the work

Work the open tasks in dependency order.

**Direct specialist work.** The confirmed specialist stays inside its domain.

**Fleet work.** Coordinator:

1. Reads the specialist `SOUL.md`
2. Writes an inbox task
3. The specialist activates, does the work, and writes an outbox result
4. Coordinator collects the result and reports back

See `docs/examples/MAILBOX_WORKFLOW.md`.

### 6. Load development skills when the task is application code

After activation, if the work is in a .NET, React, Angular or PHP repository:

1. Load `skills/development/stack-detect/SKILL.md`
2. Inspect that repository
3. Load only the matching skills from `skills/development/README.md`
4. Follow that repository's conventions, then build and test

These skills guide work in other repositories. This workspace stays file-and-skill.

### 7. Stop for human approval when the decision is consequential

Product, security, privacy, identity-protection and architecture decisions wait for you. A specialist recommendation is not a decision. Leave the approval record `pending` until you approve or reject it.

See `docs/specifications/APPROVAL_PROTOCOL.md`.

### 8. Inscribe at the end of the task

The active agent:

1. Appends `LOG/YYYY-MM-DD.md`
2. Updates `MEMORY.md` with anything that must survive the session
3. Updates task status in `claude.tasks.yaml`, or in `docs/backlog/protocol.tasks.yaml` when the work is protocol backlog

### 9. Run Pulse or Dream only when you grant it

```
You may now execute a Pulse.
```

```
Execute a Dream.
```

Pulse is the outward cycle from `PULSE.md`. Dream consolidates memory into `MEMORY/` topic files.

### 10. Review when you want a conformance check

Run `scripts/check-conformance.ps1`, then use `docs/specifications/CONFORMANCE.md` to check identity folders, mailbox files and approval records.

## Fleet

| Agent | Folder | Role |
| --- | --- | --- |
| Coordinator | `agents/coordinator/` | Fleet coherence and delegation |
| Architect | `agents/architect/` | Architecture and design |
| Developer | `agents/developer/` | Implementation |
| Security | `agents/security/` | Security review and boundaries |

## Rules that always apply

- Convert the story into `claude.tasks.yaml` before execution.
- Confirm the agent before the work starts.
- Keep secrets out of identity, memory, logs, mailbox, tasks and skill files.
- Treat `SOUL.md` and prompts as intent, not as security controls.
- Share another agent's private memory only through an explicit, scoped publication.
- Coordinators delegate through inbox and outbox. Specialists stay in their own domain.

## Protocol

- Claude guidance: `CLAUDE.md`
- Identity skill: `skills/identity/SKILL.md`
- Task intake: `skills/task-intake/SKILL.md`
- Agent detection: `skills/agent-detect/SKILL.md`
- Current request: `claude.tasks.yaml`
- Protocol backlog: `docs/backlog/protocol.tasks.yaml`
- Development skills: `skills/development/README.md`
- Architecture: `docs/architecture/ARCHITECTURE.md`
- Tasks format: `docs/specifications/CLAUDE_TASKS.md`
- Agent detection: `docs/specifications/AGENT_DETECTION.md`
- Memory: `docs/specifications/MEMORY_PROTOCOL.md`
- Tools and peers: `docs/specifications/TOOLS_AND_PEERS.md`
- Approval: `docs/specifications/APPROVAL_PROTOCOL.md`
- Conformance: `docs/specifications/CONFORMANCE.md`
- Skill refresh: `scripts/sync-claude-skills.ps1`
- Conformance check: `scripts/check-conformance.ps1`
- Stack scan: `scripts/sync-stack-skills.ps1`
- Example workflow: `docs/examples/MAILBOX_WORKFLOW.md`
- Short command list: `docs/development/GETTING_STARTED.md`
- New repository setup: `docs/development/SETUP_NEW_REPOSITORY.md`

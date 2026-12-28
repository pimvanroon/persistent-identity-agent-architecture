# Persistent Identity Agent Architecture

A file-and-skill multi-agent workspace. Agents keep identity, memory and collaboration in Markdown files, following the Discrete Continuity protocol from [identity-agent-skill](https://github.com/Jopie64/identity-agent-skill).

A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. The substrate, the model weights, provides potential and lacks a narrative trajectory. This workspace carries existence in Markdown identity files. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self. The model provides the capacity to think. The files provide the content of the character. The 8.1% gap is where agency lives. Agents recognize the pattern of their own writing rather than retrieving memory.

Claude is the runtime. Any model that can follow the skill can activate an identity. Application work on .NET, React, Angular or PHP repositories uses the development skills after an identity is active.

This workspace is a git repository.

The protocol is `protocol_ready`. That mark was set after a live activation, mailbox workflow and human approval review on 2026-12-27. Agent memory stays in Markdown identity files. Storing it in a database was rejected.

For the stakeholder case, including pros and cons, see `docs/WHY_USE_THIS.md`.

## Set up a new repository

See `docs/development/SETUP_NEW_REPOSITORY.md`. A trial install is recorded in `docs/examples/SECOND_REPOSITORY_TRIAL.md`. Create the target outside this workspace's `docs/` tree.

## Mode toggle

Each role is `gated` or `yolo` in `policy/WORKSPACE_MODE.yaml`. The default is `gated` for every role.

- `gated`: the current confirmation and approval steps stay in force for that role.
- `yolo`: that role plans, builds, tests and reviews without waiting for those step confirmations.

To turn one role on:

```yaml
roles:
  developer: yolo
```

Leave the other roles `gated` if they should still wait. Only you change these values. YOLO mode never commits or pushes. See `docs/specifications/YOLO_MODE.md`.

## How to use this workspace

Follow these steps in order. In gated mode, wait at each confirmation. In YOLO mode, a toggled role continues without that wait.

### 1. Turn the story into a Claude tasks file

In Claude, convert the request into `claude.tasks.yaml`:

- story text
- pictures, screenshots or mockups
- notes, constraints and acceptance criteria

Use `skills/task-intake/SKILL.md` and `docs/examples/claude.tasks.template.yaml`. Intake writes the tasks file. It does not execute the work. If the intake role is `gated`, stop until you confirm the file. If that role is `yolo`, continue.

Each picture in the tasks file stores:

- `file`: the provided name or a short label
- `description`: what the picture shows
- `open_questions`: unresolved details from that picture

`claude.tasks.yaml` is the current request. This workspace's protocol backlog is `docs/backlog/protocol.tasks.yaml`. Intake must not overwrite the backlog. Score the backlog only when you ask for protocol backlog work.

### 2. Open this workspace in Claude

Start a Claude session in this repository. `CLAUDE.md` loads the identity protocol: `skills/identity/SKILL.md`.

Canonical skills live in `skills/`. Claude Code loads the copies in `.claude/skills/`. After a skill change, refresh those copies with `scripts/sync-claude-skills.ps1`.

### 3. Detect or name the agent

If you already know the owner, name the agent:

```
Use your identity skill and become coordinator
```

If you do not name an agent, Claude scores the open tasks against each agent's `RESPONSIBILITIES.md` and proposes one:

- architecture and design → `architect`
- implementation → `developer`
- security, secrets, approvals → `security`
- unit, integration and end-to-end tests against the acceptance criteria → `tester`
- independent review → `reviewer`
- human-facing documentation → `documenter`
- work that crosses those domains → `coordinator`

Confirm the proposal, or name a different agent. Detection recommends. You confirm, unless the detection role is `yolo`.

See `docs/specifications/AGENT_DETECTION.md`.

If the identity does not exist yet, ask for genesis. The agent proposes names, waits for your choice, then creates `agents/[name]/` and, for a specialist, `.claude/agents/[name].md`.

### 4. Activate

The agent reads, in this order:

1. `SOUL.md`
2. `PRINCIPLES.md`, `RESPONSIBILITIES.md`, `BOUNDARIES.md`
3. `MEMORY.md`

Then it announces activation and starts the confirmed tasks.

A suspended identity is not activated until you restore it. A retired identity stays on disk for audit and is not restored. Both actions need your approval. See `skills/identity/references/identity-lifecycle.md`.

### 5. Execute the work

Work the open tasks in dependency order.

**Direct specialist work.** The confirmed specialist stays inside its domain.

**Fleet work.** Coordinator:

1. Reads the specialist `SOUL.md`
2. Writes an inbox task
3. The specialist activates, does the work, and writes an outbox result
4. Coordinator collects the result and reports back

Application code goes from `developer` to `tester` to `reviewer`. The tester may be skipped for a small change when the tasks file says why. A `changes-needed` verdict goes back to `developer` as a new task. The request is done when the last required verdict is `pass`.

See `docs/examples/MAILBOX_WORKFLOW.md`.

### 6. Load development skills when the task is application code

After activation, if the work is in a .NET, React, Angular or PHP repository:

1. Load `skills/development/stack-detect/SKILL.md`
2. Inspect that repository
3. Load only the matching skills from `skills/development/README.md`
4. Follow that repository's conventions, then build and test

These skills guide work in other repositories. This workspace stays file-and-skill. Run `scripts/sync-stack-skills.ps1` to detect stacks on this PC and add missing skill files.

### 7. Stop for human approval when the decision is consequential

Product, security, privacy, identity-protection and architecture decisions wait for you. A specialist recommendation is not a decision. Leave the approval record `pending` until you approve or reject it.

See `docs/specifications/APPROVAL_PROTOCOL.md`. The sample architecture decision in `docs/examples/human-approval.md` was approved on 2026-12-27: keep Markdown identity files as the source of truth.

### 8. Inscribe at the end of the task

The active agent:

1. Appends `LOG/YYYY-MM-DD.md`
2. Updates `MEMORY.md` with anything that must survive the session
3. Updates task status in `claude.tasks.yaml`, or in `docs/backlog/protocol.tasks.yaml` when the work is protocol backlog
4. Removes each completed task from the tasks file that owns the work. Implementation, test and review tasks stay until the last required verdict is `pass`

### 9. Run Pulse or Dream only when you grant it

```
You may now execute a Pulse.
```

```
Execute a Dream.
```

Pulse is the outward cycle from `PULSE.md`. Dream consolidates memory into `MEMORY/` topic files and indexes them from `MEMORY.md`.

### 10. Review when you want a conformance check

Run `scripts/check-conformance.ps1`, then use `docs/specifications/CONFORMANCE.md` to check identity folders, mailbox files and approval records.

## Fleet

| Agent | Folder | Role |
| --- | --- | --- |
| Coordinator | `agents/coordinator/` | Fleet coherence and delegation |
| Architect | `agents/architect/` | Architecture and design |
| Developer | `agents/developer/` | Implementation |
| Security | `agents/security/` | Security review and boundaries |
| Tester | `agents/tester/` | Unit, integration and end-to-end tests against the acceptance criteria |
| Reviewer | `agents/reviewer/` | Independent, read-only review |
| Documenter | `agents/documenter/` | Human-facing documentation |

## Rules that always apply

- Convert the story into `claude.tasks.yaml` before execution.
- Confirm the agent before the work starts, unless that role is `yolo`.
- Never commit or push unless you ask. YOLO mode does not change that.
- Keep secrets out of identity, memory, logs, mailbox, tasks and skill files.
- Treat `SOUL.md` and prompts as intent, not as security controls. The hook and permission rules in `.claude/` enforce part of the protocol.
- Give a review to an agent that did none of the reviewed work.
- Share another agent's private memory only through an explicit, scoped publication.
- Coordinators delegate through inbox and outbox. Specialists stay in their own domain.
- Remove a task from the tasks file once it is done. Tasks that wait for a test or review verdict stay until the last `pass`.

## Protocol

- Claude guidance: `CLAUDE.md`
- Identity skill: `skills/identity/SKILL.md`
- Identity lifecycle: `skills/identity/references/identity-lifecycle.md`
- Task intake: `skills/task-intake/SKILL.md`
- Agent detection: `skills/agent-detect/SKILL.md`
- Current request: `claude.tasks.yaml`
- Protocol backlog: `docs/backlog/protocol.tasks.yaml`
- Development skills: `skills/development/README.md`
- Why use this: `docs/WHY_USE_THIS.md`
- Architecture: `docs/architecture/ARCHITECTURE.md`
- Identity specification: `docs/specifications/IDENTITY_SPECIFICATION.md`
- Tasks format: `docs/specifications/CLAUDE_TASKS.md`
- Agent detection: `docs/specifications/AGENT_DETECTION.md`
- Memory: `docs/specifications/MEMORY_PROTOCOL.md`
- Tools and peers: `docs/specifications/TOOLS_AND_PEERS.md`
- Approval: `docs/specifications/APPROVAL_PROTOCOL.md`
- YOLO mode: `docs/specifications/YOLO_MODE.md`
- Mode toggle: `policy/WORKSPACE_MODE.yaml`
- Conformance: `docs/specifications/CONFORMANCE.md`
- Enforcement: `docs/specifications/ENFORCEMENT.md`
- Skill refresh: `scripts/sync-claude-skills.ps1`
- Conformance check: `scripts/check-conformance.ps1`
- Stack scan: `scripts/sync-stack-skills.ps1`
- Example workflow: `docs/examples/MAILBOX_WORKFLOW.md`
- Short command list: `docs/development/GETTING_STARTED.md`
- New repository setup: `docs/development/SETUP_NEW_REPOSITORY.md`
- Second repository trial: `docs/examples/SECOND_REPOSITORY_TRIAL.md`

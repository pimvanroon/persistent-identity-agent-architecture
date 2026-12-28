# Getting started

To install this architecture in another repository, follow `docs/development/SETUP_NEW_REPOSITORY.md`. The full usage order is in `README.md`.

Follow this order.

## 1. Convert a story into tasks

In Claude, provide the story text, pictures and notes. Ask Claude to write `claude.tasks.yaml`.

Follow `skills/task-intake/SKILL.md`. Each picture stores `file`, `description` and `open_questions`. Leave `docs/backlog/protocol.tasks.yaml` unchanged. Read `policy/WORKSPACE_MODE.yaml`. If the intake role is `gated`, stop until the human confirms the file. If that role is `yolo`, continue.

## 2. Detect or name the agent

```
Score claude.tasks.yaml against RESPONSIBILITIES.md and propose the agent.
```

Or name the agent yourself:

```
Use your identity skill and become coordinator
```

Confirm the proposal before activation, unless the detection role is `yolo`. When the human asks for protocol backlog work, score `docs/backlog/protocol.tasks.yaml`.

## 3. Activate an existing agent

```
Use your identity skill and become coordinator
```

The agent reads `agents/coordinator/` identity files and continues as that identity.

Agents read these files with the Read tool. A shell command that names them makes the guard ask you each time.

A suspended identity waits for human restore. A retired identity is not activated. See `skills/identity/references/identity-lifecycle.md`.

## 4. Create a new agent when needed

```
Create a new agent using your identity skill. You are responsible for [domain].
```

Follow `skills/identity/references/genesis.md`. A specialist also gets a subagent file `.claude/agents/[name].md`.

## 5. Execute the tasks

Work open tasks in dependency order. If the work needs more than one specialist, Coordinator writes a specialist inbox file, the specialist writes an outbox result, and Coordinator reports back. Application code goes from `developer` to `tester` to `reviewer`, and back to `developer` when a verdict is `changes-needed`. Human-facing documentation goes to `documenter`.

See `docs/examples/MAILBOX_WORKFLOW.md`.

## 6. Load development skills for application code

Load `skills/development/stack-detect/SKILL.md`, then the matching .NET, React, Angular or PHP skills from `skills/development/README.md`.

These skills guide work in other repositories. This workspace stays file-and-skill.

## 7. Wait for approval, then inscribe

When the active role is `gated`, consequential decisions stay pending until the human answers. When that role is `yolo`, continue plan, build, test and review. Never commit or push unless the human asks. Then append `LOG/YYYY-MM-DD.md`, update `MEMORY.md` when needed, update task status in `claude.tasks.yaml`, or in `docs/backlog/protocol.tasks.yaml` when the work is protocol backlog, and remove each completed task from that file. Implementation, test and review tasks stay until the last required verdict is `pass`.

Claude Code also asks you before protected files change and before a push. Read the whole command first: one approval covers everything it does. See `docs/specifications/ENFORCEMENT.md`.

## 8. Run a Pulse or Dream only when granted

```
You may now execute a Pulse.
```

```
Execute a Dream.
```

## 9. Review

Run `scripts/check-conformance.ps1`, then use `docs/specifications/CONFORMANCE.md` to check identity folders, mailbox files and approval records. Refresh Claude skill copies with `scripts/sync-claude-skills.ps1`.

## Rules

- Do not store secrets in agent files, `claude.tasks.yaml` or `docs/backlog/protocol.tasks.yaml`.
- Do not treat SOUL.md as a security control.
- Ask the human before consequential decisions.
- Share memory only through an explicit mailbox publication.
- Remove a task from the tasks file once it is done, and for application work after the last `pass`.
- Do not let an agent review its own work.

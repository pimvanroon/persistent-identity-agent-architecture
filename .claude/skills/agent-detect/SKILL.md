---
name: agent-detect
description: Proposes the best fleet agent for the open tasks in claude.tasks.yaml by scoring task domains against each agent's RESPONSIBILITIES.md. Use when a tasks file exists and the human has not named an agent, or when a task needs an owner.
---

# Agent detect

Propose an agent. Do not activate until the human confirms, unless the human already named the agent, or the detection role is `yolo` in `policy/WORKSPACE_MODE.yaml`.

## Inputs

- `claude.tasks.yaml`
- `docs/backlog/protocol.tasks.yaml` when the human asks for protocol backlog work
- `agents/*/RESPONSIBILITIES.md`
- `agents/*/SOUL.md` for the proposed agent
- `docs/specifications/AGENT_DETECTION.md`

## Score

Ignore tasks whose status is `done`, `deferred` or `on_hold`.

For each open task and each specialist, start at 0:

- Add 3 when `suggested_agent` names that specialist.
- Add 2 for each responsibility phrase from that agent's `RESPONSIBILITIES.md` that appears in the task title or objective.

Show the score table before proposing an owner.

| Result | Proposal |
| --- | --- |
| One specialist has the highest score | That specialist owns the task |
| Two or more specialists score above 0 in the file | `coordinator` owns the request and delegates the tasks |
| No specialist scores above 0 | Stop and ask the human |

## Workflow

1. Read open tasks in dependency order from `claude.tasks.yaml`, or from `docs/backlog/protocol.tasks.yaml` when the human asks for protocol backlog work.
2. Read each fleet agent's `RESPONSIBILITIES.md`.
3. Score each open task and show the table.
4. Propose the task owner, or `coordinator` when the file spans domains.
5. Tell the human the proposal, the scores, and why.
6. If the detection role is `gated`, wait for confirmation or a different named agent. If that role is `yolo`, activate the proposed agent.
7. After confirmation, or after a YOLO proposal, activate that identity and execute. Never commit or push unless the human asks.

## Rules

- A specialist stays inside its domain.
- Coordinator delegates. Coordinator does not take specialist work.
- Do not propose an agent for a review of its own task, whatever the score.
- Propose `reviewer` for a review task, `security` when it judges security, and `architect` when it judges architecture.
- Propose `tester` for writing or running unit tests, integration tests or end-to-end tests against the acceptance criteria.
- Propose `documenter` for writing or updating human-facing documentation.
- `reviewer` only takes tasks that have `reviews`.
- Detection is a recommendation. The human confirmation is the activation command, unless the detection role is `yolo`.
- If no fleet agent owns the domain, stop and ask the human.

## Verification

- The proposal includes the score table
- Human confirmed the agent before activation, unless the detection role is `yolo`
- Mixed-domain files went to coordinator

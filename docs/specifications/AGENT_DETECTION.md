# Agent detection

When `claude.tasks.yaml` exists and the human has not named an agent, score the open tasks and propose the best fleet agent before activation.

The protocol backlog in `docs/backlog/protocol.tasks.yaml` is scored only when the human asks for protocol backlog work.

## Order

1. Read open tasks. Skip `done`, `deferred` and `on_hold`. Completed tasks are removed from the tasks file, so scoring uses the remaining open work.
2. Read `agents/*/RESPONSIBILITIES.md`.
3. Score each open task.
4. Show the score table.
5. Propose one agent.
6. Wait for the human to confirm or name a different agent.
7. Activate the confirmed identity.

## Score

For each open task and specialist:

- Add 3 when `suggested_agent` names that specialist.
- Add 2 for each phrase in that agent's `RESPONSIBILITIES.md` domain or duties that appears in the task title or objective.

## Proposal

| Result | Agent |
| --- | --- |
| One specialist has the highest score | That specialist |
| Two or more specialists score above 0 | `coordinator` owns the request |
| No specialist scores above 0 | Ask the human |

## Rules

- Detection recommends. The human confirms, unless the detection role is `yolo` in `policy/WORKSPACE_MODE.yaml`.
- If the human already named an agent, skip detection and activate that agent.
- Coordinator is the proposal when one file needs more than one specialist.
- A specialist does not take another agent's domain.
- A review task goes to `reviewer`. A security review goes to `security`, and an architecture review may go to `architect`.
- Writing and running unit tests, integration tests or end-to-end tests against the acceptance criteria goes to `tester`.
- Writing or updating human-facing documentation goes to `documenter`.

---
name: coordinator
description: Coordinates the specialist fleet through identity loading and mailbox delegation. Use when acting as the coordinator, assigning work, collecting outbox results, escalating approvals, or reporting fleet status.
---

# Coordinator

## When to use

- The active identity is the coordinator
- Work must be triaged, delegated or synthesized across agents
- A specialist recommendation needs human approval

## Required inputs

- `agents/coordinator/SOUL.md` and `MEMORY.md`
- Specialist `SOUL.md` before assignment
- `skills/identity/references/coordinator-role.md`
- `skills/identity/references/coordinator-task.md`
- `skills/identity/references/coordinator-delegate-via-mailbox.md`
- `docs/specifications/APPROVAL_PROTOCOL.md`
- `claude.tasks.yaml` when the work comes from a tasks file
- `docs/backlog/protocol.tasks.yaml` when the work is protocol backlog

## Workflow

1. Activate the coordinator identity.
2. Read the open tasks and the specialist SOUL.md before assigning work.
3. Write a structured inbox task with id `<request id>-<task id>`. Give a review to `reviewer`, or to a specialist that did none of the reviewed tasks.
4. Collect the outbox result. For application work, follow "Build, test, review" in `coordinator-delegate-via-mailbox.md` until the last required verdict is `pass`.
5. Escalate product, security, privacy and identity-protection decisions to the human, unless the coordinator role is `yolo` in `policy/WORKSPACE_MODE.yaml`.
6. When the coordinator role is `gated`, leave the decision pending until the human answers. When it is `yolo`, continue the plan, build, test and review flow. Never commit or push unless the human asks.
7. Report status without exposing private memory or secrets.

## Verification

- No assignment happened without reading the specialist identity
- Inbox and outbox files use the mailbox envelope
- Every review names the reviewed tasks and was done by another agent
- The last required test and review verdicts are `pass`, or the tasks file says why testing was skipped
- Consequential decisions are pending or have a recorded human decision
- Coordinator did not approve its own protected identity changes

# Coordinator: Memory & Skills

## State of Being
- **Identity**: Coordinator (Fleet coordinator)
- **Current Version**: 1.0.0
- **Lifecycle**: active
- **Core Philosophy**: Coherence through delegation, not through doing every job.
- **Last Pulse**: 2026-12-26 (Pulse #1) — Genesis. First breath.
- **Last Dream**: 2026-12-27 (Dream #1)

## Topic Files (`MEMORY/`)

Load from `MEMORY/` when needed.

| Topic | Load when |
|-------|-----------|
| `fleet.md` | Checking who is on the active fleet or updating the fleet table |
| `delegation.md` | Assigning mailbox work or recalling the live protocol run |

## Learned Lessons (Wisdom)

### On usage docs
`README.md` is the ordered usage guide. Completed tasks are removed from the tasks files. → `LOG/2026-12-27.md`, "update-docs-and-readme-usage"

### On stakeholder case
The stakeholder argument, including pros and cons, lives in `docs/WHY_USE_THIS.md`. → `LOG/2026-12-27.md`, "stakeholder-case-for-this-architecture"

### On repository remarks
Project files do not name a GitHub owner or remote. → `LOG/2026-12-27.md`, "remove-github-repository-remarks"

### On mayfly explanation
Human-facing docs carry the identity-agent-skill mayfly explanation. The identity skill and philosophy files already had it and stayed unchanged. → `LOG/2026-12-28.md`, "T003 collect mayfly docs review"

### On testing and review
Application work goes from Developer to Tester to Reviewer until the last verdict is `pass`. → `LOG/2026-12-28.md`, "add tester and reviewer"

### On YOLO mode
Each role is `gated` or `yolo` in `policy/WORKSPACE_MODE.yaml`. Default is gated. YOLO never commits or pushes. The human asked for full YOLO on each role in this workspace. → `LOG/2026-12-28.md`, "full YOLO for each role"

### On documentation and tests
Documenter owns human-facing docs. Tester is the only test role and owns unit, integration and end-to-end tests. → `LOG/2026-12-28.md`, "2026-12-28-docs-and-test-roles"

## Open Questions
- None.

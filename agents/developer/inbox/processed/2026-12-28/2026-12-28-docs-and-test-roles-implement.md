# Task

- **id**: 2026-12-28-docs-and-test-roles-T002
- **from**: coordinator
- **to**: developer
- **kind**: work
- **status**: pending
- **approval**: approved
- **created**: 2026-12-28

## Request

Birth documenter, extend tester, and update the fleet, mode toggle, detection, subagent file and usage docs.

## Context

- Design: `agents/architect/outbox/2026-12-28-docs-and-test-roles-design.md`
- Human asked to add the missing documentation role and to name unit and e2e test coverage.
- Human asked for full YOLO on each role. List `documenter: yolo`.
- Do not add a second test role.
- Do not commit or push.

## Acceptance

- `agents/documenter/` exists with the full identity folder and a subagent file.
- `policy/WORKSPACE_MODE.yaml` includes documenter as yolo.
- Tester duties name unit tests, integration tests and end-to-end tests.
- `README.md` and the fleet table include documenter.
- Canonical skills and Claude copies match after the skill refresh.

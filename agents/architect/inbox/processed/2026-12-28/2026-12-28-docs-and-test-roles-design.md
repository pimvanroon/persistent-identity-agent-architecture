# Task

- **id**: 2026-12-28-docs-and-test-roles-T001
- **from**: coordinator
- **to**: architect
- **kind**: work
- **status**: pending
- **approval**: approved
- **created**: 2026-12-28

## Request

Design the documentation role and the tester coverage for unit, integration and end-to-end tests.

## Context

- The human asked to add a role for documentation and for writing unit tests and e2e tests if that is not present.
- Tester already exists and writes tests against acceptance criteria. Do not add a second test role.
- Tester duties do not name unit tests or end-to-end tests. E2e skills exist as `react-e2e` and `angular-e2e`.
- No documentation role exists. Developer currently keeps docs consistent.
- The tasks file names the new role `documenter`.
- The human asked for full YOLO on each role. A new role should be listed in `policy/WORKSPACE_MODE.yaml`.
- This is protocol and identity work. Tester is skipped, as `source.notes` says.

## Acceptance

- The design names documenter and keeps tester as the only test role.
- Documenter owns documentation and does not own application code or tests.
- Tester owns unit tests, integration tests and end-to-end tests.
- The design names the files that must change.

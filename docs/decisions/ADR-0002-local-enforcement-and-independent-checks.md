# ADR-0002: Local enforcement and independent checks

- Status: accepted
- Date: 2026-12-28
- Adds to: ADR-0001

## Context

ADR-0001 made governance procedural. Nothing stopped a session that skipped the procedure: task ids collided, agents reviewed their own work, and protected files could change without a question.

## Decision

- Enforce part of the protocol locally in Claude Code, with permission rules and one guard hook. The conformance check uses the same rules file.
- Add two specialists. `tester` tests against the acceptance criteria. `reviewer` judges the work and changes nothing.
- Application work goes from `developer` to `tester` to `reviewer`, and ends when the last required verdict is `pass`. Testing may be skipped for a small change when the tasks file says why.

The human approved both parts on 2026-12-28. The approvals are recorded in `agents/coordinator/LOG/2026-12-28.md`.

## Consequences

- The decision in ADR-0001 stands. There is still no database, broker, workflow engine or policy server.
- The guard covers common mistakes. It is not a security boundary, and it needs Windows PowerShell. See `docs/specifications/ENFORCEMENT.md`.
- Each round of testing and review costs extra time and tokens.
- The guard recognizes `tester` and `reviewer` by name.

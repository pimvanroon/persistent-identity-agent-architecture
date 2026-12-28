# Task

- **id**: 2026-12-28-docs-and-test-roles-T004
- **from**: coordinator
- **to**: security
- **kind**: review
- **reviews**: 2026-12-28-docs-and-test-roles-T001, 2026-12-28-docs-and-test-roles-T002
- **status**: pending
- **approval**: not-required
- **created**: 2026-12-28

## Request

Check that the new role does not weaken isolation, secrets rules or approval gates.

## Context

- Design: `agents/architect/outbox/2026-12-28-docs-and-test-roles-design.md`
- Implementation: `agents/developer/outbox/2026-12-28-docs-and-test-roles-implement.md`
- New identity: `agents/documenter/`
- Guard: `.claude/hooks/protocol-guard.ps1`

## Acceptance

- Documenter cannot approve its own protected identity changes.
- No secrets are written into the new files.
- Tester still does not change product code to make a test pass.

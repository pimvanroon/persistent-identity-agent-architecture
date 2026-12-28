# Task

- **id**: 2026-12-28-yolo-mode-T004
- **from**: coordinator
- **to**: security
- **kind**: review
- **reviews**: 2026-12-28-yolo-mode-T001, 2026-12-28-yolo-mode-T002
- **status**: pending
- **approval**: not-required
- **created**: 2026-12-28

## Request

Check that YOLO mode does not weaken secrets rules, self-approval bans, or the manual git commit and push rule.

## Context

- Toggle: `policy/WORKSPACE_MODE.yaml`
- Spec: `docs/specifications/YOLO_MODE.md`
- Do not copy secrets into the report

## Acceptance

- YOLO mode still forbids secrets in protocol files
- Agents still cannot approve their own protected identity changes
- Commit and push still require the human
- No secrets are written into the changed files

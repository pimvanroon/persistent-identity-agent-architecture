# Task

- **id**: 2026-12-28-yolo-mode-T002
- **from**: coordinator
- **to**: developer
- **kind**: work
- **status**: pending
- **approval**: not-required
- **created**: 2026-12-28

## Request

Implement the per-role YOLO mode toggle from the architect design.

## Context

- Design: `agents/architect/outbox/2026-12-28-yolo-mode-design.md`
- Default every role to gated
- Each role can be switched to yolo on its own
- YOLO skips step confirmation for that role and never commits or pushes
- Update README, CLAUDE.md, skills, policy and related docs
- Refresh Claude skill copies
- Do not commit or push

## Acceptance

- A toggle setting exists and defaults every role to gated mode
- Each fleet role can be switched to YOLO mode on its own
- README.md and CLAUDE.md describe how to switch each role
- YOLO mode instructions skip step confirmation for toggled roles and still forbid automatic commit and push
- Canonical skills and Claude copies match after the skill refresh

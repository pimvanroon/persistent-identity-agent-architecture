# Task

- **id**: 2026-12-28-yolo-mode-T001
- **from**: coordinator
- **to**: architect
- **kind**: work
- **status**: pending
- **approval**: not-required
- **created**: 2026-12-28

## Request

Design the YOLO mode toggle, including a separate toggle for each fleet role.

## Context

- Default remains gated mode
- YOLO mode: feed a story, plan, build, test and review without step confirmation
- Each role can be toggled on YOLO independently: coordinator, architect, developer, security, tester, reviewer
- A gated role still waits for the human
- YOLO never commits or pushes
- Proposed file: `policy/WORKSPACE_MODE.yaml`
- Changing a toggle is a human action
- Secrets, untrusted output and self-approval bans stay in force
- Do not commit or push

## Acceptance

- The design names the toggle setting and its default value
- Each role has its own YOLO toggle
- YOLO mode covers story intake through plan, build, test and review without step confirmation for roles that are toggled on
- YOLO mode never commits or pushes
- Gated mode keeps the current approval steps

# Result

- **id**: 2026-12-28-yolo-mode-T001
- **from**: architect
- **to**: coordinator
- **status**: completed
- **created**: 2026-12-28

## Outcome

YOLO mode is a per-role toggle. Default is gated for every role. A role set to `yolo` proceeds through its own steps without waiting for confirmation. Commit and push stay manual in every mode.

### Toggle file

`policy/WORKSPACE_MODE.yaml`

```yaml
default: gated
roles:
  coordinator: gated
  architect: gated
  developer: gated
  security: gated
  tester: gated
  reviewer: gated
```

Allowed values: `gated` or `yolo`. Missing file or missing role means `gated`.

### How a session reads it

1. Read `policy/WORKSPACE_MODE.yaml` at session start, after the identity skill.
2. The active role uses its own value.
3. Intake and detection use the `coordinator` value when the request spans roles, otherwise the proposed owner's value.
4. A subagent uses the value of the role it activates.

### What YOLO skips for a toggled role

- Waiting for the human to confirm `claude.tasks.yaml`
- Waiting for the human to confirm the proposed agent
- Waiting between plan, build, test and review for that role's own steps
- Waiting for a specialist recommendation to be restated as a process confirmation

### What YOLO never skips

- Git commit and git push
- Secrets rules
- Untrusted input
- An agent approving its own protected identity or permission changes
- Independent review: a reviewer still does not review its own work
- The human changing a toggle

### Gated mode

When a role is `gated`, the current confirmation and approval steps stay in force for that role.

### Files to update

- `policy/WORKSPACE_MODE.yaml`
- `policy/WORKSPACE_POLICY.md`
- `CLAUDE.md`, `README.md`, `docs/development/GETTING_STARTED.md`
- `skills/identity/SKILL.md`, `skills/task-intake/SKILL.md`, `skills/agent-detect/SKILL.md`, `skills/coordinator/SKILL.md`
- `docs/specifications/APPROVAL_PROTOCOL.md`, `docs/architecture/ARCHITECTURE.md`
- `docs/specifications/ENFORCEMENT.md` if the toggle file is protected
- `.claude/settings.json` so a change to the toggle asks the human
- Claude skill copies via `scripts/sync-claude-skills.ps1`

## Artifacts

- Design only. Implementation belongs to Developer.

## Open questions

- None

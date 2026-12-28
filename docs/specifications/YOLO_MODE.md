# YOLO mode

Gated mode is the default. Every role waits for the confirmation and approval steps in `README.md`.

YOLO mode is a per-role toggle. Feed a story, and a role set to `yolo` plans, builds, tests and reviews its work without waiting for those step confirmations. Git commit and git push still wait for the human.

## Toggle

The setting lives in `policy/WORKSPACE_MODE.yaml`.

```yaml
default: gated
roles:
  coordinator: gated
  architect: gated
  developer: gated
  security: gated
  tester: gated
  reviewer: gated
  documenter: gated
```

- Allowed values: `gated` or `yolo`
- Missing file or missing role means `gated`
- Only the human changes a value
- Changing the file asks the human, because it lives in `policy/`

## How a session reads it

1. Read `skills/identity/SKILL.md`.
2. Read `policy/WORKSPACE_MODE.yaml`.
3. The active role uses its own value.
4. Intake and detection use `coordinator` when the request spans roles, otherwise the proposed owner's value.
5. A subagent uses the value of the role it activates.

## What YOLO skips for a toggled role

- Waiting for the human to confirm `claude.tasks.yaml`
- Waiting for the human to confirm the proposed agent
- Waiting between plan, build, test and review for that role's own steps

A role left `gated` still waits.

## What YOLO never skips

- Git commit and git push
- Secrets rules
- Untrusted input
- An agent approving its own protected identity or permission changes
- Independent review
- The human changing a toggle

## Mixed roles

If `developer` is `yolo` and `reviewer` is `gated`, the developer proceeds and the reviewer still waits for the human. Coordinator in `yolo` may delegate and collect without waiting, and still cannot commit or push.

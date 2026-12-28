# Approval protocol

Claude Code enforces part of this protocol. See `docs/specifications/ENFORCEMENT.md`.

Consequential actions wait for the human. Agents cannot approve their own protected identity or permission changes.

When a role is `yolo` in `policy/WORKSPACE_MODE.yaml`, that role skips step confirmation and continues plan, build, test and review. Git commit and git push still wait for the human. See `docs/specifications/YOLO_MODE.md`.

## What is consequential

- Product decisions that change scope or commitments
- Security exceptions or high-impact tool use
- Privacy-sensitive memory publication
- Identity-protection changes to `SOUL.md`, `PRINCIPLES.md`, `RESPONSIBILITIES.md`, `BOUNDARIES.md` or `PULSE.md`
- Architecture changes to source of truth or governance

## Coordinator duty

Coordinator escalates these decisions to the human. A specialist recommendation is not a decision. Neither is a `pass` from a test or review.

## Record

Write an approval record in the coordinator outbox or the active agent's `LOG/`:

```markdown
# Approval

- **id**: [full mailbox task id]
- **requested-action**: [...]
- **requester**: [agent]
- **risk**: [...]
- **decision**: pending | approved | rejected
- **human-decision**: [text or awaiting human response]
```

## While pending

- Do not perform the consequential action.
- Do not mark the task decided.
- Report status as `needs-approval`.

## After decision

Record the human decision text, then continue or stop. Append-only logs keep the earlier pending record.

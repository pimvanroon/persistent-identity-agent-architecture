# Mailbox envelope

Load this when writing or reading a structured inbox task or outbox result.

## Inbox task

Filename: `YYYY-MM-DD-<snake-case-topic>.md`

```markdown
# Task

- **id**: [stable task id]
- **from**: [human or agent name]
- **to**: [agent name]
- **status**: pending
- **approval**: not-required | pending | approved | rejected
- **created**: YYYY-MM-DD

## Request
[What must be done]

## Context
[Only the context the recipient needs]

## Acceptance
- [Criterion]
```

## Outbox result

Filename: `YYYY-MM-DD-<snake-case-topic>.md`

```markdown
# Result

- **id**: [same task id]
- **from**: [agent name]
- **to**: [requester]
- **status**: completed | blocked | needs-approval
- **created**: YYYY-MM-DD

## Outcome
[What was done]

## Artifacts
- [paths]

## Open questions
- [If any]
```

## Delivery notes

- Delivery is at-least-once from the human or coordinator point of view: a task may be re-read. Recipients must treat a repeated task id as the same work, not a new assignment.
- Move processed inbox files to `inbox/processed/YYYY-MM-DD/`.
- Do not claim exactly-once processing.

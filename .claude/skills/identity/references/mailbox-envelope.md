# Mailbox envelope

Load this when writing or reading a structured inbox task or outbox result.

## Inbox task

Filename: `YYYY-MM-DD-<snake-case-topic>.md`

```markdown
# Task

- **id**: [request id]-[task id], such as 2026-12-29-add-export-T001
- **from**: [human or agent name]
- **to**: [agent name]
- **kind**: work | review
- **reviews**: [reviewed task ids, comma separated; only when kind is review]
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
- **verdict**: pass | changes-needed [only on a completed test or review]
- **created**: YYYY-MM-DD

## Outcome
[What was done]

## Artifacts
- [paths]

## Open questions
- [If any]
```

## Task ids

- The request id is `metadata.id` in the tasks file: `YYYY-MM-DD-<topic>`, unique per request.
- The mailbox id is that request id plus the task id. A bare `T001` returns in every request and is not valid.
- A result repeats the full id of its task. A coordinator report to the human may use the request id.
- Protocol backlog work uses `YYYY-MM-DD-<topic>` for the day it is assigned, plus the backlog task id.

## Independent review

- `reviews` names every task whose work is judged, including the design or wording that another agent implemented.
- When tests were written, `reviews` also names the tester's task.
- The reviewer did none of those tasks. If every specialist took part, the human reviews.
- `reviewer` only takes tasks with kind `review`. A test task for `tester` has kind `work`.

## Verdict

- A completed result from `tester` or `reviewer`, or for any task with kind `review`, carries `verdict`.
- `changes-needed` leads to a new task with a new id. The old task is not reopened.
- A `blocked` or `needs-approval` result has no verdict.
- A `pass` does not replace human approval.

## Delivery notes

- Delivery is at-least-once from the human or coordinator point of view: a task may be re-read. Recipients must treat a repeated task id as the same work, not a new assignment.
- Move processed inbox files to `inbox/processed/YYYY-MM-DD/`.
- Do not claim exactly-once processing.

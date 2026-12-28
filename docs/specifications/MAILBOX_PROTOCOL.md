# Mailbox protocol

Agents exchange work through `inbox/` and `outbox/`.

- The request contract is `claude.tasks.yaml`.
- Protocol backlog work uses `docs/backlog/protocol.tasks.yaml`.
- Inbox is checked when directed, or during an approved Pulse step.
- Processed items move to `inbox/processed/YYYY-MM-DD/`.
- Outbox is the default deliverable location.
- Structured messages use `skills/identity/references/mailbox-envelope.md`.
- A task id is `<request id>-<task id>`, such as `2026-12-29-add-export-T001`. It is never reused.
- A review names the tasks it judges and goes to an agent that did none of them.
- A completed test or review result carries `verdict`: `pass` or `changes-needed`.

Coordinator delegation:

1. Read open tasks in `claude.tasks.yaml`, or in `docs/backlog/protocol.tasks.yaml` when the work is protocol backlog.
2. Read specialist `SOUL.md`.
3. Write an inbox task.
4. Specialist activates, processes the task, writes an outbox result.
5. Coordinator reads the result. Application work continues from `developer` to `tester` to `reviewer`. `changes-needed` starts a new round with new task ids. Then Coordinator reports to the human.
6. Consequential outcomes wait for human approval.

Delivery is at-least-once. A repeated task id is the same work. Exactly-once processing is not claimed.

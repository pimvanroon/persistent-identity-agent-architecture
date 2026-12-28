# Memory sharing

Load this when retrieving memory, publishing knowledge, or deciding whether another agent's memory may be read.

## Retrieval

- Load your own `MEMORY.md` on activation.
- Load your own `MEMORY/[topic].md` only when the current task needs that topic.
- Load `LOG/` only when a pointer or audit needs the narrative.

In Claude Code the guard asks the human before you open another agent's memory. A shell command that names your own memory asks too, so use the Read tool.

## Publication

Share knowledge only through an explicit mailbox publication:

1. Confirm the recipient and purpose.
2. If the excerpt is private, personal or security-sensitive, wait for human approval.
3. Write the excerpt to `outbox/` in the result envelope, with source, date and task id.
4. Do not copy the recipient's private memory in return unless they publish it.

## Forbidden

- Reading another agent's `MEMORY.md` without human or coordinator permission for a scoped share
- Copying private memory into coordinator reports
- Storing secrets in memory

Canonical rules: `docs/specifications/MEMORY_PROTOCOL.md`.

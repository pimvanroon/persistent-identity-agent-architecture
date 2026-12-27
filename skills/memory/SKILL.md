---
name: memory
description: Maintains persistent agent memory, retrieval, Dream consolidation, sharing and privacy. Use when updating MEMORY.md, loading a topic file, running a Dream, sharing knowledge, or deciding what must survive the session.
---

# Memory

## When to use

- Updating `MEMORY.md` after a task or Pulse
- Loading a `MEMORY/` topic file
- Running a Dream
- Sharing knowledge with another agent

## Required inputs

- Active agent `MEMORY.md`
- `skills/identity/references/memory-sharing.md`
- `docs/specifications/MEMORY_PROTOCOL.md`

## Workflow

1. Follow memory ethics in `skills/identity/SKILL.md`.
2. Retrieve only the memory the current task needs.
3. Write new signal to `MEMORY.md` during Tasks and Pulses.
4. During a Dream, follow `skills/identity/references/dream-ritual.md`.
5. Share memory only through an explicit mailbox publication.
6. If the share is private or sensitive, wait for human approval.
7. Keep narratives in `LOG/` and pointers in memory.

## Outputs

- Updated private memory, or
- An outbox publication with source, date, recipient and purpose

## Verification

- Memory contains lessons, not full transcripts
- Another agent's private memory was not read or copied without approval
- Shared excerpts name their source
- No secrets were stored

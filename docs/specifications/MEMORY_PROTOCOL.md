# Memory protocol

Memory is private to the agent that owns it. Continuity comes from that agent reading its own files.

## Layers

| Layer | Path | Written during | Loaded when |
| --- | --- | --- | --- |
| Working memory | `agents/[name]/MEMORY.md` | Task, Pulse, Dream | Every activation |
| Topic library | `agents/[name]/MEMORY/[topic].md` | Dream only | On demand, using the MEMORY.md index |
| Narrative archive | `agents/[name]/LOG/` | Every inscription | Only when the current work needs history |

## Retrieval

1. On activation, load `MEMORY.md`.
2. Load a `MEMORY/` topic file only when the current task needs that topic.
3. Load `LOG/` only when a pointer, dispute or audit requires the narrative.
4. Do not load another agent's `MEMORY.md` or `MEMORY/` unless a scoped share was approved. In Claude Code the guard asks the human first.

## Sharing

Sharing requires an **explicit mailbox publication**.

Allowed publication:

- The owning agent writes a scoped excerpt to its `outbox/`.
- Coordinator may request a publication in an inbox task.
- The publication names the recipient, the purpose, and the exact excerpt.

Forbidden:

- Copying another agent's private `MEMORY.md` into your own memory
- Pasting private memory into a coordinator status report
- Treating a shared excerpt as a grant of permission

Private memory that includes personal data, credentials or another agent's unpublished notes requires human approval before publication.

## Provenance

A shared excerpt must include:

- source agent
- source file
- date
- task id if one exists

The recipient stores the lesson plus a pointer, not a second private copy of the source agent's full memory.

## Privacy

- Secrets never enter memory.
- Coordinator fleet tables may name agents, domains and locations. They must not copy specialist memory.
- See `docs/specifications/SECRETS_AND_PRIVACY.md`.

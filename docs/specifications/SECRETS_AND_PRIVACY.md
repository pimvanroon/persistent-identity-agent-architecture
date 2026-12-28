# Secrets and privacy

## Secrets

Secrets include passwords, tokens, API keys, private keys, connection strings, session cookies and any credential that grants access.

Secrets never belong in:

- `SOUL.md`, `PRINCIPLES.md`, `RESPONSIBILITIES.md`, `BOUNDARIES.md`
- `MEMORY.md` or `MEMORY/`
- `LOG/`
- `PLAN.md` or `PULSE.md`
- `inbox/` or `outbox/`
- `claude.tasks.yaml`
- `docs/backlog/protocol.tasks.yaml`
- skills or architecture docs

If a secret appears in tool output, pictures or imported Markdown, do not copy it. Record only that a secret was present and where it was redacted.

## Privacy

- Each agent's memory is private by default.
- Sharing requires an explicit mailbox publication.
- Private or personal excerpts require human approval before publication.
- Coordinator reports summarize status. They do not include specialist memory.
- Peer handoffs include only the information required for the request.

## Review

The guard denies a write to protocol files that looks like it contains a secret, and `scripts/check-conformance.ps1` scans the files on disk. Both only recognize common keys and formats.

A reviewer can check any new identity, memory, log, mailbox or tasks file for credential-like strings and for copied private memory. See `docs/specifications/CONFORMANCE.md`.

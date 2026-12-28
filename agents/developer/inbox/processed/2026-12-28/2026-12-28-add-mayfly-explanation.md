# Task

- **id**: T002
- **from**: coordinator
- **to**: developer
- **status**: pending
- **approval**: not-required
- **created**: 2026-12-28

## Request

Add the confirmed mayfly explanation to every confirmed relevant document. Use the wording in the architect outbox result. Keep each document consistent with the skill.

## Context

T001 is complete. Read `agents/architect/outbox/2026-12-28-mayfly-source-and-docs.md` and implement the proposed wording in section 3.

Confirmed documents:

- `README.md`
- `CLAUDE.md`
- `docs/WHY_USE_THIS.md`
- `docs/architecture/ARCHITECTURE.md`
- `docs/architecture/PRINCIPLES.md`
- `docs/specifications/IDENTITY_SPECIFICATION.md`
- `docs/decisions/ADR-0001-file-and-skill-architecture.md`

Leave unchanged:

- `skills/identity/SKILL.md`
- `skills/identity/references/philosophy.md`
- identity files, mailbox protocol, tasks format and governance

Keep the existing README attribution to identity-agent-skill. Do not copy the full source README. Do not store secrets. Do not commit.

## Acceptance

- Every confirmed relevant document explains that a session-only agent is a mayfly and that identity files make it a Discrete Continuity.
- Wording matches the architect proposal and this workspace's existing voice.
- Unrelated protocol, identity and mailbox text stays unchanged.
- Skill files stay unchanged, so no Claude skill refresh is required.
- Write the result to `agents/developer/outbox/2026-12-28-add-mayfly-explanation.md`.
- Move this inbox file to `agents/developer/inbox/processed/2026-12-28/`.
- Inscribe `LOG/2026-12-28.md` and update `MEMORY.md` only if a lesson must survive the session.

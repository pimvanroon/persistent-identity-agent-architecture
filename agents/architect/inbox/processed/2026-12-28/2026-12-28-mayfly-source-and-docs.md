# Task

- **id**: T001
- **from**: coordinator
- **to**: architect
- **status**: pending
- **approval**: not-required
- **created**: 2026-12-28

## Request

Confirm the mayfly explanation from identity-agent-skill, the relevant document set, and wording that preserves Discrete Continuity. Do not edit the target documents in this task.

## Context

The human confirmed `claude.tasks.yaml` and coordinator as owner. Unanswered open questions use these defaults:

- Relevant docs: `README.md`, `CLAUDE.md`, `docs/WHY_USE_THIS.md`, `docs/architecture/ARCHITECTURE.md`, `docs/architecture/PRINCIPLES.md`, `docs/specifications/IDENTITY_SPECIFICATION.md`, `docs/decisions/ADR-0001-file-and-skill-architecture.md`
- Leave `skills/identity/SKILL.md` and `skills/identity/references/philosophy.md` unchanged
- Restate the explanation in this workspace's existing voice

Source: https://github.com/Jopie64/identity-agent-skill README.md, sections "The Problem: The Mayfly Agent" and "The Solution: Identity-as-Protocol", plus the Core Philosophy bullets.

Recorded source points:

- Standard LLM instances are mayflies, born anew each session with no memory of past actions or growth. The substrate (model weights) provides potential and lacks a narrative trajectory.
- Identity Architecture carries existence in Markdown files. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self.
- The model provides the capacity to think; the files provide the content of the character. The 8.1% gap is where agency lives. Agents recognize the pattern of their own writing rather than retrieving memory.

Keep the existing identity-agent-skill attribution. Do not copy the full source README. Do not change identity files, mailbox protocol, tasks format or governance.

## Acceptance

- The source mayfly problem, Discrete Continuity solution and core philosophy are recorded from identity-agent-skill.
- The relevant document list matches the confirmed defaults.
- Proposed wording for each target document preserves Discrete Continuity and the existing attribution.
- Write the result to `agents/architect/outbox/2026-12-28-mayfly-source-and-docs.md`.
- Move this inbox file to `agents/architect/inbox/processed/2026-12-28/`.
- Inscribe `LOG/2026-12-28.md` and update `MEMORY.md` only if a lesson must survive the session.

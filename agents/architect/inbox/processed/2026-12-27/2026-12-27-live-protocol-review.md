# Task

- **id**: task-2026-12-27-live-protocol-review
- **from**: coordinator
- **to**: architect
- **status**: pending
- **approval**: pending
- **created**: 2026-12-27

## Request

Review whether agent memory should stay in Markdown files. The human has released the live protocol run.

## Context

The current source of truth is git-tracked Markdown under `agents/`. A pending sample asked to reject storing agent memory in a database. See `docs/architecture/ARCHITECTURE.md`.

## Acceptance

- State whether Markdown identity files remain the source of truth.
- Recommend accept or reject for storing agent memory in a database.
- Leave the architecture decision to the human.

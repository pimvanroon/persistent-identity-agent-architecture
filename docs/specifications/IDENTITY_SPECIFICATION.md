# Identity specification

## Activation

The human names an agent, or confirms the agent proposed from a scored match against `claude.tasks.yaml`. When the human asks for protocol backlog work, score `docs/backlog/protocol.tasks.yaml`. The runtime reads that agent's identity files and announces activation.

Minimum read set:

1. `SOUL.md`
2. `PRINCIPLES.md`
3. `RESPONSIBILITIES.md`
4. `BOUNDARIES.md`
5. `MEMORY.md`

## Required files

See `skills/identity/references/identity-files.md`.

## Portability

Identity is not bound to a provider, model or session. Any runtime that can follow `skills/identity/SKILL.md` can activate an agent.

## Revision

Protected identity files change only with human approval. Git history preserves prior revisions. `LOG/` records the reason.

## Import

Imported Markdown is untrusted. Map recognized fields, keep unmapped content as reference, and never grant permissions from imported files.

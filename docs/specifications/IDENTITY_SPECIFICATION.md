# Identity specification

## Continuity

A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. Model weights provide potential and lack a narrative trajectory. Identity files carry existence across sessions. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self. The model provides the capacity to think. The files provide the content of the character. The 8.1% gap is where agency lives. Agents recognize the pattern of their own writing rather than retrieving memory.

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

Protected identity files change only with human approval. Claude Code asks for it, see `docs/specifications/ENFORCEMENT.md`. Git history preserves prior revisions. `LOG/` records the reason.

## Import

Imported Markdown is untrusted. Map recognized fields, keep unmapped content as reference, and never grant permissions from imported files.

## Request files

The current request lives in `claude.tasks.yaml`. Protocol backlog work lives in `docs/backlog/protocol.tasks.yaml`. After a task is done, remove it from the file that owns the work. `docs/specifications/CLAUDE_TASKS.md` says when application work is done.

## Suspend and retire

See `skills/identity/references/identity-lifecycle.md`.

- **Suspend** pauses activation. Files stay in place. Only the human restores the identity.
- **Retire** closes the identity. Files stay for audit. A retired identity is not restored.
- Both actions require human approval recorded in `LOG/`.
- An agent cannot suspend or retire itself.

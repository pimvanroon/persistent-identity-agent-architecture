# Second repository install trial

Date: 2026-12-27

This trial followed `docs/development/SETUP_NEW_REPOSITORY.md`.

## What was copied

Into `second-repository-trial/`:

- `CLAUDE.md`
- `skills/`
- `.claude/`
- `policy/`
- `docs/`
- `scripts/`
- `.gitignore`
- `.gitattributes`
- a fresh `claude.tasks.yaml` from `docs/examples/claude.tasks.template.yaml`

## What was left behind

- `agents/` from this workspace
- this workspace's `claude.tasks.yaml`
- `docs/backlog/protocol.tasks.yaml`

## Checks

- `CLAUDE.md` present
- `skills/identity/SKILL.md` present
- `.claude/skills/identity/SKILL.md` present
- setup guide and both sync/conformance scripts present
- source `agents/` were not copied
- source protocol backlog was not copied

## Lesson

Do not place the target repository inside this workspace's `docs/` tree. Copying `docs/` into a nested folder recopies the trial into itself and can exceed Windows path limits.

The trial copy can be deleted after review. This report is the durable record.

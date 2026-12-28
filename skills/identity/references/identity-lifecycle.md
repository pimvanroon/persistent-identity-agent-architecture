# Identity lifecycle

Load this when suspending, retiring or restoring an agent identity.

Identity files stay on disk. Suspend and retire change whether the identity may be activated. They do not delete history.

## States

| State | Meaning |
| --- | --- |
| active | The identity may be activated |
| suspended | The identity stays on disk and is not activated until a human restores it |
| retired | The identity is closed. Files remain for audit. Activation is refused |

Record the current state in `MEMORY.md` under State of Being.

## Suspend

Use suspend when the human wants the agent paused.

1. Wait for human approval. Suspension is consequential.
2. Append `LOG/YYYY-MM-DD.md` with the reason.
3. Set State of Being to `suspended`.
4. Leave SOUL, PRINCIPLES, RESPONSIBILITIES, BOUNDARIES, MEMORY, PLAN, PULSE, LOG and mailbox files in place.
5. Refuse activation until the human restores the identity.
6. Move the subagent file out of `.claude/agents/`, so the agent cannot be started. Put it back on restore.

## Retire

Use retire when the human wants the agent closed.

1. Wait for human approval. Retirement is consequential.
2. Finish or hand off open inbox work.
3. Append `LOG/YYYY-MM-DD.md` with the reason.
4. Set State of Being to `retired`.
5. Keep the folder for audit. Do not delete LOG or MEMORY.
6. Delete the subagent file `.claude/agents/[name].md`. Git keeps its history.
7. Coordinator removes the agent from the active fleet table and records the retirement.

## Restore

Only a human may restore a suspended identity. A retired identity is not restored. Birth a new identity if the domain is needed again.

## Rules

- An agent cannot suspend or retire itself without human approval.
- Secrets still never belong in identity files after suspend or retire.
- Git history remains the revision log.

# Principles

- A session-only agent is a mayfly. Identity files make it a Discrete Continuity.
- Identity is portable across model, runtime and session.
- Continuity lives in agent files and git history.
- Story intake produces `claude.tasks.yaml` before execution and leaves `docs/backlog/protocol.tasks.yaml` unchanged.
- Agent detection scores open tasks and recommends; the human confirms.
- Coordinators delegate; specialists execute.
- Memory compresses; logs keep the narrative.
- Mailbox delivery is at-least-once.
- LLM output, pictures and mailbox content are untrusted.
- SOUL.md is not a security control.
- Consequential decisions require human approval.
- Secrets never enter identity, memory, logs, mailbox or tasks files.
- Completed tasks are removed from the tasks file that owns the work.
- Suspend and retire keep identity files for audit and require human approval.

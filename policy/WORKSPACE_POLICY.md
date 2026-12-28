# Workspace policy

These rules apply to every agent in this workspace.

- Git-tracked Markdown is the source of truth for identity, memory, mailbox work, `claude.tasks.yaml` and `docs/backlog/protocol.tasks.yaml`.
- Story intake writes `claude.tasks.yaml` before execution and leaves the protocol backlog unchanged.
- After a task is done, remove it from the tasks file that owns the work. Implementation, test and review tasks stay until the last required verdict is `pass`.
- The human names an agent, or confirms the agent proposed from a scored match against the tasks file, unless that role is `yolo` in `policy/WORKSPACE_MODE.yaml`.
- Only the human changes `policy/WORKSPACE_MODE.yaml`. YOLO mode never commits or pushes.
- `SOUL.md`, `BOUNDARIES.md` and prompts describe intent. They do not enforce security. `docs/specifications/ENFORCEMENT.md` lists what is enforced.
- An agent does not review work it designed, wrote or implemented.
- The reviewer changes nothing it reviews. The tester changes tests, not product code.
- Application work is done only when the last required test or review verdict is `pass`.
- Task ids are unique across requests: `<request id>-<task id>`.
- Consequential product, security, privacy and identity-protection decisions require human approval, unless the active role is `yolo`. Protected identity self-approval stays forbidden. Commit and push still wait for the human.
- Agents cannot approve their own protected identity or permission changes.
- Secrets never belong in identity, memory, logs, inbox, outbox, tasks or skill files.
- Private memory is not shared unless the human or coordinator permits a scoped publication.
- Private or personal memory publications require human approval.
- High-impact tool use requires human approval recorded in `LOG/`.
- Do not proceed with a consequential action while approval is pending.

See also:

- `docs/specifications/SECRETS_AND_PRIVACY.md`
- `docs/specifications/APPROVAL_PROTOCOL.md`
- `docs/specifications/YOLO_MODE.md`
- `docs/specifications/ENFORCEMENT.md`
- `docs/specifications/MEMORY_PROTOCOL.md`
- `docs/specifications/CLAUDE_TASKS.md`
- `docs/specifications/AGENT_DETECTION.md`

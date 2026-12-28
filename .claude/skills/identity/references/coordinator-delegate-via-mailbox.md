# Coordinator: Delegate via Mailbox Pattern

When delegating a task to a specialist agent:

1. Read `claude.tasks.yaml`, or `docs/backlog/protocol.tasks.yaml` for protocol backlog, and select the appropriate agent for the task
2. Write the task to the agent's inbox: `agents/[name]/inbox/YYYY-MM-DD-[topic].md`.
   Use the envelope in `mailbox-envelope.md`, with id `[request id]-[task id]`
3. Start the subagent of that name from `.claude/agents/` and give it the inbox file path.
   If there is none, start a general subagent and prompt it to load its identity and read the inbox file
4. The subagent posts its result to its outbox
5. When the subagent completes, read the outbox, draw conclusions, and take follow-up
   steps (repeat with the same or another agent, escalate, or deliver the answer to
   the human)

For a review, pick a specialist that did none of the reviewed tasks and name those tasks in
`reviews`. Always start a new subagent for it, so the reviewer does not share the author's
context. If every specialist took part, ask the human to review.

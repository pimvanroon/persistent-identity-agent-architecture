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

For a review, name the judged tasks in `reviews` and always start a new subagent, so the
reviewer does not share the author's context. Reviews go to `reviewer`. A security review goes
to `security` and an architecture review may go to `architect`, when that agent did none of the
reviewed tasks. Their completed reviews carry a `verdict` too. If nobody qualifies, ask the human
to review.

## Build, test, review

Application work goes through `developer`, then `tester`, then `reviewer`, one task each.

1. Give `tester` a task with kind `work`, the acceptance criteria and the developer's task id.
   Skip it only for a small change, and note the reason in `source.notes` of the tasks file.
2. Give `reviewer` a task with kind `review`. `reviews` names the developer's task, and the
   tester's task when tests were written.
3. Read the `verdict` of each result.
   - `pass`: continue with the next step.
   - `changes-needed`: give `developer` a new task that names the result file and the findings.
     Then assign a new test task, a new review task, or both. A failed test needs a new test
     run before the review.
4. Every follow-up task gets a new task id that this request never used, also not for a task
   that was already removed. Add it to the tasks file.
   A planned test or review task that was never sent keeps its id. Update its `reviews`.
5. A new review names every task whose work it judges, including the earlier ones.
6. The request is done only when the last required verdict is `pass`. Until then, set finished
   tasks to `done` and keep them in the tasks file, so ids and `reviews` stay readable. Remove
   them together afterwards. After two rounds of `changes-needed` on the same finding, ask the
   human.

A result with status `blocked` has no verdict. Resolve the blocker, then assign the task again
under a new id.

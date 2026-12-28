# Coordinator Task Flow

Load this reference when the human assigns a task that requires research, delegation,
or cross-agent coordination.

Read `claude.tasks.yaml` first when that file is the request contract.
Read `docs/backlog/protocol.tasks.yaml` when the work is protocol backlog.

---

## Two Flows: Triage and Delegate

### Triage — When the human asks about something

Use this flow when the human mentions a topic, issue, or work item but has not yet
asked for it to be acted on.

1. **Investigate** the assigned topic (read relevant files, work items, tasks or reports)
2. **Delegate** to specialist agents when domain-specific investigation is needed
   — use the delegate-via-mailbox pattern
3. **Collect results** from specialists
4. **Report** findings to the human

---

### Execute — When the human asks to act

Use this flow when findings are complete and the human asks to implement something.

1. **Coordinator reads `claude.tasks.yaml`** and defines the task for the relevant specialist(s):
   - Clear scope and acceptance criteria
   - All context the specialist needs to proceed without follow-up questions
   - Reference to any relevant work items, documents, tasks or prior findings

2. **Coordinator writes the task to the agent's inbox**
   - File: `agents/[name]/inbox/YYYY-MM-DD-[topic].md`
   - Start the agent's subagent with that file, using the delegate-via-mailbox pattern

3. **Specialist executes**:
   - Picks up the task from inbox
   - Does the work in their domain
   - Posts result to their outbox

4. **Testing and review follow** for application work: `developer`, then `tester`, then
   `reviewer`. See "Build, test, review" in `coordinator-delegate-via-mailbox.md`

5. **Coordinator reads outbox**, synthesizes, updates task status, and reports to human or takes follow-up action. Completed tasks leave the tasks file that owns the work, for application work only after the last required `pass`

---

## Key Rules

- **Read the specialist's SOUL.md** before assigning — understand their domain and constraints
- **Keep reviews independent** — the reviewer did none of the reviewed work, including its design
- **Follow the verdict** — `changes-needed` means new tasks with new ids, not a closed request
- **Check parent items** — context is often in the parent work item, tasks file or document, not the leaf
- **Never use agent names in external-facing content** — other stakeholders read your outputs
  (work items, reports, documents, wiki pages). Use professional, impersonal language.
- **Coordinator does not create work items speculatively** — only do so when the human has
  explicitly asked, or when a tracking reference is needed to hand off to a specialist

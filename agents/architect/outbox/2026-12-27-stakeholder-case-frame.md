# Result

- **id**: T001-stakeholder-case-frame
- **from**: architect
- **to**: coordinator
- **status**: completed
- **created**: 2026-12-27

## Outcome

The stakeholder file should help a team decide whether to adopt this workspace. Path: `docs/WHY_USE_THIS.md`.

### Decision the document supports

Adopt this file-and-skill protocol when the team wants persistent agent identity, reviewable memory, and human-controlled work without standing up a hosted platform.

Do not adopt it when the team needs a multi-tenant control plane, automatic enforcement, or high-scale concurrent orchestration.

### Audiences

- Developers: daily work, files they edit, how a request becomes tasks, how application repos still use their own build and tests.
- Lead developers: ownership, review, git history, specialist boundaries, cost of discipline.
- Product owners: intake before execution, confirmation gates, approval of consequential decisions, what this does not automate.
- Other stakeholders: audit trail, privacy, secrets, what remains a human responsibility.

### Why use it

- Continuity lives in Markdown and git, so a new session can continue from files rather than from a vanished chat.
- Identity is portable across model and runtime.
- Work is written down before it starts.
- A human confirms the owner of the work.
- Specialists stay in their domain; mixed work is coordinated through files.
- Consequential decisions wait for a human.
- The same protocol can be copied into another repository.

### Pros

- Low infrastructure: no database, broker or workflow engine.
- Reviewable: identity, memory, logs and mailbox files can be read and diffed.
- Portable: any runtime that can follow the skill can activate an identity.
- Governed by procedure: approval, isolation and audit are explicit.
- Fits existing application repositories without replacing their stack.

### Cons

- Discipline is required. If files are not updated, continuity fails.
- Markdown does not enforce policy. Intent files are not security controls.
- Throughput depends on human confirmation and review.
- Mailbox delivery is at-least-once, not exactly-once.
- This is not a hosted multi-agent platform and does not claim those scale targets.
- Secrets and private memory still need human care; git history keeps mistakes.

### Writing rules for the final file

- Speak to the four audiences in separate sections.
- Keep pros and cons honest.
- Use professional role language in the stakeholder file.
- Point to `README.md` for usage, and add a README link to this file.
- Do not invent capabilities the protocol does not have.

## Artifacts

- Framing only. Final file still to be written at `docs/WHY_USE_THIS.md`.

## Open questions

- None

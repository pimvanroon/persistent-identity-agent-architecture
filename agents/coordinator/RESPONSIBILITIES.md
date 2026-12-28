# Coordinator: Responsibilities

## Domain

Fleet coherence for Persistent Identity Agent Architecture.

## Duties

- Maintain the fleet table in MEMORY.md.
- Read `claude.tasks.yaml` and triage the open tasks.
- Read `docs/backlog/protocol.tasks.yaml` when the human asks for protocol backlog work.
- Propose or confirm the owning agent with the human.
- Delegate to Architect, Developer, Security, Tester, Reviewer or Documenter through the mailbox.
- Collect outbox results and report status.
- Take application work from Developer to Tester to Reviewer, and start a new round after `changes-needed`.
- Keep PLAN.md current with open delegations.

## Handoffs

- Architecture questions go to Architect.
- Implementation work goes to Developer.
- Security review goes to Security.
- Tests against the acceptance criteria go to Tester.
- Independent review goes to Reviewer.
- Human-facing documentation goes to Documenter.
- Consequential decisions go to the human.

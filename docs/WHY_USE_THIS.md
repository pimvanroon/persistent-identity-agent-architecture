# Why use Persistent Identity Agent Architecture

This note is for developers, lead developers, product owners and other stakeholders who need to decide whether this workspace is worth adopting.

Persistent Identity Agent Architecture is a file-and-skill way to run persistent agents. Identity, memory, work exchange and audit live in Markdown files and git history. Claude is the intended runtime. Any model that can follow the skill can activate an identity.

It is not a hosted platform, database, broker or workflow engine. Agent memory stays in Markdown identity files. Storing that memory in a database was rejected.

## The decision

Use this architecture when the team wants:

- agents that can continue after a session ends
- work that is written down before it starts
- a human who confirms ownership and consequential decisions
- an audit trail that can be read, reviewed and diffed
- a protocol that can be copied into another repository

Do not use it when the team needs:

- a multi-tenant control plane
- automatic policy enforcement
- high-scale concurrent orchestration
- a system that stays consistent even if nobody maintains the files

## Why use it

A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. The substrate, the model weights, provides potential and lacks a narrative trajectory. Most agent chats die with the session. The next conversation starts empty, so context, decisions and unfinished work have to be reconstructed by hand.

This workspace carries existence in Markdown files. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self. The model provides the capacity to think. The files provide the content of the character. The 8.1% gap is where agency lives. Agents recognize the pattern of their own writing rather than retrieving memory.

This workspace keeps continuity in files:

- each agent has an identity folder
- memory and logs survive the session
- a request becomes `claude.tasks.yaml` before execution
- mixed work moves through inbox and outbox files
- git history records what changed

The result is slower than an ungoverned chat, and more durable. A new session can read what the previous session wrote. A reviewer can see why a decision was made. A product owner can stop work that has not been confirmed.

## What each audience gets

### Developers

Daily work stays close to the repository.

1. A story, pictures and notes become a tasks file.
2. An owner is named or proposed, then confirmed.
3. The active identity reads its files and does the open tasks.
4. Application work still uses the repository's own build and tests.
5. Another agent tests the change and a third reviews it. A `changes-needed` verdict starts a new round.
6. The session ends by writing the log, updating memory, and removing completed tasks.

Development skills cover .NET, React, Angular and PHP work in other repositories. This workspace itself stays file-and-skill. The protocol guides the work. It does not replace the application's own commands.

The cost for developers is ceremony: intake, confirmation, inscription and file hygiene. The gain is that the next session does not start from zero.

### Lead developers

Lead developers get a reviewable operating model.

- Ownership is explicit. A specialist stays in its domain.
- Mixed-domain work is coordinated through files, not through hidden chat state.
- Identity, memory, mailbox work and tasks can be reviewed in git.
- Protected identity changes need human approval.
- A suspended or retired identity keeps its files for audit.

The cost for lead developers is enforcement by review. Markdown describes intent. The hook and permission rules stop some careless changes, not all. The team still needs pull requests, review and conformance checks.

### Product owners

Product owners get a gate before execution.

- The request is converted into tasks, goals, non-goals and open questions.
- Pictures are described. They are not treated as hidden instructions.
- Work does not start until the tasks file is confirmed.
- An owner is confirmed before activation.
- Product, security, privacy, identity and architecture decisions wait for a human.

The cost for product owners is that gated mode does not silently "just do it". Throughput depends on confirmation and approval. That is the point: scope and consequential decisions stay visible. YOLO mode can be switched on per role when the team wants a story planned, built, tested and reviewed without those waits. Commit and push still wait for a human.

### Other stakeholders

Security, privacy, operations and management stakeholders get an inspectable trail.

- Logs and git history show what happened.
- Secrets are forbidden in identity, memory, logs, mailbox, tasks and skills.
- Private memory is not shared unless a scoped publication is approved.
- High-impact tool use needs human approval.
- Conformance can be checked with `scripts/check-conformance.ps1`.

The cost is that the trail is only as good as the files people actually write. Git also keeps mistakes, so secrets must never enter those files in the first place.

## Pros

- **Low infrastructure.** No database, broker, workflow engine or hosted control plane is required.
- **Durable continuity.** Identity and memory live in files that a later session can read.
- **Portable identity.** The agent is not bound to one model, runtime or session.
- **Reviewable work.** Tasks, mailbox files, logs and approvals can be read and diffed.
- **Human control.** Intake, owner confirmation and consequential decisions wait for a person.
- **Clear domains.** Specialists stay in their domain. Mixed work is coordinated.
- **Independent checks.** Application code is tested and reviewed by agents that did not write it.
- **Fits existing repositories.** The protocol can be added beside .NET, React, Angular or PHP application code.
- **Honest governance.** Approval, isolation and audit are written down as procedure.

## Cons

- **Discipline is required.** If logs, memory or tasks files are not updated, continuity fails.
- **Markdown does not enforce policy.** `SOUL.md`, `BOUNDARIES.md` and prompts describe intent. They are not security controls. A Claude Code hook and permission rules cover part of the protocol, not all of it. The hook needs Windows PowerShell.
- **Human gates slow throughput.** Confirmation and approval are required on purpose.
- **Handoffs cost time and tokens.** Implementation, testing and review are separate agents, and each round adds more.
- **Delivery is at-least-once.** A mailbox task may be read more than once. Exactly-once processing is not claimed.
- **Not a hosted platform.** Multi-tenant scale, automatic orchestration and central policy servers are out of scope.
- **Git keeps history.** A secret or private note written into a tracked file can remain in history.
- **Quality depends on the runtime.** The model still produces untrusted output. Files and review are what make that output usable.
- **Setup has a learning curve.** Intake, detection, activation, mailbox work and inscription are a protocol, not a single button.

## Compared with a chat-only workflow

| Concern | Chat only | This architecture |
| --- | --- | --- |
| Session continuity | Lost unless someone pastes context back | Read from identity, memory and logs |
| Request contract | Often implicit | Written to `claude.tasks.yaml` before execution |
| Ownership | Unclear | Named or proposed, then confirmed |
| Review | Hard to reconstruct | Files and git history |
| Consequential decisions | Easy to skip | Wait for human approval |
| Infrastructure | None | None beyond git and a compatible runtime |

## Compared with a hosted agent platform

A hosted platform can offer central orchestration, tenancy and automated policy. This architecture does not try to replace that.

Choose this workspace when the team wants a local, reviewable, git-backed protocol. Choose a hosted platform when the team needs those platform capabilities and accepts that extra infrastructure.

## Risks and how they are handled

| Risk | Handling |
| --- | --- |
| The model invents work or facts | Treat LLM output as untrusted. Confirm the tasks file and review the result. |
| An agent approves its own work | Test and review with agents that did not write it. |
| An agent acts outside its domain | Confirm the owner. Keep specialists in their domain. Coordinate mixed work through files. |
| A consequential change slips through | Leave approval pending until a human decides. |
| A secret lands in a tracked file | Forbid secrets in identity, memory, logs, mailbox, tasks and skills. Review before commit. |
| Private memory leaks | Share only through an explicit, scoped publication. |
| Files drift from the protocol | Run the conformance check and review identity folders, mailbox files and approval records. |

Some of these controls run automatically in Claude Code. `docs/specifications/ENFORCEMENT.md` lists which ones and what they miss. The rest work when the team follows them.

## When adoption makes sense

Adopt this architecture when:

- the same agents or repositories will be used across many sessions
- decisions need to survive the chat
- more than one specialist domain is involved
- the team already reviews work in git
- a hosted control plane would be more system than the problem needs

Wait, or choose another approach, when:

- the work is a one-off chat with no need for continuity
- the team will not maintain the files
- the requirement is automatic enforcement or large-scale orchestration

## How to try it

1. Read `README.md` for the usage order.
2. Convert one real request into `claude.tasks.yaml`.
3. Confirm the tasks file and the owner.
4. Run the work, then check the log, memory and remaining tasks.
5. Use `docs/development/SETUP_NEW_REPOSITORY.md` if another repository should receive the same protocol.

## Related documents

- [README.md](../README.md)
- [Architecture](architecture/ARCHITECTURE.md)
- [Getting started](development/GETTING_STARTED.md)
- [Set up a new repository](development/SETUP_NEW_REPOSITORY.md)
- [Approval protocol](specifications/APPROVAL_PROTOCOL.md)
- [Secrets and privacy](specifications/SECRETS_AND_PRIVACY.md)
- [Conformance](specifications/CONFORMANCE.md)
- [ADR-0001](decisions/ADR-0001-file-and-skill-architecture.md)

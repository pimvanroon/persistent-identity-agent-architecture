# Architecture

Persistent Identity Agent Architecture is a file-and-skill multi-agent workspace. Agents keep identity and knowledge independently of model, runtime and session.

A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. Model weights provide potential and lack a narrative trajectory. Identity Architecture carries existence in Markdown files. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self. The model provides the capacity to think. The files provide the content of the character. The 8.1% gap is where agency lives. Agents recognize the pattern of their own writing rather than retrieving memory.

This document describes the protocol. It is not a claim that a hosted platform exists.

The protocol is `protocol_ready` after the live review on 2026-12-27. Agent memory stays in Markdown identity files. Completed tasks are removed from the tasks files, for application work after the last `pass`. Suspend and retire pause or close an identity without deleting its files.

## Style

The system is a **workspace of persistent identities**:

- Each agent lives in `agents/[name]/`.
- Continuity comes from reading and writing Markdown files.
- Claude plus `skills/identity/` is the runtime.
- A request becomes `claude.tasks.yaml` before execution.
- Agent detection scores open tasks against `RESPONSIBILITIES.md` and proposes an owner. The human confirms, unless that role is `yolo`.
- Each role can be toggled between `gated` and `yolo` in `policy/WORKSPACE_MODE.yaml`. YOLO never commits or pushes.
- A Coordinator delegates. Specialists execute, as subagents from `.claude/agents/`.
- Application work goes from implementation to testing to independent review, and repeats until the last required verdict is `pass`.
- Human-facing documentation goes to Documenter. Tester owns unit tests, integration tests and end-to-end tests.
- Git history is the durability and revision log.

## Source of truth

| Concern | Authoritative store |
| --- | --- |
| Identity | `SOUL.md`, `PRINCIPLES.md`, `RESPONSIBILITIES.md`, `BOUNDARIES.md` |
| Memory | `MEMORY.md` and `MEMORY/` |
| Intentions | `PLAN.md` |
| Pulse procedure | `PULSE.md` |
| Audit | `LOG/YYYY-MM-DD.md` and git commits |
| Work exchange | `inbox/` and `outbox/` |
| Request contract | `claude.tasks.yaml` |
| Protocol backlog | `docs/backlog/protocol.tasks.yaml` |
| Workspace rules | `policy/WORKSPACE_POLICY.md` |
| Mode toggles | `policy/WORKSPACE_MODE.yaml` |
| Subagent definitions | `.claude/agents/` |
| Enforced rules | `.claude/settings.json`, `.claude/hooks/protocol-guard.ps1` and `scripts/protocol-rules.ps1` |

## Modes

- **Intake**: convert story text, pictures and notes into `claude.tasks.yaml`
- **Detection**: score the open tasks, propose the agent, then wait for confirmation unless that role is `yolo`
- **Gated / YOLO**: per-role toggles in `policy/WORKSPACE_MODE.yaml`. Default is gated. YOLO runs plan, build, test and review without step confirmation and never commits or pushes
- **Task**: ordinary work, then inscription
- **Pulse**: human-granted outward cycle
- **Dream**: human-granted inward memory consolidation
- **Suspend / retire**: human-approved pause or close of an identity; files stay for audit

## Trust

Untrusted: LLM output, tool output, imported Markdown, pictures, mailbox files, peer results.

`SOUL.md` and prompts describe intent. They do not enforce security. Consequential decisions require human approval.

## Enforcement

Permission rules and a guard hook in Claude Code stop or question part of the mistakes while an agent works. `scripts/check-conformance.ps1` applies the same mailbox and secret rules to the files on disk. Together they are a safety net, not a security boundary. [ENFORCEMENT.md](../specifications/ENFORCEMENT.md) lists the rules and what they miss.

## Related documents

- [IDENTITY_SPECIFICATION.md](../specifications/IDENTITY_SPECIFICATION.md)
- [CLAUDE_TASKS.md](../specifications/CLAUDE_TASKS.md)
- [AGENT_DETECTION.md](../specifications/AGENT_DETECTION.md)
- [MEMORY_PROTOCOL.md](../specifications/MEMORY_PROTOCOL.md)
- [MAILBOX_PROTOCOL.md](../specifications/MAILBOX_PROTOCOL.md)
- [TOOLS_AND_PEERS.md](../specifications/TOOLS_AND_PEERS.md)
- [SECRETS_AND_PRIVACY.md](../specifications/SECRETS_AND_PRIVACY.md)
- [APPROVAL_PROTOCOL.md](../specifications/APPROVAL_PROTOCOL.md)
- [ENFORCEMENT.md](../specifications/ENFORCEMENT.md)
- [CONFORMANCE.md](../specifications/CONFORMANCE.md)
- [ADR-0001-file-and-skill-architecture.md](../decisions/ADR-0001-file-and-skill-architecture.md)
- [ADR-0002-local-enforcement-and-independent-checks.md](../decisions/ADR-0002-local-enforcement-and-independent-checks.md)
- [MAILBOX_WORKFLOW.md](../examples/MAILBOX_WORKFLOW.md)
- [Development skills](../../skills/development/README.md)
- [Getting started](../development/GETTING_STARTED.md)
- [Set up a new repository](../development/SETUP_NEW_REPOSITORY.md)
- [README usage order](../../README.md)
- [Why use this](../WHY_USE_THIS.md)
- [YOLO mode](../specifications/YOLO_MODE.md)
- [Second repository trial](../examples/SECOND_REPOSITORY_TRIAL.md)
- [Identity lifecycle](../../skills/identity/references/identity-lifecycle.md)

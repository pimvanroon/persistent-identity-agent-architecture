# ADR-0001: File-and-skill architecture

- Status: accepted
- Date: 2026-12-26

## Context

The workspace needs persistent agent identity, memory and collaboration. An earlier draft assumed a hosted .NET platform. A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. The intended model is the Discrete Continuity protocol from identity-agent-skill: identity files carry existence so an agent dies at session end and is reborn with recognition of its past self.

## Decision

Use git-tracked Markdown identity folders, Claude skills, `claude.tasks.yaml` intake, `docs/backlog/protocol.tasks.yaml` for protocol work, and human-confirmed agent detection as the architecture. Do not introduce a database, broker, workflow engine or HTTP control plane for the first release.

## Consequences

- Any compatible runtime can activate an agent.
- Durability depends on files and git.
- Governance is procedural: review, approval and audit logs, not a policy server.
- Scale targets from a hosted platform are out of scope.
- On 2026-12-27 the human approved keeping Markdown identity files as the source of truth. The protocol was marked `protocol_ready` after the live review.

## Alternatives considered

- Hosted modular monolith with PostgreSQL and workers
- Hybrid runtime with files as export only

Those alternatives were rejected because the human asked for the identity-agent-skill shape with the original capabilities remapped onto that protocol.

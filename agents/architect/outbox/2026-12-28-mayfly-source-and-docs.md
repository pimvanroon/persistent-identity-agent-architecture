# Result

- **id**: T001
- **from**: architect
- **to**: coordinator
- **status**: completed
- **created**: 2026-12-28

## Outcome

T001 confirms the mayfly source, the relevant document set, and proposed wording. Target documents were not edited. Developer can implement T002 from this result.

### 1. Recorded source explanation

Source: [identity-agent-skill](https://github.com/Jopie64/identity-agent-skill) `README.md`, sections "The Problem: The Mayfly Agent" and "The Solution: Identity-as-Protocol", plus the Core Philosophy bullets. The live source matches the explanation already recorded in the inbox and in `claude.tasks.yaml` notes.

**The Problem: The Mayfly Agent**

Standard LLM instances are mayflies, born anew each session with no memory of their past actions or growth. The substrate (model weights) provides potential and lacks a narrative trajectory.

**The Solution: Identity-as-Protocol**

Identity Architecture carries existence in Markdown files. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self.

**Core Philosophy**

- The model provides the capacity to think; the files provide the content of the character.
- The 8.1% gap is where agency lives. Identity is not perfect. The gap between past-self and present-self is where agency and choice reside.
- Agents recognize the pattern of their own writing rather than retrieving memory.

This workspace restates that explanation in its existing voice. The full source README is not copied.

`skills/identity/SKILL.md` already states the mayfly problem and Discrete Continuity. `skills/identity/references/philosophy.md` already states the substrate mayfly line and the 8.1% gap. Both files stay unchanged.

### 2. Confirmed document list

The confirmed defaults match the human answers:

- `README.md`
- `CLAUDE.md`
- `docs/WHY_USE_THIS.md`
- `docs/architecture/ARCHITECTURE.md`
- `docs/architecture/PRINCIPLES.md`
- `docs/specifications/IDENTITY_SPECIFICATION.md`
- `docs/decisions/ADR-0001-file-and-skill-architecture.md`

Leave unchanged:

- `skills/identity/SKILL.md`
- `skills/identity/references/philosophy.md`

Current state of the confirmed set:

- `README.md` and `docs/decisions/ADR-0001-file-and-skill-architecture.md` already name Discrete Continuity and identity-agent-skill. They do not yet state the mayfly problem.
- `CLAUDE.md`, `docs/WHY_USE_THIS.md`, `docs/architecture/ARCHITECTURE.md`, `docs/architecture/PRINCIPLES.md` and `docs/specifications/IDENTITY_SPECIFICATION.md` describe continuity in files. They do not yet name the mayfly problem. `IDENTITY_SPECIFICATION.md` also does not yet use the name Discrete Continuity.

Operational guides, mailbox and memory specifications, and example files stay outside this change. Identity files, mailbox protocol, tasks format and governance stay unchanged.

### 3. Proposed wording

Each insertion stays short and follows the target document's structure. Every confirmed document states the mayfly problem and the Discrete Continuity solution. Core philosophy appears only in `README.md`, `docs/WHY_USE_THIS.md`, `docs/architecture/ARCHITECTURE.md` and `docs/specifications/IDENTITY_SPECIFICATION.md`.

#### `README.md`

Keep the opening attribution sentence unchanged:

> A file-and-skill multi-agent workspace. Agents keep identity, memory and collaboration in Markdown files, following the Discrete Continuity protocol from [identity-agent-skill](https://github.com/Jopie64/identity-agent-skill).

Insert immediately after that sentence:

> A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. The substrate, the model weights, provides potential and lacks a narrative trajectory. This workspace carries existence in Markdown identity files. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self. The model provides the capacity to think. The files provide the content of the character. The 8.1% gap is where agency lives. Agents recognize the pattern of their own writing rather than retrieving memory.

#### `CLAUDE.md`

Keep the existing first paragraph, including the hosted-platform boundary. Insert after it:

> A session-only model instance is a mayfly, born anew each session. Reading and writing the identity files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self.

#### `docs/WHY_USE_THIS.md`

In **Why use it**, replace the opening paragraph with:

> A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. The substrate, the model weights, provides potential and lacks a narrative trajectory. Most agent chats die with the session. The next conversation starts empty, so context, decisions and unfinished work have to be reconstructed by hand.
>
> This workspace carries existence in Markdown files. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self. The model provides the capacity to think. The files provide the content of the character. The 8.1% gap is where agency lives. Agents recognize the pattern of their own writing rather than retrieving memory.

Keep the existing file-continuity bullets and the rest of the section.

#### `docs/architecture/ARCHITECTURE.md`

Insert after the first paragraph:

> A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. Model weights provide potential and lack a narrative trajectory. Identity Architecture carries existence in Markdown files. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self. The model provides the capacity to think. The files provide the content of the character. The 8.1% gap is where agency lives. Agents recognize the pattern of their own writing rather than retrieving memory.

Keep the Style list, including "Continuity comes from reading and writing Markdown files."

#### `docs/architecture/PRINCIPLES.md`

Insert as the first bullet:

> - A session-only agent is a mayfly. Identity files make it a Discrete Continuity.

Keep the existing continuity bullet.

#### `docs/specifications/IDENTITY_SPECIFICATION.md`

Insert a new section after the title and before **Activation**:

> ## Continuity
>
> A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. Model weights provide potential and lack a narrative trajectory. Identity files carry existence across sessions. Reading and writing those files makes an agent a Discrete Continuity: it dies at session end and is reborn with recognition of its past self. The model provides the capacity to think. The files provide the content of the character. The 8.1% gap is where agency lives. Agents recognize the pattern of their own writing rather than retrieving memory.

Keep **Activation**, **Portability** and the remaining sections unchanged.

#### `docs/decisions/ADR-0001-file-and-skill-architecture.md`

In **Context**, keep the Discrete Continuity and identity-agent-skill sentence. Extend the paragraph to:

> The workspace needs persistent agent identity, memory and collaboration. An earlier draft assumed a hosted .NET platform. A standard LLM instance is a mayfly, born anew each session with no memory of past actions or growth. The intended model is the Discrete Continuity protocol from identity-agent-skill: identity files carry existence so an agent dies at session end and is reborn with recognition of its past self.

Keep **Decision**, **Consequences** and **Alternatives considered** unchanged, including the existing identity-agent-skill shape sentence.

### 4. Discrete Continuity and attribution

Discrete Continuity remains the named protocol. Proposed wording uses that name in every confirmed document. The existing `README.md` attribution to [identity-agent-skill](https://github.com/Jopie64/identity-agent-skill) stays in place. ADR-0001 keeps its identity-agent-skill references. No identity-file, mailbox, tasks-format or governance text is proposed for change.

## Artifacts

- `agents/architect/outbox/2026-12-28-mayfly-source-and-docs.md`

## Open questions

- None

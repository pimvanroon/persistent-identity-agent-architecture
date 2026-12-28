# Example mailbox workflow

This is the reference path for one human request. The sample files live in this folder so the live agent inboxes stay clean until a real task is assigned.

## 1. Human request

The human converts the story into `claude.tasks.yaml`.

Sample tasks file: [architecture-review.claude.tasks.yaml](architecture-review.claude.tasks.yaml)

Detection proposes Coordinator because the request needs Architect review. After confirmation, Coordinator asks Architect to review whether a proposed change keeps identity files as the source of truth.

## 2. Coordinator loads identities

Coordinator activates, reads `agents/architect/SOUL.md`, and writes a task.

Sample inbox task: [coordinator-to-architect-task.md](coordinator-to-architect-task.md)

## 3. Architect executes

Architect activates, reads the inbox task, writes a result, and would move the processed inbox file to `inbox/processed/2026-12-26/`.

Sample outbox result: [architect-review-result.md](architect-review-result.md)

## 4. Coordinator reports

Coordinator reads the outbox result and writes a status report.

Sample report: [coordinator-status-report.md](coordinator-status-report.md)

## 5. Human approval

The change is consequential because it would alter architecture. Coordinator does not treat the recommendation as decided until the human approves. On 2026-12-27 the human approved rejection of database memory.

Sample approval record: [human-approval.md](human-approval.md)

## Application work

This sample has one specialist. Application code goes through `developer`, `tester` and `reviewer`, and a `changes-needed` verdict starts a new round. A request with one failed test looks like this:

| Step | Agent | Task | Kind | Reviews | Verdict |
| --- | --- | --- | --- | --- | --- |
| 1 | `developer` | T001 implement | `work` | | |
| 2 | `tester` | T002 test | `work` | | `changes-needed` |
| 3 | `developer` | T004 fix | `work` | | |
| 4 | `tester` | T005 test again | `work` | | `pass` |
| 5 | `reviewer` | T003 review | `review` | T001, T002, T004, T005 | `pass` |

The planned review T003 was not sent before step 5, so it keeps its id. In the mailbox every id is written in full, such as `2026-12-29-add-export-T004`. The tasks stay in `claude.tasks.yaml` until the last `pass`. See "Build, test, review" in `skills/identity/references/coordinator-delegate-via-mailbox.md`.

## Checks

- Story intake produced `claude.tasks.yaml` before execution
- Intake recorded goals, non-goals, open questions, target repository and suggested agents
- The human confirmed Coordinator
- Specialist identity was read before assignment
- Mailbox files use the envelope fields
- Coordinator report does not expose private memory
- Human approval is required before the decision is closed
- The live run on 2026-12-27 recorded the human approval

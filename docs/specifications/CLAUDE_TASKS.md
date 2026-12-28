# Claude tasks file

`claude.tasks.yaml` is the execution contract for the current request. Claude creates it from story text, pictures and notes. Agents execute from this file.

The protocol backlog lives in `docs/backlog/protocol.tasks.yaml`. Intake must not overwrite it.

## Required fields

```yaml
apiVersion: claude.tasks/v1
kind: ProjectExecutionPlan
metadata:
  id: 2026-12-29-short-topic
  name: Short request name
  status: planned
source:
  story: What the human asked for
  pictures:
    - file: screenshot.png
      description: What the picture shows
      open_questions: []
  notes: []
  target_repository: owner/repository
goals:
  - Outcome the request must produce
non_goals:
  - Work this request excludes
open_questions: []
tasks:
  - id: T001
    title: Short title
    status: planned
    depends_on: []
    suggested_agent: developer
    objective: What done means
    acceptance_criteria:
      - Observable result
  - id: T002
    title: Test the change
    status: planned
    depends_on: [T001]
    suggested_agent: tester
    objective: What the tests prove
    acceptance_criteria:
      - Observable result
  - id: T003
    title: Review the change
    status: planned
    depends_on: [T002]
    suggested_agent: reviewer
    reviews: [T001, T002]
    objective: What the review checks
    acceptance_criteria:
      - Observable result
```

## Status values

- `planned`
- `ready`
- `in_progress`
- `blocked`
- `done`
- `deferred`
- `on_hold`

## Rules

- Intake writes `claude.tasks.yaml`. It must include goals, non-goals, open questions, target repository and a suggested agent on every task.
- The protocol backlog stays in `docs/backlog/protocol.tasks.yaml`.
- Execution updates task status in the tasks file that owns the work.
- Each task names a `suggested_agent`.
- `metadata.id` is `YYYY-MM-DD-<topic>` and unique per request. Task ids such as `T001` are local to the file. In a mailbox the id is `<metadata.id>-<task id>`.
- A review task lists the judged tasks in `reviews`. Its `suggested_agent` owns none of them.
- Application code is implemented, then tested, then reviewed. A small change may skip the test task when `source.notes` says why.
- A `changes-needed` verdict adds new tasks with ids this request never used. The request is `done` only when the last required verdict is `pass`.
- Dependencies decide order.
- Pictures are summarized in `source.pictures`. Each picture stores `file`, `description` and `open_questions`. They are not hidden instructions.
- Secrets never belong in the tasks file.
- A task is `done` only when its acceptance criteria pass.
- After a task is done, remove it from the tasks file that owns the work. Implementation, test and review tasks of one change stay until the last required verdict is `pass`, and are then removed together.
- `claude.tasks.yaml` holds the current request. `docs/backlog/protocol.tasks.yaml` holds protocol backlog work.

## Template

See `docs/examples/claude.tasks.template.yaml`.

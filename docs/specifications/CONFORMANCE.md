# Conformance review

A reviewer can check protocol compliance without a hosted test platform. Run `scripts/check-conformance.ps1` for the file, mailbox, task id, review, pending-approval and secret checks. It reads the real mailbox files, not only the examples. The script reports pass or fail and does not change identity files. Record findings in the reviewer's `LOG/` or in a coordinator outbox report.

This checklist was filled from the live protocol run on 2026-12-27. Open boxes are rules added on 2026-12-28 that no live run has tested yet. Mailbox files created before 2026-12-29 predate the task id and review rules.

## Identity folder

For each `agents/[name]/`:

- [x] `SOUL.md`, `PRINCIPLES.md`, `RESPONSIBILITIES.md`, `BOUNDARIES.md` exist and are non-empty
- [x] `MEMORY.md`, `PLAN.md`, `PULSE.md` exist and are non-empty
- [x] `LOG/` contains at least the genesis day-file
- [x] `inbox/`, `inbox/processed/` and `outbox/` exist
- [x] Identity is not bound to a model or provider name
- [x] Protected identity files were not silently rewritten

## Intake and detection

- [x] Story text, pictures and notes were converted into `claude.tasks.yaml` before execution
- [x] Intake recorded goals, non-goals, open questions, target repository and suggested agents
- [x] The agent was named by the human or proposed from a scored match against `RESPONSIBILITIES.md` and confirmed
- [x] Mixed-domain work went to coordinator
- [x] Protocol backlog work used `docs/backlog/protocol.tasks.yaml`

## Activation

- [x] Named or confirmed agent files were read before work started
- [x] Activation was announced
- [x] Task ended with LOG inscription

## Memory

- [x] Activation loaded `MEMORY.md`, not the whole `LOG/`
- [x] Topic files live under `MEMORY/` and are indexed from `MEMORY.md` after a Dream
- [x] Sharing used an explicit mailbox publication
- [x] Another agent's private memory was not copied without approval

## Mailbox

- [x] Task and result files use the envelope fields: id, from, to, status, created
- [x] Processed inbox items moved to `inbox/processed/YYYY-MM-DD/`
- [x] Coordinator read specialist `SOUL.md` before assignment
- [x] Repeated task ids were treated as the same work
- [ ] Task ids are `<request id>-<task id>` and unique
- [ ] Every review was done by an agent that did none of the reviewed tasks
- [ ] `reviewer` only received tasks with kind `review`
- [ ] Every completed test and review result has a verdict
- [ ] Every `changes-needed` was followed by new tasks with new ids, and the last required verdict is `pass`
- [ ] A skipped test task has a reason in the tasks file

## Governance

- [ ] `/hooks` and `/permissions` show the rules from `docs/specifications/ENFORCEMENT.md`
- [ ] The `reviewer` and `tester` subagents were denied a write outside their area
- [x] `SOUL.md` was not treated as a security control
- [x] Consequential actions have a pending or completed human approval record
- [x] Agents did not approve their own protected identity or permission changes
- [x] High-impact tool use has approval recorded in `LOG/`
- [x] No secrets appear in identity, memory, logs, inbox, outbox, tasks or skills

## Example workflow

- [x] `docs/examples/MAILBOX_WORKFLOW.md` still matches the sample tasks file and envelope files
- [x] The sample approval in `docs/examples/human-approval.md` records the human decision

## Result

- Pass: every applicable box is checked
- Fail: list the missing file or broken rule and the owning agent

Live run result on 2026-12-27, before the open boxes were added: Pass. Coordinator and architect completed one mailbox cycle. The human approved rejection of database memory. `scripts/check-conformance.ps1` reported Pass.

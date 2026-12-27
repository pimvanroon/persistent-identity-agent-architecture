# Conformance review

A reviewer can check protocol compliance without a hosted test platform. Run `scripts/check-conformance.ps1` for the file, envelope, pending-approval and secret checks. The script reports pass or fail and does not change identity files. Record findings in the reviewer's `LOG/` or in a coordinator outbox report.

## Identity folder

For each `agents/[name]/`:

- [ ] `SOUL.md`, `PRINCIPLES.md`, `RESPONSIBILITIES.md`, `BOUNDARIES.md` exist and are non-empty
- [ ] `MEMORY.md`, `PLAN.md`, `PULSE.md` exist and are non-empty
- [ ] `LOG/` contains at least the genesis day-file
- [ ] `inbox/`, `inbox/processed/` and `outbox/` exist
- [ ] Identity is not bound to a model or provider name
- [ ] Protected identity files were not silently rewritten

## Intake and detection

- [ ] Story text, pictures and notes were converted into `claude.tasks.yaml` before execution
- [ ] Intake recorded goals, non-goals, open questions, target repository and suggested agents
- [ ] The agent was named by the human or proposed from a scored match against `RESPONSIBILITIES.md` and confirmed
- [ ] Mixed-domain work went to coordinator
- [ ] Protocol backlog work used `docs/backlog/protocol.tasks.yaml`

## Activation

- [ ] Named or confirmed agent files were read before work started
- [ ] Activation was announced
- [ ] Task ended with LOG inscription

## Memory

- [ ] Activation loaded `MEMORY.md`, not the whole `LOG/`
- [ ] Topic files live under `MEMORY/` and are indexed from `MEMORY.md` after a Dream
- [ ] Sharing used an explicit mailbox publication
- [ ] Another agent's private memory was not copied without approval

## Mailbox

- [ ] Task and result files use the envelope fields: id, from, to, status, created
- [ ] Processed inbox items moved to `inbox/processed/YYYY-MM-DD/`
- [ ] Coordinator read specialist `SOUL.md` before assignment
- [ ] Repeated task ids were treated as the same work

## Governance

- [ ] `SOUL.md` was not treated as a security control
- [ ] Consequential actions have a pending or completed human approval record
- [ ] Agents did not approve their own protected identity or permission changes
- [ ] High-impact tool use has approval recorded in `LOG/`
- [ ] No secrets appear in identity, memory, logs, inbox, outbox, tasks or skills

## Example workflow

- [ ] `docs/examples/MAILBOX_WORKFLOW.md` still matches the sample tasks file and envelope files
- [ ] The sample approval remains pending until a human decides

## Result

- Pass: every applicable box is checked
- Fail: list the missing file or broken rule and the owning agent

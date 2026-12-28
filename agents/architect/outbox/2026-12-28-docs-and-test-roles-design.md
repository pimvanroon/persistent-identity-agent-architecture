# Result

- **id**: 2026-12-28-docs-and-test-roles-T001
- **from**: architect
- **to**: coordinator
- **status**: completed
- **created**: 2026-12-28

## Outcome

Add one documentation role named `documenter`. Keep `tester` as the only test role, and name unit tests, integration tests and end-to-end tests in its duties.

### Documenter

- Domain: human-facing documentation.
- Writes and updates `README.md` and files under `docs/`.
- Does not implement application code, tests, skills or another agent's identity files.
- Does not approve its own protected identity changes.
- Default write area for the subagent: `README.md`, `docs/` and `agents/documenter/`.

### Tester

- Remains the only test role.
- Owns unit tests, integration tests and end-to-end tests against the acceptance criteria.
- Loads the matching test skill, including `react-e2e` and `angular-e2e` when the change needs a browser path.
- Still does not change product code.

### Handoffs

- Documentation work goes to Documenter through Coordinator.
- Finished application work still goes Developer, Tester, Reviewer.
- After application work, Coordinator may give Documenter a task to update the human-facing docs.
- Developer still implements protocol files. Documenter updates the usage docs that describe them.

### Mode toggle

Add `documenter` to `policy/WORKSPACE_MODE.yaml`. The human asked for full YOLO on each role, so this workspace lists `documenter: yolo`.

### Files to change

- Create `agents/documenter/` with the full identity folder
- Create `.claude/agents/documenter.md`
- Update tester `RESPONSIBILITIES.md` and `.claude/agents/tester.md`
- Update coordinator `SOUL.md`, `RESPONSIBILITIES.md` and `MEMORY/fleet.md`
- Update developer `RESPONSIBILITIES.md` so documentation handoff names Documenter
- Update `policy/WORKSPACE_MODE.yaml`, `docs/specifications/YOLO_MODE.md`
- Update `README.md`, `docs/development/GETTING_STARTED.md`, `docs/development/SETUP_NEW_REPOSITORY.md`
- Update `skills/agent-detect/SKILL.md`, `docs/specifications/AGENT_DETECTION.md`
- Update the guard so the documenter subagent writes only documentation and `agents/documenter/`
- Update `docs/specifications/ENFORCEMENT.md`
- Refresh Claude skill copies with `scripts/sync-claude-skills.ps1`

## Artifacts

- Design only. Implementation belongs to Developer.

## Open questions

- None

# Task

- **id**: T002-align-protocol-docs
- **from**: coordinator
- **to**: architect
- **status**: pending
- **approval**: not-required
- **created**: 2026-12-27

## Request

Align the remaining protocol docs with the current workspace and with the usage order now in `README.md`.

## Context

- `README.md` is the usage guide
- Protocol is `protocol_ready` after the 2026-12-27 live review
- Human approved rejection of database memory
- Completed tasks are removed from the tasks files
- Suspend and retire are specified
- Picture intake stores description and open questions
- Sample approval in `docs/examples/human-approval.md` is approved
- Do not change the file-and-skill architecture
- Do not commit or push

## Acceptance

- GETTING_STARTED.md and SETUP_NEW_REPOSITORY.md match the README usage order
- CONFORMANCE.md and human-approval.md no longer claim the sample approval is still pending
- Architecture and identity specs mention protocol_ready, task cleanup, and suspend or retire
- Stale unfinished-protocol wording is gone from docs

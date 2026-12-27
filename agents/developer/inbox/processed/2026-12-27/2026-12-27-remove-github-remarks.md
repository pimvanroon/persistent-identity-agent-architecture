# Task

- **id**: T001-remove-github-remarks
- **from**: coordinator
- **to**: developer
- **status**: pending
- **approval**: not-required
- **created**: 2026-12-27

## Request

Remove this project's GitHub owner and repository remarks from README, tasks files and examples.

## Context

- Known hits: `README.md`, `docs/backlog/protocol.tasks.yaml`, `docs/examples/architecture-review.claude.tasks.yaml`
- Also check the local second-repository trial copy
- Keep the identity-agent-skill attribution
- Keep the git remote
- Keep `target_repository`, using `persistent-identity-agent-architecture` without a GitHub owner
- Do not commit or push

## Acceptance

- No tracked project file contains the GitHub owner/repository remark
- README.md no longer names the private GitHub remote
- Tasks files keep a target_repository value without a GitHub owner
- The identity-agent-skill attribution remains

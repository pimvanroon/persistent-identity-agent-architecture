---
name: code-review
description: Reviews application changes for correctness, security, tests and stack conventions. Use when reviewing pull requests, diffs or completed implementation work in .NET, React, Angular or PHP repositories.
disable-model-invocation: true
---

# Code review

Review the diff against the repository, not against a generic ideal.

## Check

1. Behavior: the change does what the request asked, including error and empty states.
2. Boundaries: auth, validation and authorization happen on the server.
3. Data: queries are parameterized; migrations are reversible or explicitly one-way.
4. Contracts: API and UI shapes stay compatible, or the break is intentional and documented.
5. Tests: changed behavior has a test that would fail without the change.
6. Secrets: no credentials, private keys or personal data in source or logs.
7. Scope: unrelated refactors are absent.

## Report

```markdown
## Findings
- [severity] file:line — issue and why it matters

## Test gaps
- missing coverage

## Residual risk
- what still needs a human decision
```

Severity: blocker, should-fix, nit.

## Verification

- Findings cite files and behavior
- Security and secret issues are blockers
- The review did not approve its own untested change

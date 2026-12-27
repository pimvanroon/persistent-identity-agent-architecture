---
name: dotnet-testing
description: Writes and runs xUnit unit, integration and architecture tests for .NET. Use when adding tests, fixing failing tests, or verifying a .NET change.
disable-model-invocation: true
---

# .NET testing

Use the test framework already in the repo. Default to xUnit when creating a new test project in a repo that has none.

## What to test

- Unit: domain rules, validators, mapping, pure services
- Integration: HTTP endpoints with `WebApplicationFactory`, including auth and validation
- Persistence: queries and migrations against the database the repo uses for tests
- Architecture: layer references, only if the repo already has architecture tests

## Style

- Name tests after the behavior: `Create_rejects_missing_name`.
- Arrange, act, assert. One behavior per test.
- Do not hit production services.
- Use the repo's assertion library. Do not add a new one without need.
- Reset shared state between tests.

## Commands

```bash
dotnet test
dotnet test --filter FullyQualifiedName~FeatureName
```

## Verification

- New behavior has a test that fails without the change
- `dotnet test` passes
- Tests do not depend on secrets or live external accounts

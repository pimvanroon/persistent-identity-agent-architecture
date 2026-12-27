---
name: ci-pipelines
description: Updates CI for .NET, React, Angular and PHP repositories so restore, build, test and lint run on every change. Use when adding or fixing GitHub Actions, Azure Pipelines or similar build pipelines.
disable-model-invocation: true
---

# CI pipelines

Match the pipeline that already exists. Add jobs the repository can actually run.

## Required jobs

- Restore dependencies from lockfiles: `packages.lock.json`, `package-lock.json`, `composer.lock`
- Build
- Test
- Lint or format check when the repo already has those scripts

## Stack commands

- .NET: pin the SDK from `global.json`, then `dotnet restore`, `dotnet build --no-restore`, `dotnet test --no-build`
- React: use the Node version from `.nvmrc`, `engines` or the workflow, then `npm ci`, lint, test, build
- PHP: use the PHP version from `composer.json`, then `composer install --no-interaction --prefer-dist`, then the test script

## Rules

- Cache package downloads, not build outputs that hide failures.
- Fail the job when tests fail.
- Do not echo secrets. Use the CI secret store.
- Keep workflow permissions read-only unless a job must write.

## Verification

- Pipeline uses lockfiles and pinned runtimes
- Tests run in CI
- Secrets are referenced, not inlined

---
name: dev-workflow
description: Inspects an existing repository, follows its conventions, runs the project's build and tests, and keeps secrets out of source. Use when implementing, fixing or reviewing application code in a .NET, React, Angular or PHP repository.
---

# Development workflow

## Before editing

1. Load `stack-detect`.
2. Read the nearest README, project file and a representative existing feature.
3. Match naming, folder layout, error handling and test style already in the repo.
4. Identify the build, lint and test commands from project files or CI.

## While editing

- Change the smallest set of files that completes the request.
- Keep public contracts stable unless the task asks for a breaking change.
- Validate input at the boundary. Return the repo's existing error shape.
- Put configuration in environment or secret stores. Never commit credentials, tokens or connection strings with passwords.
- Add or update tests for the behavior that changed.

## After editing

Run the repository's own checks:

- .NET: `dotnet build` and `dotnet test`
- React: the package scripts for lint, test and build
- PHP: `composer validate`, static analysis if present, and the test script

If a check fails, fix it before reporting done. If a check cannot run, say which command was skipped and why.

## Verification

- Existing conventions were followed
- Secrets were not written into source
- Relevant tests were added or updated
- Build and tests were run, or the skip was explained

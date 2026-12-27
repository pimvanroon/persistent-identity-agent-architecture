---
name: react-testing
description: Tests React components and hooks with Vitest or Jest and Testing Library. Use when adding or fixing React unit or component tests.
disable-model-invocation: true
---

# React testing

Use the runner already in the repo: Vitest or Jest, with Testing Library.

## Style

- Query by role, label or text. Avoid test ids unless the repo uses them.
- Assert visible behavior, not implementation details.
- Mock the network at the API boundary.
- Cover loading, success, empty and error states for data views.
- Cover validation and submit for forms.

## Commands

Use the package script, for example:

```bash
npm test
npm run test -- --run
```

## Verification

- Tests fail if the behavior regresses
- The test script passes
- Tests do not call a live API

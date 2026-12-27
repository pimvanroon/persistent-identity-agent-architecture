---
name: angular-testing
description: Tests Angular components, services and forms with the repo's runner, such as Vitest, Jasmine or Jest. Use when adding or fixing Angular unit or component tests.
disable-model-invocation: true
---

# Angular testing

Use the runner already in the repo: Vitest, Jasmine, Jest, or `ng test`.

## Style

- Query by role, label or text when Testing Library is present.
- Assert visible behavior, not implementation details.
- Mock HTTP at the service or `HttpTestingController` boundary the repo uses.
- Cover loading, success, empty and error states for data views.
- Cover validation and submit for forms.

## Commands

Use the package script, for example:

```bash
npm test
ng test --watch=false
```

## Verification

- Tests fail if the behavior regresses
- The test script passes
- Tests do not call a live API

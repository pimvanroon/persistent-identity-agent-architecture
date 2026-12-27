---
name: angular-e2e
description: Writes Playwright, Cypress or Protractor-replacement end-to-end tests for Angular apps and their APIs. Use when covering user flows across the browser, routing and backend.
disable-model-invocation: true
---

# Angular end-to-end

Use the e2e tool already in the repo. Default to Playwright when adding e2e to a repo that has none and the human asked for browser coverage.

## Flows

- Cover the user path the change affects: sign in if required, navigate, act, assert the result.
- Prefer role and label selectors.
- Seed data through the API or fixtures the repo already uses.
- Keep tests independent.

## Verification

- The flow passes against the local app
- Failures include a screenshot or trace when the repo captures them

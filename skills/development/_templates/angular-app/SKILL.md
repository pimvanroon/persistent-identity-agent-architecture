---
name: angular-app
description: Builds Angular and TypeScript UI with standalone components, signals or RxJS, routing and accessible templates. Use when editing Angular components, pages, services or frontend app structure.
disable-model-invocation: true
---

# Angular app

Match the repo: Angular CLI, standalone components, NgModules, signals or RxJS.

## Components

- Follow the repo's standalone or NgModule style.
- Keep presentational components free of HTTP calls when a service already owns data.
- Use the repo's state style: signals, RxJS, or a store.
- Unsubscribe or use the repo's existing teardown pattern.
- Give `@for` or `*ngFor` a stable track or trackBy from data ids.

## TypeScript

- Type inputs, outputs and API data. Avoid `any`.
- Narrow nullable values before use.

## UI

- Use semantic HTML and labels on inputs.
- Keep keyboard access and visible focus.
- Show loading, empty and error states.
- Follow the existing Angular Material, CSS and folder layout.

## Verification

- The changed screen renders the main, empty and error states
- The existing lint, typecheck and `ng build` pass

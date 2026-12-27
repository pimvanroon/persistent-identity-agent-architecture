---
name: react-app
description: Builds React and TypeScript UI with components, hooks and accessible markup. Use when editing React components, pages, hooks or frontend app structure.
disable-model-invocation: true
---

# React app

Match the repo: Vite, Next.js, or another host already in `package.json`.

## Components

- Use function components and hooks.
- Keep server state, form state and local UI state separate.
- Lift state only when two components must share it.
- Derive values during render. Do not sync derived state in `useEffect` unless the repo already does.
- Use `useEffect` for subscriptions and external systems, and clean them up.
- Give lists stable keys from data ids.

## TypeScript

- Type props and API data. Avoid `any`.
- Narrow nullable values before use.

## UI

- Use semantic HTML and labels on inputs.
- Keep keyboard access and visible focus.
- Show loading, empty and error states.
- Follow the existing CSS, component library and folder layout.

## Verification

- The changed screen renders the main, empty and error states
- Hooks rules are respected
- Existing lint and typecheck pass

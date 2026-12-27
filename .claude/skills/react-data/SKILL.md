---
name: react-data
description: Fetches, caches and mutates API data in React. Use when loading server state, submitting mutations, or handling request errors in a React app.
disable-model-invocation: true
---

# React data

Use the data library already in the repo: TanStack Query, RTK Query, SWR, or the project's fetch wrapper.

## Reads

- Fetch in the established data layer, not ad hoc in every presentational component.
- Key caches by resource and parameters.
- Show loading and error states. Do not render stale success as if the request succeeded.
- Cancel or ignore outdated responses when the input changes.

## Writes

- Disable double submit while a mutation is in flight.
- Invalidate or update the affected queries after success.
- Surface server validation errors on the form when the API returns them.
- Keep optimistic updates only where the repo already uses them and rollback is defined.

## Verification

- Failed requests show an error state
- Successful mutations refresh the visible data
- Request code uses the shared API client

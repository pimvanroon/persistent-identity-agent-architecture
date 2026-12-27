---
name: angular-data
description: Fetches, caches and mutates API data in Angular with HttpClient, services, signals or RxJS. Use when loading server state, submitting mutations, or handling request errors in an Angular app.
disable-model-invocation: true
---

# Angular data

Use the data layer already in the repo: a typed `HttpClient` service, signals, RxJS, or a store.

## Reads

- Fetch in a service, not ad hoc in every presentational component.
- Show loading and error states.
- Cancel or ignore outdated responses when the input changes.
- Use the repo's interceptor for base URL, auth and errors.

## Writes

- Disable double submit while a mutation is in flight.
- Refresh the affected view after success.
- Surface server validation errors on the form when the API returns them.

## Verification

- Failed requests show an error state
- Successful mutations refresh the visible data
- Request code uses the shared API service

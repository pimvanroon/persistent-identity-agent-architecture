---
name: react-dotnet
description: Connects a React client to an ASP.NET Core API, including base URLs, auth, CORS, proxies and shared contracts. Use when wiring frontend calls to a .NET backend or fixing client/server integration.
disable-model-invocation: true
---

# React and .NET

## Contract

- Load `openapi-contracts` when request or response shapes change.
- Use one API client module. Centralize base URL, headers and error parsing.
- Parse ProblemDetails or the repo's error body into UI errors.

## Local development

- Use the Vite or Next proxy, or the API CORS policy already configured.
- Keep browser origins explicit. Credentialed CORS cannot use `*`.

## Auth

- Cookie auth: send credentials and the antiforgery header the API expects.
- JWT auth: attach the bearer token. Refresh using the repo's existing flow.
- Never embed API secrets in the React bundle.

## Verification

- The client calls the real endpoint paths and methods
- Auth failures are handled in the UI
- CORS or proxy settings match local run instructions

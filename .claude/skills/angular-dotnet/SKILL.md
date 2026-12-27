---
name: angular-dotnet
description: Connects an Angular client to an ASP.NET Core API, including base URLs, auth, CORS, proxies and shared contracts. Use when wiring Angular calls to a .NET backend or fixing client/server integration.
disable-model-invocation: true
---

# Angular and .NET

## Contract

- Load `openapi-contracts` when request or response shapes change.
- Use one API service. Centralize base URL, headers and error parsing.
- Parse ProblemDetails or the repo's error body into UI errors.

## Local development

- Use `proxy.conf.json` or the API CORS policy already configured.
- Keep browser origins explicit. Credentialed CORS cannot use `*`.

## Auth

- Cookie auth: send credentials and the antiforgery header the API expects.
- JWT auth: attach the bearer token through the existing interceptor.
- Never embed API secrets in the Angular bundle.

## Verification

- The client calls the real endpoint paths and methods
- Auth failures are handled in the UI
- CORS or proxy settings match local run instructions

---
name: dotnet-auth
description: Implements ASP.NET Core authentication and authorization with cookies, JWT, policies, roles and claims. Use when adding login, tokens, protected endpoints or permission checks in a .NET API or web app.
disable-model-invocation: true
---

# .NET auth

## Authentication

- Use the scheme the repo already uses: cookies for browser apps, JWT bearer for APIs.
- Validate issuer, audience, lifetime and signing key for tokens.
- Store signing keys and client secrets outside source.
- Set cookie flags: `HttpOnly`, `Secure`, and an explicit `SameSite`.
- Use the framework password hasher. Never store plaintext passwords.

## Authorization

- Protect endpoints with `[Authorize]` or `RequireAuthorization`.
- Prefer policies over scattered role string checks.
- Authorize the resource, not only the route. A user id in the URL is not proof of access.
- Deny by default. Anonymous access must be explicit.

## React clients

- Send the access token in the `Authorization` header, or rely on cookies plus CSRF as the API requires.
- Do not put long-lived secrets in browser storage.

## Verification

- Unauthenticated calls fail
- Authenticated but unauthorized calls fail
- Secrets and tokens are not logged

---
name: app-security
description: Applies application security checks for authentication, secrets, injection, XSS, CSRF and file uploads. Use when adding endpoints, forms, auth, file handling or reviewing security-sensitive code in .NET, React, Angular or PHP.
disable-model-invocation: true
---

# Application security

Server-side checks are authoritative. Client checks are convenience only.

## Rules

- Authenticate the caller, then authorize the specific action and resource.
- Validate and bind input on the server. Reject unknown or oversized payloads.
- Use parameterized queries or the ORM. Never concatenate SQL from request data.
- Encode output for the context: HTML, attribute, URL or JavaScript.
- Protect cookie sessions with CSRF tokens or SameSite plus anti-forgery middleware.
- Store password hashes with the framework hasher. Never log passwords, tokens or session ids.
- Keep secrets in environment variables or a secret store.
- Restrict uploads by type, size and storage path. Do not execute uploaded files.
- Set least-privilege CORS. Do not reflect arbitrary origins with credentials.
- Return generic auth errors. Do not reveal whether an account exists.

## Stack notes

- ASP.NET Core: use authentication middleware, authorization policies and antiforgery for cookie apps. See `dotnet-auth`.
- React: treat API data as untrusted. Do not use `dangerouslySetInnerHTML` unless the HTML is sanitized.
- PHP: see `php-security` for sessions, CSRF and upload handling.

## Verification

- Authorization is enforced on the server
- Queries are parameterized
- Secrets are absent from source and logs
- Uploads and HTML rendering are constrained

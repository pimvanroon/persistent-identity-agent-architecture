---
name: openapi-contracts
description: Keeps OpenAPI contracts aligned between ASP.NET Core APIs and clients. Use when changing request or response shapes, status codes or generated clients shared with a React or other frontend.
disable-model-invocation: true
---

# OpenAPI contracts

The API contract is the source of truth for clients.

## Workflow

1. Change the server contract and validation together.
2. Update OpenAPI metadata, examples and status codes.
3. Regenerate or update the client if the repo generates one.
4. Update React types and calls to match.
5. Keep additive changes compatible. Treat renames and removals as breaking.

## Rules

- Document required fields, enums and error responses.
- Use stable property names. Prefer camelCase JSON unless the repo uses another policy.
- Do not leak internal entity fields the client does not need.
- Version the API only in the way the repo already versions it.

## Verification

- Server, OpenAPI and client agree on the changed shape
- Breaking changes are explicit

---
name: aspnet-core
description: Builds ASP.NET Core APIs with dependency injection, middleware, validation, ProblemDetails and OpenAPI. Use when adding or changing HTTP endpoints, middleware, filters or API hosting.
disable-model-invocation: true
---

# ASP.NET Core

Match the repo: minimal APIs, controllers, or both.

## Endpoint workflow

1. Define the request and response contract.
2. Validate input before domain work.
3. Authorize the action.
4. Call application or domain services. Keep the endpoint thin.
5. Return the repo's status codes and error shape. Prefer ProblemDetails when the repo uses it.
6. Update OpenAPI metadata if the repo publishes it.

## Hosting

- Register services in DI with the narrowest lifetime that is correct. `DbContext` stays scoped.
- Put cross-cutting behavior in middleware or filters already used by the repo.
- Read configuration from `IConfiguration`. Bind options classes for grouped settings.
- Use `ILogger<T>` with message templates.
- Honor cancellation tokens on I/O.

## HTTP

- `GET` is safe. `POST` creates. `PUT`/`PATCH` update. `DELETE` removes.
- Use `201` with a location for creates when the repo does.
- Do not return stack traces to clients.

## Verification

- Invalid input is rejected at the boundary
- Authorization runs before the handler work
- Endpoint, contract and tests were updated together

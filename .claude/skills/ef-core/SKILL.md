---
name: ef-core
description: Implements EF Core models, queries, migrations and transactions. Use when changing persistence, DbContext, entities, LINQ queries or database migrations in a .NET repository.
disable-model-invocation: true
---

# EF Core

## Model changes

1. Update the entity and configuration.
2. Add a migration with a name that describes the change.
3. Review the generated migration before applying it.
4. Update seed data and tests that depend on the schema.

## Queries

- Project to DTOs in the query when the API does not need tracked entities.
- Use `AsNoTracking` for read-only queries.
- Avoid N+1 loads. Include or project the needed graph.
- Filter in the database. Do not load a table to filter in memory.
- Parameterize raw SQL. Prefer LINQ unless the repo already uses a justified raw query.

## Writes

- Keep one `DbContext` per request or unit of work.
- Save once per use case unless the repo has an explicit transaction pattern.
- Use a transaction when multiple saves must succeed or fail together.
- Handle concurrency tokens when the entity has them.

## Commands

```bash
dotnet ef migrations add <Name>
dotnet ef database update
```

Use the startup project the repo documents.

## Verification

- Migration matches the model change
- Queries are parameterized and bounded
- Tests cover the changed persistence behavior

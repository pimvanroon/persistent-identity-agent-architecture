---
name: docker-local
description: Runs local containers for .NET, React, Angular and PHP development databases, caches and app hosts. Use when a repository uses Docker, Compose, or needs a local database or cache for development.
disable-model-invocation: true
---

# Docker local

Use the repository's existing Compose file when one exists.

## Workflow

1. Read `Dockerfile`, `compose.yaml` or `docker-compose.yml`.
2. Start only the services the task needs.
3. Keep credentials in local env files that are gitignored.
4. Point the app at service names on the Compose network, and at localhost from the host.
5. Do not publish production secrets into images or Compose files.

## Typical services

- PostgreSQL, SQL Server, MySQL or MariaDB for persistence
- Redis for cache or queues
- The API or PHP app only when the repo already containerizes it

## Commands

```bash
docker compose up -d
docker compose ps
docker compose logs --tail=100
```

## Verification

- Existing Compose files were reused
- Secrets stayed out of committed files
- The app can reach the started services

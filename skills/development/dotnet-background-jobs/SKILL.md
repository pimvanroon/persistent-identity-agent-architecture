---
name: dotnet-background-jobs
description: Implements hosted services, queues and scheduled work in .NET. Use when adding background processing, workers, retries or recurring jobs in an ASP.NET Core or worker repository.
disable-model-invocation: true
---

# .NET background jobs

Use the mechanism the repo already has: `BackgroundService`, a hosted queue, Hangfire, Quartz, or a message consumer.

## Rules

- Create a DI scope for each unit of work. Do not inject scoped services into a singleton worker.
- Honor the host cancellation token.
- Make handlers idempotent. At-least-once delivery can repeat a message.
- Retry transient failures with backoff. Dead-letter or park poison messages.
- Log job id, attempt and outcome. Do not log payloads that contain secrets or personal data.
- Keep HTTP request threads free of long work. Enqueue and return.

## Verification

- Worker stops cleanly on cancellation
- Repeated delivery does not corrupt state
- Failures are retried or recorded

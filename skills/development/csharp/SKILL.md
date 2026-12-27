---
name: csharp
description: Writes modern C# with nullable reference types, async, records and analyzers. Use when editing .cs files, designing C# types, or fixing C# compiler and analyzer warnings.
disable-model-invocation: true
---

# C#

Follow the repository's language version, nullable setting and analyzer rules.

## Defaults

- Enable nullable reference types. Do not use `!` to hide a real null.
- Prefer `async`/`await` end to end. Do not block with `.Result` or `.Wait()`.
- Pass `CancellationToken` through I/O methods.
- Use `record` or immutable types for contracts. Keep entities explicit.
- Prefer `IReadOnlyList<T>` on public APIs. Return empty collections, not null.
- Dispose `IAsyncDisposable` and `IDisposable` resources.
- Use structured logging. Do not interpolate secrets into log messages.
- Catch specific exceptions. Do not swallow failures.

## Style

- Match the repo's file-scoped namespaces, usings and naming.
- Keep methods small enough to test. Extract when a method mixes I/O, mapping and policy.
- Public APIs need XML docs only when the repo already documents them.

## Verification

- Nullable warnings introduced by the change are fixed
- Async paths accept cancellation
- No secrets appear in logs or exception messages

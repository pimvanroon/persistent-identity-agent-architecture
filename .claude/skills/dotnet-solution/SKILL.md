---
name: dotnet-solution
description: Maintains .NET solutions, SDK pins, project references, central package management and build settings. Use when creating or changing .csproj, .sln, .slnx, Directory.Build.props, Directory.Packages.props or global.json.
disable-model-invocation: true
---

# .NET solution

## Inspect first

- `global.json` SDK version
- `TargetFramework` on each project
- `Directory.Build.props` and `Directory.Packages.props`
- Whether Central Package Management is enabled

## Rules

- Keep the existing target framework unless the task asks to upgrade.
- Add project references, not copied source, between layers.
- If CPM is on, put versions in `Directory.Packages.props` and omit `Version` on `PackageReference`.
- If lock files are enabled, restore so `packages.lock.json` updates.
- Test projects reference the code under test and the repo's test SDK.
- Do not commit `bin/`, `obj/` or user secrets.

## Commands

```bash
dotnet restore
dotnet build
dotnet test
```

Use `--configuration Release` when CI does.

## Verification

- Solution builds with the pinned SDK
- Package versions follow the repo's CPM or per-project style
- New projects are added to the solution

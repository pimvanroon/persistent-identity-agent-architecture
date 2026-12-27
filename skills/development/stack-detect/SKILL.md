---
name: stack-detect
description: Detects whether a repository is .NET, React, Angular, PHP, Laravel, Symfony or WordPress and loads the matching development skills. Use when starting work in an application repository or when the stack is unclear.
---

# Stack detect

Inspect the target repository before writing code. Load only the skills that match what is actually there.

Specialist skills live in `skills/development/<name>/SKILL.md`. Read those files when this table says to load them.

## Detect

| Marker | Stack | Load |
| --- | --- | --- |
| `*.sln`, `*.slnx`, `*.csproj`, `global.json` | .NET | `csharp`, `dotnet-solution` |
| `Program.cs`, `Microsoft.AspNetCore` | ASP.NET Core | `aspnet-core` |
| `DbContext`, `Microsoft.EntityFrameworkCore` | EF Core | `ef-core` |
| `package.json` with `react` or `react-dom` | React | `react-app` |
| `vite.config.*`, `next.config.*` | React app host | `react-app` |
| `angular.json`, `package.json` with `@angular/core` | Angular | `angular-app` |
| `composer.json` | PHP | `php-language`, `php-composer` |
| `laravel/framework` in `composer.json` | Laravel | `laravel` |
| `symfony/framework-bundle` in `composer.json` | Symfony | `symfony` |
| `wp-config.php`, `style.css` theme header, plugin header | WordPress | `wordpress` |
| PHP without a framework marker | Plain PHP | `php-web` |

Also load:

- `dev-workflow` for any implementation task
- `app-security` when the change touches auth, input, files or secrets
- `openapi-contracts` and `react-dotnet` when a React client talks to ASP.NET Core
- `openapi-contracts` and `angular-dotnet` when an Angular client talks to ASP.NET Core
- `angular-testing` or `react-testing` before claiming the matching UI change is done
- `php-security` for PHP request handling
- The matching test skill before claiming the change is done

## Workflow

1. Read `README`, solution or `composer.json`, and the existing folder layout.
2. Record the runtime pins: `global.json`, `TargetFramework`, Node engine, PHP constraint.
3. Find the real commands: `dotnet test`, `npm test`, `composer test`, CI workflow files.
4. Follow the repository. Add a new library only when the repo has no equivalent.
5. If this workspace is the target, keep it file-and-skill. Do not scaffold a .NET, React, Angular or PHP app here unless the human changes the architecture.

## Verification

- Stack markers were read from the repository
- Skills loaded match the detected stack
- Existing conventions were followed

# Development skills

Canonical development skills for application repositories. Claude loads the matching copies in `.claude/skills/`.

This workspace stays a file-and-skill protocol. These skills apply when working on .NET, React, Angular or PHP repositories. Work stacks are .NET, React and PHP. This PC also uses Angular. Run `scripts/sync-stack-skills.ps1` to detect stacks, and add `-Apply` to add missing skill files. It scans common folders in the user profile. For another folder, pass `-ScanRoot`. Run `scripts/sync-claude-skills.ps1` after canonical skill changes so `.claude/skills/` matches `skills/`.

## How to use

1. Confirm `claude.tasks.yaml`, or `docs/backlog/protocol.tasks.yaml` for protocol backlog work, and the active agent first.
2. Load `stack-detect` and inspect the target repository.
3. Follow the repository's existing conventions, SDK pins and test commands.
4. Load only the skills the current change needs. `developer` implements, `tester` loads the matching test skill, and `reviewer` loads `code-review`.
5. Keep secrets out of source, logs, tasks and skill files.

## Catalog

| Skill | Use when |
| --- | --- |
| `stack-detect` | Starting work in an application repository |
| `dev-workflow` | Implementing or fixing application code |
| `code-review` | Reviewing a diff or pull request |
| `app-security` | Touching auth, input, uploads or secrets |
| `docker-local` | Using Docker or Compose for local services |
| `ci-pipelines` | Changing CI builds or test jobs |
| `csharp` | Editing C# |
| `dotnet-solution` | Changing solution, project or package files |
| `aspnet-core` | Changing ASP.NET Core APIs or hosting |
| `ef-core` | Changing EF Core models, queries or migrations |
| `dotnet-auth` | Changing .NET authentication or authorization |
| `dotnet-testing` | Adding or running .NET tests |
| `dotnet-background-jobs` | Adding workers, queues or scheduled jobs |
| `openapi-contracts` | Changing API shapes shared with a client |
| `react-app` | Editing React UI |
| `react-data` | Fetching or mutating API data in React |
| `react-forms` | Building React forms |
| `react-dotnet` | Connecting React to ASP.NET Core |
| `react-testing` | Testing React components |
| `react-e2e` | Browser end-to-end tests |
| `angular-app` | Editing Angular UI |
| `angular-data` | Fetching or mutating API data in Angular |
| `angular-forms` | Building Angular forms |
| `angular-dotnet` | Connecting Angular to ASP.NET Core |
| `angular-testing` | Testing Angular components |
| `angular-e2e` | Browser end-to-end tests for Angular |
| `php-language` | Editing PHP |
| `php-composer` | Changing Composer packages or scripts |
| `php-web` | Working on plain PHP sites |
| `laravel` | Working in a Laravel repository |
| `symfony` | Working in a Symfony repository |
| `wordpress` | Working on WordPress plugins or themes |
| `php-data` | Querying databases from PHP |
| `php-testing` | Adding or running PHP tests |
| `php-security` | Handling PHP requests, sessions or uploads |

---
name: php-composer
description: Manages Composer packages, autoload, scripts and lockfiles for PHP repositories. Use when changing composer.json, installing packages, or running Composer scripts.
disable-model-invocation: true
---

# Composer

## Rules

- Change `composer.json`, then run Composer so `composer.lock` updates.
- Commit the lockfile for applications.
- Respect the PHP and extension constraints already declared.
- Add a package only when the repo has no equivalent.
- Put autoload rules in `composer.json`. Run dump-autoload after namespace moves.
- Use Composer scripts for test, lint and analyse when they exist.

## Commands

```bash
composer validate
composer install
composer update vendor/package
composer dump-autoload
composer test
```

Use `composer install --no-interaction --prefer-dist` in CI.

## Verification

- `composer validate` passes
- Lockfile matches `composer.json`
- New classes autoload

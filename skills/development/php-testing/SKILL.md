---
name: php-testing
description: Writes PHPUnit or Pest tests for PHP applications, including Laravel and Symfony. Use when adding or running PHP tests, or verifying a PHP change.
disable-model-invocation: true
---

# PHP testing

Use the framework already in the repo: PHPUnit or Pest.

## What to test

- Unit: pure PHP classes and domain rules
- Feature or HTTP: routes, validation, authorization and responses
- Persistence: repositories and queries against the test database

## Style

- One behavior per test.
- Use factories or fixtures the repo already has.
- Refresh or isolate database state between tests.
- Do not call live third-party APIs.

## Commands

```bash
composer test
vendor/bin/phpunit
php artisan test
php bin/phpunit
```

Run the command that exists in the repository.

## Verification

- New behavior has a test that fails without the change
- The repo test command passes

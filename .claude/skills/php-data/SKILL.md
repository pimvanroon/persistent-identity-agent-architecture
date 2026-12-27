---
name: php-data
description: Accesses databases from PHP with PDO, Eloquent or Doctrine. Use when writing queries, migrations, repositories or persistence code in a PHP repository.
disable-model-invocation: true
---

# PHP data

Use the data layer the repo already has.

## Rules

- Parameterize every query. Bind values. Never interpolate request data into SQL.
- Use transactions when multiple writes must succeed or fail together.
- Fetch only the columns and rows the use case needs.
- Keep credentials in environment config.
- For Laravel, follow Eloquent and migrations in `laravel`.
- For Symfony, follow Doctrine in `symfony`.
- For plain PHP, use PDO with exceptions enabled.

## PDO example

```php
$stmt = $pdo->prepare('SELECT id, name FROM users WHERE email = :email');
$stmt->execute(['email' => $email]);
```

## Verification

- Queries are parameterized
- Schema changes have a migration when the repo uses migrations
- Tests cover the changed query or repository behavior

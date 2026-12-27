---
name: php-language
description: Writes modern PHP with strict types, Composer autoload and current language features. Use when editing PHP source, classes, functions or language-level configuration.
disable-model-invocation: true
---

# PHP language

Follow the PHP version in `composer.json` or the runtime pin.

## Defaults

- Use `declare(strict_types=1);` when the repo does.
- Type parameters, returns and properties.
- Prefer constructor promotion and readonly properties when the PHP version and repo style allow them.
- Use Composer autoload. Do not add manual `require` chains for app classes.
- Throw exceptions for failures. Do not return mixed error codes unless the repo does.
- Keep request handling, domain logic and persistence separate.

## Style

- Match PSR-12 or the repo's formatter.
- Use namespaces that match the autoload map.
- Avoid global state. Use the container or the framework's service pattern.

## Verification

- Syntax matches the pinned PHP version
- Autoload can find new classes
- `php -l` or the repo's static analysis passes on changed files

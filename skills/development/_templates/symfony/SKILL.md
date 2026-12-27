---
name: symfony
description: Follows Symfony conventions for controllers, services, Doctrine, forms, voters and Twig. Use when working in a Symfony repository.
disable-model-invocation: true
---

# Symfony

Detect Symfony from `symfony/framework-bundle` and `bin/console`.

## Workflow

1. Change the route attribute or routing config the repo uses.
2. Validate with a form type or validator constraints.
3. Authorize with a voter or `#[IsGranted]`.
4. Inject services through the container. Keep controllers thin.
5. Persist with Doctrine entities, repositories and migrations.
6. Render Twig or return JSON in the repo's existing style.

## Conventions

- Configure services in the way the repo already does: attributes, YAML or PHP.
- Use Doctrine migrations for schema changes.
- Escape Twig output with the default autoescape. Mark raw HTML only after sanitizing.
- Put secrets in env vars, not in committed config.

## Commands

```bash
php bin/console debug:router
php bin/console doctrine:migrations:diff
php bin/phpunit
```

Use the test command the repo documents.

## Verification

- Container can wire new services
- Migration matches the entity change
- Tests pass

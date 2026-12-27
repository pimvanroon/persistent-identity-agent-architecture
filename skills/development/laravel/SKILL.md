---
name: laravel
description: Follows Laravel conventions for routes, controllers, form requests, Eloquent, policies, queues, Blade and Inertia. Use when working in a Laravel repository.
disable-model-invocation: true
---

# Laravel

Detect Laravel from `laravel/framework` in `composer.json` and the `artisan` file.

## Workflow

1. Add or change the route.
2. Validate with a form request when the repo uses them.
3. Authorize with a policy or gate.
4. Keep controllers thin. Put domain work in actions or services the repo already uses.
5. Persist with Eloquent models and migrations.
6. Return the existing response style: Blade, Inertia, Livewire or JSON.

## Conventions

- Use named routes and route model binding when the repo does.
- Mass-assign only fillable or guarded fields the model already exposes.
- Eager load relations to avoid N+1 queries.
- Queue slow work with the repo's queue driver.
- Put secrets in `.env`. Never commit `.env`.
- Run `php artisan` commands the change needs, such as migrate in local development when asked.

## Commands

```bash
php artisan route:list
php artisan test
php artisan migrate
```

## Verification

- Route, validation, authorization and persistence were updated together
- `php artisan test` or the repo test script passes
- `.env` secrets were not committed

---
name: php-web
description: Builds plain PHP web apps with routing, request handling, templates and sessions. Use when working on PHP sites that are not Laravel, Symfony or WordPress.
disable-model-invocation: true
---

# Plain PHP web

Use this skill only after `stack-detect` finds no Laravel, Symfony or WordPress markers.

## Request flow

1. Front controller receives the request.
2. Route to a handler.
3. Validate input.
4. Authorize the action.
5. Call application code.
6. Render a template or return JSON.

## Rules

- Keep SQL and HTML out of the front controller when the repo already has layers.
- Escape HTML output with `htmlspecialchars($value, ENT_QUOTES, 'UTF-8')`.
- Start sessions with the repo's cookie settings.
- Use POST plus CSRF for state changes.
- Store config outside the web root when the layout allows it.

## Verification

- New routes are reachable
- Output is escaped
- State-changing requests check CSRF

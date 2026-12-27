---
name: php-security
description: Applies PHP security practices for sessions, CSRF, SQL injection, XSS, authentication and file uploads. Use when handling PHP requests, cookies, auth or uploads.
disable-model-invocation: true
---

# PHP security

Load `app-security` as well. This skill adds PHP-specific checks.

## Rules

- Use `password_hash` and `password_verify`, or the framework hasher.
- Regenerate the session id on login.
- Set cookie flags: `HttpOnly`, `Secure`, and `SameSite`.
- Require CSRF tokens on state-changing browser requests.
- Escape HTML output. In Twig and Blade, keep autoescape on.
- Use PDO, Eloquent or Doctrine parameter binding.
- Validate uploads by size and MIME type. Store them outside the executable web root when possible.
- Disable detailed error display in production config.
- Keep `APP_KEY`, database passwords and API keys in environment config.

## Framework notes

- Laravel: use form requests, policies, CSRF middleware and hashed casts.
- Symfony: use voters, CSRF on forms, and the security firewall already configured.
- WordPress: use capabilities, nonces and `esc_*` helpers. See `wordpress`.

## Verification

- Auth and CSRF are enforced on writes
- Output is escaped
- Uploads cannot be executed as PHP
- Secrets are absent from committed files

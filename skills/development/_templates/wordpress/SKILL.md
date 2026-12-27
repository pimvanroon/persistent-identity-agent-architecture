---
name: wordpress
description: Follows WordPress plugin, theme, hook, nonce and capability conventions. Use when working in a WordPress repository, plugin or theme.
disable-model-invocation: true
---

# WordPress

## Detect

- Theme: `style.css` with a theme header
- Plugin: main PHP file with a plugin header
- Site: `wp-config.php` or `wp-content/`

## Rules

- Use actions and filters. Do not edit WordPress core.
- Prefix functions, options and hooks with the plugin or theme slug.
- Check capabilities with `current_user_can` before privileged work.
- Verify nonces on form and AJAX writes.
- Sanitize input with the matching `sanitize_*` function. Escape output with `esc_html`, `esc_attr` or `esc_url`.
- Use `$wpdb->prepare` for custom SQL.
- Enqueue scripts and styles. Do not hardcode tags in templates unless the theme already does.
- Store secrets outside the plugin source.

## Verification

- Privileged actions check capability and nonce
- Output is escaped
- Custom SQL is prepared

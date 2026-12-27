---
name: angular-forms
description: Builds validated Angular forms and client-side error handling. Use when adding reactive or template-driven forms, field validation, submit flows or mapping server validation errors in an Angular UI.
disable-model-invocation: true
---

# Angular forms

Use the form style already in the repo: reactive forms or template-driven forms.

## Rules

- Label every field. Associate errors with the field.
- Validate on the client for usability. The server still validates.
- Map API field errors back to controls.
- Preserve user input after a failed submit.
- Disable submit while saving. Re-enable on failure.
- Do not put secrets in hidden fields or client-only checks.

## Verification

- Invalid submit shows field errors
- Server errors appear on the form
- Successful submit follows the existing navigation or refresh pattern

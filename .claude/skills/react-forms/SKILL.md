---
name: react-forms
description: Builds validated React forms and client-side error handling. Use when adding forms, field validation, submit flows or mapping server validation errors in a React UI.
disable-model-invocation: true
---

# React forms

Use the form library already in the repo. If none exists, use controlled inputs or the project's pattern.

## Rules

- Label every field. Associate errors with the field.
- Validate on the client for usability. The server still validates.
- Map API field errors back to inputs.
- Preserve user input after a failed submit.
- Disable submit while saving. Re-enable on failure.
- Do not put secrets in hidden fields or client-only checks.

## Verification

- Invalid submit shows field errors
- Server errors appear on the form
- Successful submit follows the existing navigation or refresh pattern

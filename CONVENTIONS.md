# Conventions

## Commits

Use:

```text
scope: short description
```

Examples:

```text
adapter: warn about unsupported options
docs: update module usage
tests: add adapter check
flake: update inputs
```

Available scopes:

- `adapter`
- `docs`
- `tests`
- `flake`
- `ci`

Use lowercase English descriptions. Keep commits focused.

For changes affecting multiple areas, omit the scope:

```text
improve module compatibility checks
```

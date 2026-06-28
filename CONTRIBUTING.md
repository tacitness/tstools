# Contributing

`tstools` is a Bash-first toolkit. Changes should stay portable, dependency-light,
and easy to inspect.

## Expectations

- Prefer POSIX-friendly shell patterns unless Bash materially improves clarity.
- Keep runtime dependencies explicit in help text and docs.
- Add or update smoke coverage for new CLI behavior.
- Document every new flag with one copy-paste example.

## Local Check

```bash
tests/smoke.sh
```

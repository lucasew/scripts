# AGENTS.md

## General Conventions

- **Code Boundaries**: Code modifications are strictly permitted only within `src/**`, `tests/**`, and `.jules/**`.
- **Legacy Scripts**: Any loose root scripts must be moved to `src/scripts/` to be operated on.
- **Error Handling**: A centralized error handling mechanism is strictly required. Any new scripts or tools must use `src/scripts/utils/error_handler.sh` to log runtime errors and unexpected failures (usually caught via `trap 'report_error $LINENO "$BASH_COMMAND" "$?"' ERR`).
- **Dependencies**: All scripts should define what dependencies they require in a clear comment. Use `mise` tasks strictly pinned by version when possible.
- **Naming Conventions**: Name variables descriptively (e.g., `STARTUP_DELAY` instead of `sleep 5`), using `readonly` when possible, and wrap internal logic into functions instead of naked top-level commands.
- **Formatting & Linting**: Use `workspaced codebase lint` and `workspaced codebase format` through `mise` tasks.

## Operational Memory

- `src/scripts/` -> Standalone utilities and legacy executable scripts
- `src/scripts/utils/` -> Shared reusable domain functions
- `.jules/` -> Developer and agent configuration/rules

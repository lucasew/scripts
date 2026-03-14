#!/usr/bin/env bash

# Centralized error reporting function
# This function is meant to be used with the ERR trap to catch unexpected failures in scripts.

report_error() {
    local line_no="$1"
    local command="$2"
    local exit_code="$3"

    # We write directly to stderr
    echo "[ERROR] Command '$command' failed on line $line_no with exit code $exit_code." >&2

    # Add external reporting integrations here (e.g. Sentry, Datadog) if applicable.
    # For now, we only print to standard error for centralized logging purposes.

    # Do not exit here, let the caller decide if it has `set -e` enabled or manual exit handling.
}

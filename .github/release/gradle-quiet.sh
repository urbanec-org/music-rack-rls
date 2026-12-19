#!/usr/bin/env bash
# Runs Gradle without printing its output: gradle-quiet.sh <checkout of the app's code> <gradle arguments…>
#
# The logs of this repository are public and compiler or test errors can quote the private code.
# On a failure only the names of the failed tasks are printed; run the same task locally for the details.
set -euo pipefail
cd "$1"
shift
LOG="$(mktemp)"
trap 'rm -f "$LOG"' EXIT

if bash ./gradlew "$@" --console=plain --no-daemon > "$LOG" 2>&1; then
    grep -E '^BUILD SUCCESSFUL' "$LOG" || true
else
    grep -E '^> Task [:A-Za-z0-9_-]+ FAILED$' "$LOG" || true
    echo "::error::Gradle failed. Details are not printed here (public log); run it locally: gradlew $1"
    exit 1
fi

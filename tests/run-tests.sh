#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PROJECT_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)

if [ -z "${OOREXXUNIT_DIR:-}" ]; then
    echo "Error: set OOREXXUNIT_DIR to the directory containing OOREXXUNIT.CLS." >&2
    exit 2
fi

if [ ! -f "$OOREXXUNIT_DIR/OOREXXUNIT.CLS" ]; then
    echo "Error: OOREXXUNIT.CLS not found in: $OOREXXUNIT_DIR" >&2
    exit 2
fi

export REXX_PATH="$PROJECT_ROOT/src:$PROJECT_ROOT/tests:$PROJECT_ROOT/tests/fixtures:$OOREXXUNIT_DIR${REXX_PATH:+:$REXX_PATH}"

exec rexx "$PROJECT_ROOT/tests/run-tests.rexx" "$@"

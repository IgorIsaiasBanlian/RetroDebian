#!/bin/sh
set -eu
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
MODULE_NAME=$(basename "$SCRIPT_DIR")
: "${ARTIFACTS_ROOT:?ARTIFACTS_ROOT is required}"
mkdir -p "$ARTIFACTS_ROOT/generated"
printf 'generated base %s\n' "$MODULE_NAME" > "$ARTIFACTS_ROOT/generated/from-generate.txt"
exit 0

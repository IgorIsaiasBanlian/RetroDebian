#!/bin/sh
set -eu

PHASE=${1:-}
[ -n "$PHASE" ] || { echo "Usage: entry.sh <phase>" >&2; exit 2; }

case "$PHASE" in
    pre-feature|post-feature)
        ;;
    *)
        echo "Unsupported base phase: $PHASE" >&2
        exit 2
        ;;
esac

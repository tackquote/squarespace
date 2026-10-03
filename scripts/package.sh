#!/usr/bin/env bash
#
# Build the Squarespace artifact, reproducibly: dist/tack-squarespace.zip.
#
# Split out of the hub repository's scripts/package-all.sh when Squarespace moved to its
# own repository (2026-10-04). Squarespace is a code-snippet integration: the README is
# the whole deliverable; the connector itself runs server-side in TackQuote.
#
# Usage: scripts/package.sh [outdir]     (default: dist)
set -Eeuo pipefail
OUT="${1:-dist}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
rm -rf "$OUT" && mkdir -p "$OUT"
OUT="$(cd "$OUT" && pwd)"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
# Staged from the committed tree (HEAD), never the working tree.
mkdir -p "$STAGE/tack-squarespace"
git -C "$ROOT" show HEAD:README.md > "$STAGE/tack-squarespace/README.md"
( cd "$STAGE" && zip -q -r -X "$OUT/tack-squarespace.zip" "tack-squarespace" -x '*/.DS_Store' )
printf '  %s  %s bytes\n' "tack-squarespace.zip" "$(wc -c < "$OUT/tack-squarespace.zip" | tr -d ' ')"

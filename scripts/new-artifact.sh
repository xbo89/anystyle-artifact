#!/usr/bin/env bash
# Create demo/NN_YYYYMMDD_<slug>/ with a chosen template.
#
# Usage:
#   scripts/new-artifact.sh <slug> [vanilla|react|tweakpane]
#
# Defaults:
#   - template: vanilla
#   - slug is required
#
# NN is the highest existing index in demo/ + 1, zero-padded to 2 digits (3 when >= 100).
# Index is derived from directory NAMES (NN_YYYYMMDD_...), not from directory count —
# so deleting a directory in the middle does not break the numbering.

set -euo pipefail

SLUG="${1:-}"
TEMPLATE="${2:-vanilla}"

if [[ -z "$SLUG" ]]; then
  echo "Usage: $(basename "$0") <slug> [vanilla|react|tweakpane]" >&2
  exit 1
fi

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEMO_DIR="${PWD}/demo"
mkdir -p "$DEMO_DIR"

# Highest existing index in demo/, default to 0
MAX_N=0
shopt -s nullglob
for d in "$DEMO_DIR"/*/; do
  base="$(basename "$d")"
  if [[ "$base" =~ ^([0-9]+)_ ]]; then
    n="${BASH_REMATCH[1]}"
    # strip leading zeros
    n=$((10#$n))
    if (( n > MAX_N )); then MAX_N=$n; fi
  fi
done
shopt -u nullglob
NEXT=$((MAX_N + 1))

# Width: 2 digits up to 99, 3 from 100
if (( NEXT >= 100 )); then
  NN=$(printf "%03d" "$NEXT")
else
  NN=$(printf "%02d" "$NEXT")
fi

DATE=$(date +%Y%m%d)
SAFE_SLUG=$(echo "$SLUG" | tr '[:upper:]' '[:lower:]' | tr -c 'a-z0-9' '-' | sed 's/^-*//;s/-*$//')
TARGET="${DEMO_DIR}/${NN}_${DATE}_${SAFE_SLUG}"

if [[ -e "$TARGET" ]]; then
  echo "Target already exists: $TARGET" >&2
  exit 1
fi
mkdir -p "$TARGET"

case "$TEMPLATE" in
  vanilla)   SRC="$SKILL_DIR/templates/single-html-vanilla.html" ;;
  react)     SRC="$SKILL_DIR/templates/single-html-react.html" ;;
  tweakpane) SRC="$SKILL_DIR/templates/tweakpane-controls.html" ;;
  *) echo "Unknown template: $TEMPLATE (use vanilla|react|tweakpane)" >&2; exit 1 ;;
esac

cp "$SRC" "$TARGET/index.html"

echo "Created: $TARGET/index.html"
echo "Edit and preview with: scripts/preview.sh"

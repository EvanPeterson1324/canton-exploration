#!/usr/bin/env bash
# Create a new Daml app under apps/<name> and register it in multi-package.yaml.
#
#   scripts/new-app.sh <name>                     # from templates/blank
#   scripts/new-app.sh <name> <dpm-template>      # from a dpm template, e.g. daml-intro-choices
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="${1:-}"
TEMPLATE="${2:-}"

if [[ -z "$NAME" ]]; then
  echo "usage: $0 <name> [dpm-template]" >&2
  exit 1
fi
if [[ ! "$NAME" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
  echo "error: name must be lowercase kebab-case (e.g. token-transfer)" >&2
  exit 1
fi

DEST="$ROOT/apps/$NAME"
if [[ -e "$DEST" ]]; then
  echo "error: $DEST already exists" >&2
  exit 1
fi

if [[ -n "$TEMPLATE" ]]; then
  command -v dpm >/dev/null || { echo "error: dpm not found (run: make doctor)" >&2; exit 1; }
  (cd "$ROOT/apps" && dpm new "$NAME" --template "$TEMPLATE")
else
  cp -R "$ROOT/templates/blank" "$DEST"
  SDK_LINE=""
  if command -v dpm >/dev/null; then
    SDK="$(dpm version --active 2>/dev/null | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+[^ ]*' | head -1 || true)"
    [[ -n "$SDK" ]] && SDK_LINE="sdk-version: $SDK"
  fi
  # Portable placeholder substitution (works with BSD and GNU tools).
  for f in "$DEST/daml.yaml" "$DEST/NOTES.md"; do
    awk -v name="$NAME" -v sdk="$SDK_LINE" -v date="$(date +%F)" '
      /^__SDK_LINE__/ { if (sdk != "") print sdk; sub(/^__SDK_LINE__/, "") }
      { gsub(/__APP_NAME__/, name); gsub(/__DATE__/, date); print }
    ' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
  done
fi

# dpm templates don't ship NOTES.md; add one so every app has a learning log.
if [[ ! -f "$DEST/NOTES.md" ]]; then
  awk -v name="$NAME" -v date="$(date +%F)" '
    { gsub(/__APP_NAME__/, name); gsub(/__DATE__/, date); print }
  ' "$ROOT/templates/blank/NOTES.md" > "$DEST/NOTES.md"
  echo "**Scaffolded from dpm template:** \`$TEMPLATE\`" >> "$DEST/NOTES.md"
fi

# Register in multi-package.yaml (idempotent).
if ! grep -qE "^[[:space:]]*-[[:space:]]*\./apps/$NAME[[:space:]]*$" "$ROOT/multi-package.yaml"; then
  echo "  - ./apps/$NAME" >> "$ROOT/multi-package.yaml"
fi

echo "Created apps/$NAME"
echo "  make test APP=$NAME"

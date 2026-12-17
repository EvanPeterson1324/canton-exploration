#!/usr/bin/env bash
# Create a new Daml package and register it in multi-package.yaml.
#
#   scripts/new-app.sh <name>                     # apps/<name> from templates/blank
#   scripts/new-app.sh <name> <dpm-template>      # apps/<name> from a dpm template, e.g. daml-intro-choices
#   scripts/new-app.sh --exercise <name>          # exercises/<name> from templates/exercise
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
KIND="apps"
TEMPLATE_DIR="$ROOT/templates/blank"
if [[ "${1:-}" == "--exercise" ]]; then
  KIND="exercises"
  TEMPLATE_DIR="$ROOT/templates/exercise"
  shift
fi
NAME="${1:-}"
TEMPLATE="${2:-}"

if [[ -z "$NAME" ]]; then
  echo "usage: $0 [--exercise] <name> [dpm-template]" >&2
  exit 1
fi
# Daml package-name rule: every dash-separated part must start with a letter.
if [[ ! "$NAME" =~ ^[a-z][a-z0-9]*(-[a-z][a-z0-9]*)*$ ]]; then
  echo "error: name must be lowercase kebab-case, each part starting with a letter" >&2
  echo "       (Daml package-name rule), e.g. token-transfer, m3-choices-transfer, capstone1-iou" >&2
  exit 1
fi
if [[ -n "$TEMPLATE" && "$KIND" == "exercises" ]]; then
  echo "error: dpm templates are only supported for apps" >&2
  exit 1
fi

DEST="$ROOT/$KIND/$NAME"
if [[ -e "$DEST" ]]; then
  echo "error: $DEST already exists" >&2
  exit 1
fi
mkdir -p "$ROOT/$KIND"

if [[ -n "$TEMPLATE" ]]; then
  command -v dpm >/dev/null || { echo "error: dpm not found (run: make doctor)" >&2; exit 1; }
  (cd "$ROOT/$KIND" && dpm new "$NAME" --template "$TEMPLATE")
else
  cp -R "$TEMPLATE_DIR" "$DEST"
  SDK_LINE=""
  if command -v dpm >/dev/null; then
    SDK="$(dpm version --active 2>/dev/null | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+[^ ]*' | head -1 || true)"
    [[ -n "$SDK" ]] && SDK_LINE="sdk-version: $SDK"
  fi
  # Portable placeholder substitution (BSD and GNU awk) across the template's text files.
  find "$DEST" -type f \( -name '*.yaml' -o -name '*.md' -o -name '*.daml' \) | while read -r f; do
    awk -v name="$NAME" -v sdk="$SDK_LINE" -v date="$(date +%F)" '
      /^__SDK_LINE__/ { if (sdk != "") print sdk; sub(/^__SDK_LINE__/, "") }
      { gsub(/__APP_NAME__/, name); gsub(/__DATE__/, date); print }
    ' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
  done
fi

# dpm templates don't ship NOTES.md; add one so every app has a learning log.
if [[ "$KIND" == "apps" && ! -f "$DEST/NOTES.md" ]]; then
  awk -v name="$NAME" -v date="$(date +%F)" '
    { gsub(/__APP_NAME__/, name); gsub(/__DATE__/, date); print }
  ' "$ROOT/templates/blank/NOTES.md" > "$DEST/NOTES.md"
  echo "**Scaffolded from dpm template:** \`$TEMPLATE\`" >> "$DEST/NOTES.md"
fi

# Register in multi-package.yaml (idempotent).
if ! grep -qE "^[[:space:]]*-[[:space:]]*\./$KIND/$NAME[[:space:]]*$" "$ROOT/multi-package.yaml"; then
  echo "  - ./$KIND/$NAME" >> "$ROOT/multi-package.yaml"
fi

echo "Created $KIND/$NAME"
if [[ "$KIND" == "exercises" ]]; then
  echo "  make check EX=$NAME"
else
  echo "  make test APP=$NAME"
fi

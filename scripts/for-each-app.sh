#!/usr/bin/env bash
# Run a command inside every app listed in multi-package.yaml, e.g.: scripts/for-each-app.sh dpm test
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
failed=()
for pkg in $(grep -E '^[[:space:]]*-[[:space:]]*\./' "$ROOT/multi-package.yaml" | sed -E 's/^[[:space:]]*-[[:space:]]*//'); do
  echo "==> $pkg: $*"
  (cd "$ROOT/$pkg" && "$@") || failed+=("$pkg")
done
if [[ ${#failed[@]} -gt 0 ]]; then
  echo "Failed: ${failed[*]}" >&2
  exit 1
fi

#!/usr/bin/env bash
# Run a command inside every package listed in multi-package.yaml.
#   scripts/for-each-app.sh dpm test                     # every package
#   scripts/for-each-app.sh --only ./apps/ dpm test      # only packages under apps/
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PREFIX="./"
if [[ "${1:-}" == "--only" ]]; then
  PREFIX="$2"
  shift 2
fi
failed=()
for pkg in $(grep -E '^[[:space:]]*-[[:space:]]*\./' "$ROOT/multi-package.yaml" | sed -E 's/^[[:space:]]*-[[:space:]]*//'); do
  [[ "$pkg" == "$PREFIX"* ]] || continue
  echo "==> $pkg: $*"
  (cd "$ROOT/$pkg" && "$@") || failed+=("$pkg")
done
if [[ ${#failed[@]} -gt 0 ]]; then
  echo "Failed: ${failed[*]}" >&2
  exit 1
fi

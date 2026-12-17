#!/usr/bin/env bash
# Check that the local toolchain needed for Daml/Canton development is present.
set -uo pipefail
ok=1
pass() { printf '  \033[32m✓\033[0m %s\n' "$1"; }
fail() { printf '  \033[31m✗\033[0m %s\n' "$1"; ok=0; }

echo "Checking toolchain..."

if command -v dpm >/dev/null; then
  pass "dpm: $(dpm version --active 2>/dev/null | head -1)"
else
  fail "dpm not found. Install: curl https://get.digitalasset.com/install/install.sh | sh"
  echo "      then add to your shell rc: export PATH=\"\$HOME/.dpm/bin:\$PATH\""
fi

if java -version >/dev/null 2>&1; then
  major="$(java -version 2>&1 | head -1 | grep -Eo '"[0-9]+' | tr -d '"')"
  if [[ "${major:-0}" -ge 17 ]]; then pass "java $major (JAVA_HOME=${JAVA_HOME:-unset})"
  else fail "java $major found; JDK 17+ required (brew install --cask temurin@17)"; fi
else
  fail "no JDK found; JDK 17+ required (brew install --cask temurin@17)"
fi

command -v code >/dev/null && pass "VS Code (for: make studio)" || echo "  - VS Code CLI not found (optional, used by make studio)"
command -v docker >/dev/null && pass "docker (optional, for LocalNet)" || echo "  - docker not found (optional, for LocalNet)"

[[ $ok -eq 1 ]] && echo "All required tools present." || { echo "Missing required tools."; exit 1; }

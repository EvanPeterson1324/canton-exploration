#!/usr/bin/env bash
# "Where am I?": prints the You-are-here block, cards due, last journal entry and recent commits.
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
L="$ROOT/learning"
today="$(date +%F)"
bold() { printf '\033[1m%s\033[0m\n' "$1"; }

bold "📍 You are here  (learning/PROGRESS.md)"
awk '/<!-- you-are-here:start -->/{on=1;next} /<!-- you-are-here:end -->/{on=0} on && NF' "$L/PROGRESS.md" | sed 's/^/  /'
echo

total=$(grep -cE '^due: [0-9]' "$L/cards.md" 2>/dev/null || echo 0)
due=$(grep -E '^due: [0-9]' "$L/cards.md" 2>/dev/null | awk -v t="$today" '$2 <= t' | wc -l | tr -d ' ')
bold "🧠 Quiz cards: $due due today of $total  (run /quiz in Claude)"
echo

bold "📓 Last session  (learning/JOURNAL.md)"
awk '/^## /{n++} n==1' "$L/JOURNAL.md" | sed 's/^/  /'
echo

bold "🔀 Recent commits"
git -C "$ROOT" log --oneline -5 | sed 's/^/  /'
echo
echo "Next: open the doc page above, or start Claude and type /study"

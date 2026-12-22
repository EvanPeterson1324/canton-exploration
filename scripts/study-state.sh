#!/usr/bin/env bash
# Run from the repo root. Optional date and journal path are for tests.
set -eu
today=${1:-$(TZ=America/New_York date +%F)}
journal=${2:-learning/JOURNAL.md}
awk -v today="$today" '
  /^## / && / \(pause\)[[:space:]]*$/ {
    day = substr($2, 1, 10)
    if (++count > 1 || $2 !~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]:$/ || day > today) bad = 1
  }
  END {
    if (bad) print "check"
    else if (!count) print "start"
    else if (day == today) print "resume", day
    else print "wrap-up", day
  }
' "$journal"

#!/usr/bin/env bash
# Create a practice exercise under exercises/<name> (stubbed Daml + failing tests).
exec "$(dirname "$0")/new-app.sh" --exercise "$@"

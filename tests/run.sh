#!/usr/bin/env bash
# Grade every hands-on module from inside the lab environment.
# The terminal prints one line per module. Each track gets its own log:
#   tests/grade-101-<time>.log
#   tests/grade-201-<time>.log
# Run from the repo root, or from anywhere:
#   bash tests/run.sh
#   bash tests/run.sh --dry-run
#   bash tests/run.sh --log /tmp/grades
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT}"
exec python3 "${ROOT}/tests/grade.py" "$@"

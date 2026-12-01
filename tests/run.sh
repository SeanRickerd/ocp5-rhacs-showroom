#!/usr/bin/env bash
# Grade every hands-on module from inside the lab environment.
# Run from the repo root, or from anywhere:
#   bash tests/run.sh
#   bash tests/run.sh --dry-run
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT}"
exec python3 "${ROOT}/tests/grade.py" "$@"

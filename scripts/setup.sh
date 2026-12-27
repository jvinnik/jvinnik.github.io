#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
PYTHON_BIN="${PYTHON_BIN:-python3}"

if ! command -v "$PYTHON_BIN" >/dev/null 2>&1; then
    echo "Python 3.11+ is required. Install it from https://www.python.org/downloads/"
    exit 1
fi

"$PYTHON_BIN" -c 'import sys; sys.exit("Python 3.11+ is required") if sys.version_info < (3, 11) else None'

if [[ ! -d .venv ]]; then
    "$PYTHON_BIN" -m venv .venv
fi

.venv/bin/python -m pip install -r requirements.txt
.venv/bin/mkdocs build --strict

printf '\nSetup complete. Run:\n'
printf '  source .venv/bin/activate\n  mkdocs serve\n'
printf 'Then visit http://127.0.0.1:8000/\n'

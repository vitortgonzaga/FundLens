#!/usr/bin/env bash
set -euo pipefail   # stop at the first error

REQUIRED_PYTHON="3.14"

# 1. Check the Python version
ACTUAL_PYTHON="$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')"
if [ "$ACTUAL_PYTHON" != "$REQUIRED_PYTHON" ]; then
  echo "Python $REQUIRED_PYTHON required, found $ACTUAL_PYTHON" >&2
  exit 1
fi

# 2. Create the venv if it does not exist
if [ ! -d .venv ]; then
  python3 -m venv .venv
fi
source .venv/bin/activate

# 3. Make the venv match the lockfile exactly
pip install --quiet pip-tools
pip-sync requirements-dev.txt

# 4. Lint
ruff check .
ruff format --check .

# 5. Run the tests
pytest

#!/usr/bin/env bash
# Check ini-merge.sh and the Enshrouded permission conversion.
# With uv and ShellCheck on PATH, run bash scripts/smoke.sh from the repo root.
set -euo pipefail
cd "$(dirname "$0")/.."

helper=games-steamcmd/humanitz/ini-merge.sh
bash -n "$helper"
shellcheck "$helper"
uv run --isolated --managed-python --no-project --python 3.15 python -B -m unittest discover -s tests -v

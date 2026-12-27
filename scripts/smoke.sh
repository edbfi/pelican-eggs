#!/usr/bin/env bash
# Check ini-merge.sh and the Enshrouded permission conversion.
# Run from the repo root: bash scripts/smoke.sh
set -euo pipefail
cd "$(dirname "$0")/.."

helper=games-steamcmd/humanitz/ini-merge.sh
bash -n "$helper"
shellcheck "$helper"
uv run --no-project --python 3.15 --managed-python python -B -m unittest discover -s tests -v

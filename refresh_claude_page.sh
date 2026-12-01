#!/bin/bash
# Pull the latest project from GitHub and build garden.html for the Claude chat page.
# Run by the "West Cajon Claude page" scheduled task as one fixed command, so a single
# permission rule covers it. Never commits or pushes; GitHub Actions owns the repo.
set -euo pipefail
cd "$(dirname "$0")"
export GIT_TERMINAL_PROMPT=0

# data/ files are committed by GitHub Actions; local builds rewrite them, so reset before pulling.
git checkout HEAD -- data/
git pull --rebase --autostash --quiet

python3 build_garden.py
git checkout HEAD -- data/

echo "READY: $(pwd)/garden.html"

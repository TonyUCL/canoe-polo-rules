#!/usr/bin/env bash
set -euo pipefail

if [ -z "${1:-}" ]; then
  echo "Usage: ./scripts/init_and_push.sh <github_repo_ssh_or_https_url>"
  exit 1
fi

REPO_URL="$1"

git init
git add .
git commit -m "Initial commit: Canoe Polo Rules starter"
git branch -M main
git remote add origin "$REPO_URL"
git push -u origin main

echo "Done. Now add GitHub secrets per SETUP_RELEASE.md and run the Release workflow."

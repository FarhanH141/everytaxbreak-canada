#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${1:-everytaxbreak-canada}"

echo "==> 1. Creating & pushing repository to GitHub ($REPO_NAME)..."
if command -v gh >/dev/null 2>&1; then
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
else
  echo "GitHub CLI (gh) not found. Add your remote manually:"
  echo "  git remote add origin https://github.com/<your-username>/$REPO_NAME.git"
  echo "  git push -u origin main"
fi

echo "==> 2. Deploying to Vercel..."
npx vercel --prod

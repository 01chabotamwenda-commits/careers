#!/usr/bin/env bash
set -e

TOKEN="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"
REPO="https://${TOKEN}@github.com/01chabotamwenda-commits/careers.git"

# Configure git identity
git config user.email "agent@replit.com"
git config user.name "Replit Agent"

# Add/update remote
git remote remove github 2>/dev/null || true
git remote add github "$REPO"

# Stage ALL files (force-add to bypass .gitignore), excluding node_modules
git add --force $(git ls-files --others --exclude=node_modules --directory | grep -v 'node_modules' || true) 2>/dev/null || true

# Also stage everything tracked already + any untracked non-node_modules files
git ls-files --others --exclude-standard | grep -v 'node_modules' | xargs -r git add --force 2>/dev/null || true

# Commit if there's anything new to commit
if ! git diff --cached --quiet; then
  git commit -m "Include all project files (gitignore-bypassed)"
fi

# Push to GitHub
git push github main --force

echo "Push complete!"

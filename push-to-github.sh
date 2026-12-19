#!/usr/bin/env bash
set -euo pipefail

REPO_NAME="${1:-my-skills}"

if ! command -v git >/dev/null 2>&1; then
  echo "Error: git is not installed."
  exit 1
fi

if [ ! -d ".git" ]; then
  git init -b main
fi

git add .
if ! git diff --cached --quiet; then
  git commit -m "Initial commit: add skills library"
else
  echo "Nothing new to commit."
fi

if command -v gh >/dev/null 2>&1; then
  echo "Creating public GitHub repository '$REPO_NAME' and pushing..."
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
  echo "Done! Repo is live (public)."
else
  echo "GitHub CLI (gh) not found."
  echo "1. Create an empty public repo at https://github.com/new named '$REPO_NAME'"
  echo "2. Run:"
  echo "   git remote add origin https://github.com/<your-username>/$REPO_NAME.git"
  echo "   git push -u origin main"
fi

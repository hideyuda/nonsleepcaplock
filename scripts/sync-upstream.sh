#!/bin/zsh
# Pulls fuji-mak/Capsomnia (upstream) into this fork and re-applies the rebrand.
#
#   ./scripts/sync-upstream.sh              # merge upstream/main
#   ./scripts/sync-upstream.sh develop      # merge upstream/develop
#
# If the merge conflicts, resolve the conflicts, then run:
#   ./scripts/rebrand.sh && git add -A && git commit
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

UPSTREAM_BRANCH="${1:-main}"

if ! git remote get-url upstream >/dev/null 2>&1; then
  echo "No 'upstream' remote. Add it with:" >&2
  echo "  git remote add upstream git@github.com:fuji-mak/Capsomnia.git" >&2
  exit 1
fi

if [[ -n "$(git status --porcelain)" ]]; then
  echo "Working tree is dirty. Commit or stash first." >&2
  exit 1
fi

echo "==> fetching upstream"
git fetch upstream --tags

if git merge --no-edit "upstream/$UPSTREAM_BRANCH"; then
  echo "==> merge clean, re-applying rebrand"
  ./scripts/rebrand.sh
  if [[ -n "$(git status --porcelain)" ]]; then
    git add -A
    git commit -m "Re-apply rebrand after syncing upstream/$UPSTREAM_BRANCH"
  fi
  echo "==> done. Review with: git log --oneline -5"
else
  echo "" >&2
  echo "Merge stopped with conflicts. Upstream still uses the original names," >&2
  echo "so conflicts usually resolve by taking upstream's logic and letting" >&2
  echo "scripts/rebrand.sh rename it afterwards:" >&2
  echo "" >&2
  echo "  git status                       # see conflicted files" >&2
  echo "  # resolve them, then:" >&2
  echo "  git add -A && git commit --no-edit" >&2
  echo "  ./scripts/rebrand.sh" >&2
  echo "  git add -A && git commit -m 'Re-apply rebrand after upstream sync'" >&2
  exit 1
fi

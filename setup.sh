#!/usr/bin/env bash
# Clone the three Worktide application repos into api/, web/, portal/ so this
# DDEV project can start. Idempotent: skips any repo that's already cloned.
# After it finishes, run `ddev start`.
#
# Portable to bash 3.2 (macOS) — no associative arrays.
set -euo pipefail
cd "$(dirname "$0")"

clone_one() {
  dir="$1"; url="$2"
  if [ -d "$dir/.git" ]; then
    echo "✓ $dir already present — skipping"
  else
    echo "→ cloning $url → $dir"
    git clone "$url" "$dir"
  fi
}

clone_one api    git@github.com:Worktide-IO/worktide.git
clone_one web    git@github.com:Worktide-IO/worktide-web.git
clone_one portal git@github.com:Worktide-IO/worktide-portal.git

echo
echo "All app repos in place. Next:  ddev start"

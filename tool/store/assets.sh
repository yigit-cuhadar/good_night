#!/usr/bin/env bash
# The captures and the composed sets (store/screenshots/) live on the
# branch store-assets, which holds nothing else and never merges into
# main; every other branch ignores the folder.
#
# tool/store/assets.sh save "<message>"   commit the folder as it is now
#                                         to store-assets (not pushed)
# tool/store/assets.sh fetch              write origin's store-assets into
#                                         the folder
#
# save goes through an index of its own: the current branch, its index
# and its checkout stay as they are, and the pictures are on disk once.
# The app's logs and the lock frames capture.py refused stay out.
# Procedure: workflow/store-screenshots.md.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
dir=store/screenshots

case "${1:-}" in
  save)
    [ -n "${2:-}" ] || { echo "usage: $0 save \"<message>\"" >&2; exit 2; }
    git fetch -q origin store-assets 2>/dev/null || true
    parent=$(git rev-parse -q --verify refs/heads/store-assets ||
      git rev-parse -q --verify refs/remotes/origin/store-assets || true)
    export GIT_INDEX_FILE="$(git rev-parse --absolute-git-dir)/store-assets.index"
    rm -f "$GIT_INDEX_FILE"
    git add -f -- "$dir" ":(exclude,glob)$dir/**/*.log" \
      ":(exclude,glob)$dir/captures/*/lock.refused.png" \
      ":(exclude,glob)$dir/captures/*/lock.failed.png" \
      ":(exclude,glob)$dir/captures/*/.lock_*.png"
    tree=$(git write-tree)
    rm -f "$GIT_INDEX_FILE"
    if [ -n "$parent" ] && [ "$tree" = "$(git rev-parse "$parent^{tree}")" ]; then
      echo "store-assets already holds these pictures"
      exit 0
    fi
    commit=$(git commit-tree "$tree" ${parent:+-p "$parent"} -m "$2")
    git update-ref refs/heads/store-assets "$commit"
    echo "store-assets is at $commit; send it with: git push origin store-assets"
    ;;
  fetch)
    git fetch origin store-assets
    git restore --source=origin/store-assets --worktree -- "$dir"
    ;;
  *)
    sed -n '2,13p' "$0" >&2
    exit 2
    ;;
esac

#!/usr/bin/env bash
# The captures and the composed sets (store/screenshots/) live on the
# branch store-assets, which holds nothing else and never merges into
# main; every other branch ignores the folder.
#
# tool/store/assets.sh save [--prune] "<message>"
#     commit the folder as it is now to store-assets (not pushed), on top
#     of origin's when that is ahead. Refused when a picture of the branch
#     is missing from the folder, unless --prune says to delete it there.
# tool/store/assets.sh fetch [--force]
#     write origin's store-assets into the folder. Refused when a picture
#     made here since the last save or fetch differs from origin's, unless
#     --force says to lose it.
#
# Both go through an index of their own: the current branch, its index
# and its checkout stay as they are, and the pictures are on disk once.
# The app's logs and the lock frames capture.py refused stay out.
# Procedure: workflow/store-screenshots.md.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
dir=store/screenshots
origin=refs/remotes/origin/store-assets
# Named in full: a single-branch clone fetches no other branch by itself.
refspec="+refs/heads/store-assets:$origin"
GIT_INDEX_FILE="$(git rev-parse --absolute-git-dir)/store-assets.index"
export GIT_INDEX_FILE
rm -f "$GIT_INDEX_FILE"
trap 'rm -f "$GIT_INDEX_FILE"' EXIT

# The folder's files that are not as in the commit $1.
changed() {
  git read-tree "$1"
  git update-index -q --refresh >/dev/null || true
  git diff-files --name-only --diff-filter=M -- "$dir" | sort
}

mode=${1:-}
flag=
case "${2:-}" in --prune | --force) flag=$2 ;; esac

case "$mode$flag" in
  save | save--prune)
    message=${*: -1}
    [ $# -ge 2 ] && [ "$message" != "$flag" ] ||
      { echo "usage: $0 save [--prune] \"<message>\"" >&2; exit 2; }
    [ -d "$dir" ] || { echo "$dir is not here" >&2; exit 1; }
    # No such branch on origin yet, or no network: what is here counts.
    git fetch -q origin "$refspec" 2>/dev/null || true
    parent=$(git rev-parse -q --verify refs/heads/store-assets || true)
    theirs=$(git rev-parse -q --verify "$origin" || true)
    if [ -z "$parent" ] || { [ -n "$theirs" ] && git merge-base --is-ancestor "$parent" "$theirs"; }; then
      parent=$theirs
    elif [ -n "$theirs" ] && ! git merge-base --is-ancestor "$theirs" "$parent"; then
      echo "store-assets here and on origin have each a commit the other lacks:" \
        "bring them together first" >&2
      exit 1
    fi
    git add -f -- "$dir" ":(exclude,glob)$dir/**/*.log" \
      ":(exclude,glob)$dir/captures/*/lock.refused.png" \
      ":(exclude,glob)$dir/captures/*/lock.failed.png" \
      ":(exclude,glob)$dir/captures/*/.lock_*.png"
    tree=$(git write-tree)
    if [ -z "$(git ls-tree "$tree")" ]; then
      echo "$dir holds no picture: nothing saved" >&2
      exit 1
    fi
    if [ -n "$parent" ]; then
      if [ "$tree" = "$(git rev-parse "$parent^{tree}")" ]; then
        git update-ref refs/heads/store-assets "$parent"
        echo "store-assets already holds these pictures"
        exit 0
      fi
      gone=$(git diff-tree -r --name-only --diff-filter=D "$parent" "$tree")
      if [ -n "$gone" ] && [ -z "$flag" ]; then
        {
          echo "$gone" | head -20
          echo "$(echo "$gone" | wc -l | tr -d ' ') files of store-assets are not in $dir." \
            "Nothing saved: fetch them first, or delete them from the branch with --prune"
        } >&2
        exit 1
      fi
    fi
    commit=$(git commit-tree "$tree" ${parent:+-p "$parent"} -m "$message")
    git update-ref refs/heads/store-assets "$commit"
    echo "store-assets is at $commit; send it with: git push origin store-assets"
    ;;
  fetch | fetch--force)
    git fetch -q origin "$refspec"
    here=$(git rev-parse -q --verify refs/heads/store-assets || true)
    if [ -z "$flag" ]; then
      # A picture that is neither origin's nor the one last saved or
      # fetched here was made here since.
      differ=$(changed "$origin")
      [ -z "$here" ] || differ=$(comm -12 <(echo "$differ") <(changed "$here"))
      if [ -n "$differ" ]; then
        {
          echo "$differ"
          echo "These differ from origin's store-assets. Nothing written:" \
            "save and push them first, or lose them with --force"
        } >&2
        exit 1
      fi
    fi
    git restore --source="$origin" --worktree -- "$dir"
    if [ -z "$here" ] || git merge-base --is-ancestor "$here" "$origin"; then
      git update-ref refs/heads/store-assets "$origin"
    fi
    ;;
  *)
    sed -n '2,17p' "$0" >&2
    exit 2
    ;;
esac

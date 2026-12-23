#!/usr/bin/env bash
# Makes the two commits one replay compares, from an upstream pull request's
# base and merge commits:
#
#   B = base + overlay           (parent: base)
#   P = merged + overlay         (parent: B)
#
# The overlay (replay/overlay/, copied over the app's files) adds pairrun's
# settings, flows and seed; replay/patches/*.patch, if any, are applied to both.
# The app's own .github/workflows are removed from both, so nothing upstream
# runs. Because P's parent is B and both get the same overlay, `git diff B P`
# is exactly the pull request's change, and pairrun's merge base is B.
#
# Usage: make-commits.sh <base-sha> <merged-sha> [plant]   (the same sha twice = an A/A pair)
# [plant]: a file in replay/plants/ (n-plus-one.patch, say), applied to P only.
# Prints "B P" on stdout. Exit 3 when a patch doesn't apply to one of them.
set -euo pipefail

base=$1
merged=$2
plant=${3:-}
kit=$(cd "$(dirname "$0")" && pwd)
overlay=$kit/overlay
patches=$kit/patches
# The overlay is read from the harness checkout before any worktree is made.
tmp=$(mktemp -d)
trap 'git worktree remove --force "$tmp/wt" >/dev/null 2>&1 || true; rm -rf "$tmp"' EXIT

make_commit() {
  local sha=$1 parent=$2 message=$3 planted=${4:-}
  git worktree add --detach --quiet "$tmp/wt" "$sha"
  rm -rf "$tmp/wt/.github/workflows"
  if [ -d "$patches" ]; then
    for patch in "$patches"/*.patch; do
      [ -e "$patch" ] || continue
      if ! git -C "$tmp/wt" apply --whitespace=nowarn "$patch"; then
        echo "replay: $(basename "$patch") doesn't apply to $sha" >&2
        exit 3
      fi
    done
  fi
  cp -a "$overlay/." "$tmp/wt/"
  git -C "$tmp/wt" add -A .
  # Overlay files the app's .gitignore covers (a .env, say) still go in.
  (cd "$overlay" && find . -type f -print0) | xargs -0 git -C "$tmp/wt" add -f --
  if [ -n "$planted" ] && ! git -C "$tmp/wt" apply --index --whitespace=nowarn "$kit/plants/$planted"; then
    echo "replay: the plant $planted doesn't apply to $sha" >&2
    exit 3
  fi
  local tree
  tree=$(git -C "$tmp/wt" write-tree)
  git worktree remove --force "$tmp/wt"
  GIT_AUTHOR_NAME=replay GIT_AUTHOR_EMAIL=replay@invalid GIT_AUTHOR_DATE='2000-01-01T00:00:00Z' \
  GIT_COMMITTER_NAME=replay GIT_COMMITTER_EMAIL=replay@invalid GIT_COMMITTER_DATE='2000-01-01T00:00:00Z' \
    git commit-tree "$tree" -p "$parent" -m "$message"
}

b=$(make_commit "$base" "$base" "replay: base $base + overlay")
if [ "$base" = "$merged" ] && [ -z "$plant" ]; then
  p=$b
else
  p=$(make_commit "$merged" "$b" "replay: merged $merged + overlay" "$plant")
fi
echo "$b $p"

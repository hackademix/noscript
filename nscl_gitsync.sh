#!/bin/bash
BASE="$(dirname "$0")"
NSCL_PATH="$BASE/src/nscl"
commit_range=$(git diff "$NSCL_PATH" | grep 'Subproject commit' | sed -r -e's/\+.* /../' -e's/.*commit //' | tr -d '\n')
if ! [[ $commit_range ]]; then
  echo >&2 "nscl commits already in sync."
  exit 1
fi
commits=$(git -C "$NSCL_PATH" log --oneline "$commit_range")
echo "$commits"
git -C "$NSCL_PATH" push || exit 1
if [[ $(echo "$commits" | wc -l) == 1 ]]; then
  msg="${commits#* }"
else
  msg='Updated to latest NoScript Commons Library.'
fi
git commit -m"[nscl] $msg" "$NSCL_PATH"


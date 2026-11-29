#!/usr/bin/env bash
# ./push-reminder.sh

bold=$'\e[1m' reset=$'\e[0m'
remind() { printf '%s[reminder] %s%s\n' "$bold" "$1" "$reset" >&2; }

make -q all >/dev/null 2>&1
case $? in
0) ;;
1)
  remind "make all has work left to do; run ./sync.sh to build and deploy."
  ;;
*)
  remind "make -q all failed; check the Makefile, then run ./sync.sh."
  exit 1
  ;;
esac

last_sync=$(cat .last-sync 2>/dev/null || true)
head_sha=$(git rev-parse HEAD)
if [[ $last_sync != "$head_sha" ]]; then
  if [[ -n $last_sync ]] && git cat-file -e "$last_sync^{commit}" 2>/dev/null &&
    [[ -n $(git rev-list -1 "$last_sync..HEAD") ]]; then
    remind "Some commits haven't been deployed; run ./sync.sh."
    git --no-pager log --oneline --no-decorate "$last_sync..HEAD" >&2
  else
    remind "Commit ${head_sha:0:7} hasn't been deployed; run ./sync.sh."
  fi
fi
exit 0

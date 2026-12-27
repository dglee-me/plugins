#!/bin/sh
export LC_ALL=C
usage='usage: checks.sh lock <file.lock> <check>... | verify <file.lock> | guard'

locate() {
  dir=$(dirname -- "$1")
  name=$(basename -- "$1")
  if repo=$(git -C "$dir" rev-parse --path-format=absolute --git-common-dir 2>/dev/null); then
    path=$(git -C "$dir" rev-parse --show-prefix)$name
  else
    repo=-
    path=$(cd -- "$dir" 2>/dev/null && pwd -P)/$name
  fi
}

lock() {
  out=$1
  shift
  tmp=$out.tmp
  : > "$tmp" || exit 1
  for check in "$@"; do
    locate "$check"
    hash=$(git hash-object -- "$check") || { rm -f "$tmp"; exit 1; }
    printf '%s\t%s\t%s\n' "$hash" "$repo" "$path" >> "$tmp"
  done
  mv "$tmp" "$out"
  cat "$out"
}

verify() {
  [ -s "$1" ] || { echo "no locked checks in $1" >&2; exit 2; }
  top=$(git rev-parse --show-toplevel 2>/dev/null)
  status=0
  while IFS="$(printf '\t')" read -r hash repo path; do
    if [ "$repo" = - ]; then file=$path; else file=$top/$path; fi
    if [ ! -f "$file" ]; then
      result=missing
    elif [ "$(git hash-object -- "$file")" = "$hash" ]; then
      result=same
    else
      result=changed
    fi
    [ "$result" = same ] || status=1
    printf '%s\t%s\n' "$result" "$path"
  done < "$1"
  exit $status
}

guard() {
  file=$(tr -d '\n' | sed -n 's/.*"file_path" *: *"\([^"]*\)".*/\1/p')
  [ -n "$file" ] || exit 0
  locate "$file"
  entry=$(printf '%s\t%s' "$repo" "$path")
  for lockfile in "$HOME"/.config/dstack/projects/*/*.lock; do
    [ -f "$lockfile" ] || continue
    if cut -f2- "$lockfile" | grep -Fxq -- "$entry"; then
      printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"dstack: 잠근 판정 테스트를 고치려고 해요. 기준이 바뀐 게 아니면 거절하세요."}}'
      exit 0
    fi
  done
}

command=$1
[ $# -gt 0 ] && shift
case $command in
  lock) [ $# -ge 2 ] || { echo "$usage" >&2; exit 2; }; lock "$@" ;;
  verify) [ $# -eq 1 ] || { echo "$usage" >&2; exit 2; }; verify "$1" ;;
  guard) guard ;;
  *) echo "$usage" >&2; exit 2 ;;
esac

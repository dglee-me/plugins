#!/bin/sh
export LC_ALL=C
usage='usage: checks.sh lock <file.lock> <file>... | verify <file.lock> | notes <file.md> <status>'
notes_limit=20000
tab=$(printf '\t')

common_dir() { git -C "$1" rev-parse --path-format=absolute --git-common-dir 2>/dev/null; }

hash_of() { git hash-object --no-filters -- "$1"; }

resolve() {
  target=$1
  while [ -L "$target" ] && [ -e "$target" ]; do
    link=$(readlink "$target")
    case $link in
      /*) target=$link ;;
      *) target=$(dirname -- "$target")/$link ;;
    esac
  done
  dir=$(cd -- "$(dirname -- "$target")" 2>/dev/null && pwd -P) || return 1
  printf '%s/%s\n' "$dir" "$(basename -- "$target")"
}

repo_entry() {
  repo=$(common_dir "$(dirname -- "$1")") || return 1
  printf '%s\t%s%s\n' "$repo" "$(git -C "$(dirname -- "$1")" rev-parse --show-prefix)" "$(basename -- "$1")"
}

recorded_hashes() {
  while IFS= read -r line; do
    [ "${line#*"$tab"}" != "$2" ] || printf '%s\n' "${line%%"$tab"*}"
  done < "$1"
}

lock() {
  out=$1
  shift
  for file in "$@"; do
    [ -f "$file" ] || { echo "not a file: $file" >&2; exit 1; }
  done
  mkdir -p "$out.d" && touch "$out" || exit 1
  here=$(common_dir .)
  for file in "$@"; do
    real=$(resolve "$file") && hash=$(hash_of "$real") || exit 1
    [ -f "$out.d/$hash" ] || cp "$real" "$out.d/$hash" || exit 1
    entry=$(repo_entry "$real")
    [ -n "$here" ] && [ "${entry%%"$tab"*}" = "$here" ] || entry=-$tab$real
    [ "$(recorded_hashes "$out" "$entry" | tail -n 1)" = "$hash" ] || printf '%s\t%s\n' "$hash" "$entry" >> "$out"
    printf '%s\t%s\n' "$hash" "$file"
  done
}

verify() {
  lockfile=$1
  [ -s "$lockfile" ] || { echo "no lock: $lockfile" >&2; exit 2; }
  here=$(common_dir .)
  top=$(git rev-parse --show-toplevel 2>/dev/null)
  cut -f2- "$lockfile" | awk '!seen[$0]++' | {
    status=0
    while IFS= read -r entry; do
      repo=${entry%%"$tab"*}
      path=${entry#*"$tab"}
      case $repo in
        -) now=$path ;;
        "$here") now=$top/$path ;;
        *) echo "locked in another repository: $repo" >&2; exit 2 ;;
      esac
      hashes=$(recorded_hashes "$lockfile" "$entry")
      first=$(printf '%s\n' "$hashes" | head -n 1)
      if [ ! -f "$now" ]; then
        result=missing
      elif [ "$(hash_of "$now")" != "$(printf '%s\n' "$hashes" | tail -n 1)" ]; then
        result=changed
      elif [ "$hashes" != "$first" ]; then
        result=relocked
      else
        result=same
      fi
      printf '%s\t%s\n' "$result" "$path"
      [ "$result" != same ] || continue
      status=1
      [ "$result" = missing ] || diff -u "$lockfile.d/$first" "$now"
    done
    exit $status
  }
}

notes() {
  [ -f "$1" ] || { echo "no notes: $1" >&2; exit 2; }
  status=0
  found=$(grep '^- 상태:' "$1")
  if [ "$found" != "- 상태: $2" ]; then
    printf 'status line should be "- 상태: %s", found:\n%s\n' "$2" "$found"
    status=1
  fi
  size=$(($(wc -c < "$1")))
  if [ "$size" -gt "$notes_limit" ]; then
    echo "too long: $size bytes, limit $notes_limit. Move history to ${1%.md}-log.md"
    status=1
  fi
  exit $status
}

command=$1
[ $# -gt 0 ] && shift
case $command in
  lock) [ $# -ge 2 ] || { echo "$usage" >&2; exit 2; }; lock "$@" ;;
  verify) [ $# -eq 1 ] || { echo "$usage" >&2; exit 2; }; verify "$1" ;;
  notes) [ $# -eq 2 ] || { echo "$usage" >&2; exit 2; }; notes "$@" ;;
  *) echo "$usage" >&2; exit 2 ;;
esac

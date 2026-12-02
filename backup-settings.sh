#!/bin/sh
set -eu

repo=${1:-.}

if [ ! -d "$repo/.git" ]; then
  printf 'Error: %s is not a Git repository.\n' "$repo" >&2
  exit 1
fi

repo=$(CDPATH= cd -- "$repo" && pwd)

for file in .zshrc .p10k.zsh; do
  source_file="$HOME/$file"

  if [ -f "$source_file" ]; then
    cp -p -- "$source_file" "$repo/$file"
    printf 'Copied %s -> %s\n' "$source_file" "$repo/$file"
  else
    printf 'Skipped missing file: %s\n' "$source_file"
  fi
done

printf '\nReview before committing:\n'
git -C "$repo" status --short

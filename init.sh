#!/usr/bin/env bash
# Sets up a vault for vault-notes, in a new folder or an existing vault.
# Usage: bash init.sh <folder> [vault-name]
set -eu

main() {
  if [ $# -lt 1 ]; then
    echo "Usage: bash init.sh <folder> [vault-name]" >&2
    return 1
  fi
  repo=$(cd "$(dirname "$0")" && pwd)
  mkdir -p "$1"
  target=$(cd "$1" && pwd)
  name=${2:-$(basename "$target")}

  if [ -z "$(ls -A "$target")" ]; then
    cp -R "$repo/vault/." "$target/"
    write_vault_md
    echo "Created vault \"$name\" in $target."
    existing=no
  else
    for f in VAULT.md guides/vault-notes; do
      if [ -e "$target/$f" ]; then
        echo "$target/$f already exists. Nothing changed." >&2
        return 1
      fi
    done
    echo "$target already holds files. This adds only:"
    echo "  VAULT.md"
    echo "  guides/vault-notes/"
    echo "Notes, folders and .obsidian/ stay as they are."
    printf 'Go ahead? [y/N] '
    read -r answer || answer=
    if [ "$answer" != y ]; then
      echo "Nothing changed."
      return 0
    fi
    mkdir -p "$target/guides"
    cp -R "$repo/vault/guides/vault-notes" "$target/guides/vault-notes"
    write_vault_md
    echo "Added vault-notes to \"$name\"."
    existing=yes
  fi

  echo
  echo "vault-notes was built with Obsidian in mind, but Obsidian is optional."
  echo "The vault is plain Markdown."
  if [ "$existing" = yes ]; then
    echo
    echo "Recommended in Obsidian, Settings > Files and links:"
    echo "  - Automatically update internal links: on"
    echo "  - New link format: Absolute path in vault"
  fi
  echo
  echo "Keep Obsidian open with the vault while an agent works. Then the agent"
  echo "uses the obsidian command line, and Obsidian updates links when the"
  echo "agent renames or moves something."
  echo
  echo "Start an agent with:"
  echo "  vault: $target"
}

write_vault_md() {
  { printf '# %s\n' "$name"; tail -n +2 "$repo/vault/VAULT.md"; } > "$target/VAULT.md"
}

main "$@"

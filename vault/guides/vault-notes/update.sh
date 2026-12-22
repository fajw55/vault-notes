#!/usr/bin/env bash
# Updates guides/vault-notes/ in this vault from the vault-notes repo.
# Usage: bash update.sh
# VAULT_NOTES_SOURCE may name a local copy of the repo or another GitHub repo URL.
set -eu

# Everything runs inside main, so bash has read the whole script
# before update replaces this file.
main() {
  here=$(cd "$(dirname "$0")" && pwd)
  source=${VAULT_NOTES_SOURCE:-https://github.com/fajw55/vault-notes}
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT

  if [ -d "$source" ]; then
    repo=$source
  elif command -v curl >/dev/null 2>&1; then
    curl -fsSL "$source/archive/HEAD.tar.gz" | tar -xzf - -C "$tmp"
    repo=$(find "$tmp" -mindepth 1 -maxdepth 1 -type d | head -n 1)
  elif command -v git >/dev/null 2>&1; then
    git clone -q --depth 1 "$source" "$tmp/repo"
    repo=$tmp/repo
  else
    echo "Needs curl or git to download $source." >&2
    return 1
  fi

  new=$repo/vault/guides/vault-notes
  [ -f "$new/VERSION" ] || { echo "No vault/guides/vault-notes/VERSION in $source." >&2; return 1; }
  old_version=$(cat "$here/VERSION")
  new_version=$(cat "$new/VERSION")

  if [ "$old_version" = "$new_version" ]; then
    echo "Up to date: $old_version."
    return 0
  fi

  echo "This vault: $old_version. Available: $new_version."
  echo
  if [ -f "$repo/CHANGELOG.md" ]; then
    echo "Changes since $old_version:"
    awk -v old="$old_version" '/^## / { if ($2 == old) exit; p = 1 } p' "$repo/CHANGELOG.md"
    echo
  fi
  echo "Changed files:"
  diff -rq "$here" "$new" || true
  echo
  diff -ru "$here" "$new" || true
  echo

  printf 'Replace guides/vault-notes/ with %s? Nothing else in the vault changes. [y/N] ' "$new_version"
  read -r answer || answer=
  if [ "$answer" != y ]; then
    echo "Nothing changed."
    return 0
  fi

  cp -R "$new" "$here.new"
  mv "$here" "$here.old"
  mv "$here.new" "$here"
  rm -rf "$here.old"
  echo "Updated to $new_version."
}

main "$@"; exit

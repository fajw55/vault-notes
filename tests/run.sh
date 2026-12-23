#!/usr/bin/env bash
# Tests init.sh and update.sh. Exit 0 when all pass.
set -eu
repo=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
# Paths with spaces, like Google Drive paths.
work="$tmp/My Drive"
mkdir -p "$work"

fail() { echo "FAIL: $1"; exit 1; }
ok() { echo "ok: $1"; }

# 1. New vault in an empty folder.
v="$work/new vault"
bash "$repo/init.sh" "$v" "Test vault" > /dev/null
[ "$(head -n 1 "$v/VAULT.md")" = "# Test vault" ] || fail "1 vault name in VAULT.md"
for f in .obsidian/app.json "guides/vault-notes/Vault layout.md" "guides/vault-notes/Writing notes.md" \
  "guides/vault-notes/Vault commands.md" guides/vault-notes/VERSION guides/vault-notes/update.sh; do
  [ -f "$v/$f" ] || fail "1 missing $f"
done
[ -x "$v/guides/vault-notes/update.sh" ] || fail "1 update.sh not executable"
ok "1 new vault"

# 2. Existing vault.
e="$work/old vault"
mkdir -p "$e/.obsidian" "$e/work-notes"
echo '{"x":1}' > "$e/.obsidian/app.json"
echo 'note' > "$e/work-notes/a note.md"
snapshot() { (cd "$e" && find . -type f | sort | while IFS= read -r f; do cksum "$f"; done); }
before=$(snapshot)
echo n | bash "$repo/init.sh" "$e" > /dev/null
[ "$(snapshot)" = "$before" ] || fail "2 'n' changed files"
echo y | bash "$repo/init.sh" "$e" > /dev/null
[ -f "$e/VAULT.md" ] && [ -f "$e/guides/vault-notes/VERSION" ] || fail "2 'y' didn't add the files"
[ "$(head -n 1 "$e/VAULT.md")" = "# old vault" ] || fail "2 default name"
[ "$(cat "$e/.obsidian/app.json")" = '{"x":1}' ] || fail "2 .obsidian changed"
[ "$(cat "$e/work-notes/a note.md")" = note ] || fail "2 note changed"
if echo y | bash "$repo/init.sh" "$e" > /dev/null 2>&1; then fail "2 second run didn't stop"; fi
ok "2 existing vault"

# 3. Update with the same version.
before=$(cd "$v" && find . -type f | sort | while IFS= read -r f; do cksum "$f"; done)
out=$(VAULT_NOTES_SOURCE="$repo" bash "$v/guides/vault-notes/update.sh")
echo "$out" | grep -q "Up to date" || fail "3 same version: $out"
[ "$(cd "$v" && find . -type f | sort | while IFS= read -r f; do cksum "$f"; done)" = "$before" ] || fail "3 files changed"
ok "3 same version"

# 4. Update to a newer version.
src="$tmp/new source"
cp -R "$repo" "$src"
echo 1.1.0 > "$src/vault/guides/vault-notes/VERSION"
echo "new rule" >> "$src/vault/guides/vault-notes/Writing notes.md"
{ printf '# Changelog\n\n## 1.1.0\n\n- Test change.\n\n'; tail -n +3 "$repo/CHANGELOG.md"; } > "$src/CHANGELOG.md"
mkdir -p "$v/guides/mine"
echo "my rule" > "$v/guides/mine/My guide.md"
echo "my setting" >> "$v/VAULT.md"
vault_md=$(cat "$v/VAULT.md")

out=$(echo n | VAULT_NOTES_SOURCE="$src" bash "$v/guides/vault-notes/update.sh")
echo "$out" | grep -q "Test change" || fail "4 changelog not shown"
echo "$out" | grep -q "new rule" || fail "4 diff not shown"
echo "$out" | grep -q "Nothing changed" || fail "4 'n' message"
[ "$(cat "$v/guides/vault-notes/VERSION")" = "$(cat "$repo/vault/guides/vault-notes/VERSION")" ] || fail "4 'n' changed VERSION"

echo y | VAULT_NOTES_SOURCE="$src" bash "$v/guides/vault-notes/update.sh" > /dev/null
[ "$(cat "$v/guides/vault-notes/VERSION")" = 1.1.0 ] || fail "4 'y' didn't update VERSION"
grep -q "new rule" "$v/guides/vault-notes/Writing notes.md" || fail "4 guide not replaced"
[ "$(cat "$v/guides/mine/My guide.md")" = "my rule" ] || fail "4 user guide changed"
[ "$(cat "$v/VAULT.md")" = "$vault_md" ] || fail "4 VAULT.md changed"
[ ! -e "$v/guides/vault-notes.new" ] && [ ! -e "$v/guides/vault-notes.old" ] || fail "4 leftovers"
ok "4 newer version"

echo "All tests passed."

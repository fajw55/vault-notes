---
name: vault-notes
description: Keep notes in a Markdown vault by the vault's own guides. Use when a message starts with "vault" and a colon, such as "vault: <path>", "vault problem: <path>", "vault idea: <path>" or "vault archive: <path>", or when the user asks to write, update or capture a note in a vault. A local path alone, without "vault", does not call for this skill.
---

# Vault notes

The rules live in the vault, not here. This skill finds the vault and says which guide to read when.

## Find the vault

1. Take the path from the message, `vault <kind>: <path>`, or from "use vault <path>" in the workspace instructions.
2. Go up from that path, one folder at a time, to the first folder that holds `VAULT.md`. That folder is the vault.
3. With no path, or no `VAULT.md` on the way up, ask the user for the vault path. Never search the disk for a vault.

## Read the guides

Read each guide when its moment comes. Never skip one, even if you read it in an earlier session or believe you know the rules.

- At the start: `VAULT.md` and `guides/vault-notes/Vault commands.md`.
- Before you create, rename, move or archive anything, or when unsure where something belongs: `guides/vault-notes/Vault layout.md`.
- Before you write a note: `guides/vault-notes/Writing notes.md`.
- Other guides: when `VAULT.md` says to.

Write notes with the plain-writing skill when it is installed.

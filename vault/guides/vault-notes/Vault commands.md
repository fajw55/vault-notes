# Vault commands

A message that starts with one of these is a vault command. `<path>` is a path inside the vault.

## Start a talk

```text
vault: <path>                the vault itself
vault problem: <path>        work on a problem
vault idea: <path>           work on an idea
vault workstream: <path>     work on a workstream
vault note: <path>           work on a quick note, such as a todo list
vault archive: <path>        rename in place to zz-<date>-<slug>
vault store: <path>          move an archived item into __archive__/
```

## In a session that already knows the vault

These give no path to find the vault. With no known vault, ask the user for its path.

```text
vault new problem: <title>   create a problem
vault new idea: <title>      create an idea as one file
vault capture: <text>        save a finding, then go back to the task
vault promote: <idea path>   turn an idea into a problem, or give it one
```

## What the agent does

- `vault:` Read `VAULT.md` and wait for the task.
- `vault problem:`, `vault idea:`, `vault workstream:` Read the README or idea file, the workstream files, and `handoff/current.md` when there is one. Say in a few lines where the work stands.
- `vault note:` Read the note and wait for the task.
- `vault archive:`, `vault store:` Follow "Archiving" in [[guides/vault-notes/Vault layout|Vault layout]].
- `vault new problem:` Make a slug from the title. Create `problems/<slug>/README.md` with `status: active`.
- `vault new idea:` Make a slug from the title. Create `ideas/<slug>.md` with `status: open`.
- `vault capture:` Follow "Capture" in [[guides/vault-notes/Writing notes|Writing notes]].
- `vault promote:` Follow "Ideas" in [[guides/vault-notes/Vault layout|Vault layout]]. Ask which of the two paths to take.

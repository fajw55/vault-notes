# vault-notes

One agent skill and a set of shared rules for keeping notes in a Markdown vault. Any agent tool that loads `SKILL.md` skills, or can read Markdown, keeps notes the same way in every vault: problems, ideas, quick notes, decisions with their reasons, and a handoff to resume from.

The rules live in the vault, in `guides/vault-notes/`. The skill only finds the vault and tells the agent which guide to read when. Each vault keeps its own copy of the rules and its own version.

## Install the skill

Clone this repo, then link the skill folder into your tool's skills folder. A link keeps the skill current when you pull the repo.

```sh
git clone https://github.com/fajw55/vault-notes.git
cd vault-notes
ln -s "$PWD/skills/vault-notes" ~/.claude/skills/vault-notes   # Claude Code
ln -s "$PWD/skills/vault-notes" ~/.agents/skills/vault-notes   # Codex
```

Other tools that load `SKILL.md` skills: add the `skills/vault-notes` folder the way that tool expects.

## Set up a vault

```sh
bash init.sh <folder> [vault-name]
```

- An empty or new folder becomes a new vault.
- A folder that already holds files, such as an existing Obsidian vault, gets only `VAULT.md` and `guides/vault-notes/`, after you confirm. Your notes, folders and `.obsidian/` stay as they are.

Where the vault lives, how it syncs and how you keep its history are your own setup.

## Use it

Start a talk with the `vault` prefix and a path inside the vault:

```text
vault: <vault path>
vault problem: <problem path>
vault idea: <idea path>
```

The full list of commands is in the vault, in `guides/vault-notes/Vault commands.md`. A local path without the prefix doesn't load the skill.

Phone and web clients that can't load skills can still read the guides, because they are plain Markdown. Point the client to `VAULT.md` and `guides/vault-notes/`.

## Obsidian setup

vault-notes was built with Obsidian in mind, but Obsidian is optional. The vault is plain Markdown.

1. Open the vault folder in Obsidian as a vault.
2. In Settings > Files and links, turn on "Automatically update internal links".
3. In the same place, set "New link format" to "Absolute path in vault", so links keep the full path.
4. In Settings > General, turn on "Command line interface" and follow the prompt to register the `obsidian` command.
5. Keep Obsidian open with the vault while an agent works. The agent then renames and moves through the `obsidian` command line, and Obsidian updates the links. When Obsidian is closed, the agent asks once per session to open it, and otherwise updates the links itself.

A new vault made by `init.sh` already has steps 2 and 3. For an existing vault, set them by hand.

## Use in a process

A process, such as a team's development workflow, builds on vault-notes:

- Its skill loads vault-notes first.
- It adds its own guides in `guides/<process>/`, its own folders, and its settings in `VAULT.md`.
- It never changes `guides/vault-notes/`.

## Change a shared rule

Don't edit `guides/vault-notes/`, because an update replaces that folder. Write your own guide that says what differs, put it outside `guides/vault-notes/`, and list it under "Guides" in `VAULT.md`.

## Update a vault

```sh
bash <vault>/guides/vault-notes/update.sh
```

The script downloads this repo, shows the changes since the vault's version, and replaces `guides/vault-notes/` only after you confirm. Nothing else in the vault changes. There is no automatic update check. Read `CHANGELOG.md` for what to check in your own guides after an update.

## Tests

```sh
bash tests/run.sh
```

## License

MIT. See `LICENSE`.

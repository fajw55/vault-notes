# Vault layout

## Top folders

Create a top folder when the first note needs it.

- `problems/<slug>/`: work that needs at least checking or maintenance.
- `ideas/`: "what ifs" with no obligation.
- `quick-notes/`: notes that belong to no problem or idea, such as a todo list, a short finding or a record of one-off work. When the user asks, move items from a quick note to the right problem or idea.
- `guides/`: rules. `guides/vault-notes/` holds the shared guides and is replaced on update. User and process guides go in other folders, such as `guides/<process>/`.
- `__archive__/`: stored notes, kept for search only.

Slugs are lowercase kebab-case. Folders that this guide doesn't name stay as they are. A user guide listed in `VAULT.md` may say what they hold. Never move old notes unless the user asks.

## Problems

```text
problems/<slug>/
  README.md               what, decisions, open questions, files, current state
  spec.md                 optional
  analysis/               dated findings: <date>-<topic>.md
  workstreams/<name>/     optional
    brief.md              optional
    spec.md               optional
    plan.md               optional
    notes/                optional
  handoff/
    current.md            the one live handoff
    archive/              older handoffs
```

- Create only the files that are needed. Write the README first.
- README frontmatter: `tags`, `status` and `updated`. `status` is `new`, `active`, `paused` or `closed`. `new` means nobody has started the problem or looked at it yet. The first session that works on it sets `active`.
- README sections, in this order: What, Decisions, Proposed not decided, Open questions, Files, Current state. Leave out a section with nothing in it.
- A workstream is one piece of work with its own scope. Its files have no fixed format. How the work gets built goes there too: a new project or a branch, a worktree or not, the tracker, the code review.
- A process guide may set strict formats for workstream files. Inside that process, its guide wins.

## Ideas

```text
ideas/<slug>.md           a new idea: one file
ideas/<slug>/             an idea under investigation
  README.md
  analysis/               optional
  prototypes/             optional
  handoff/                optional
```

- A new idea is one file. Frontmatter: `tags`, `status` and `updated`. The body says what the idea is and why it may be worth doing. Later notes go in dated sections.
- When an idea needs investigation, it becomes `ideas/<slug>/README.md`.
- An idea has no workstreams.
- `status`: `open` (just caught), `exploring` (investigation or prototype under way), `parked` (kept, not now), `dropped` (not worth doing), `promoted` (became a problem or got one).
- An idea worth doing takes one of two paths. The user chooses.
  - It becomes a problem: move it to `problems/<slug>/README.md` and set `status: active`.
  - It gets a problem: create a new problem that links to the idea. Set the idea to `status: promoted` and link it to the problem.

## Archiving

Two steps. The user starts each one.

1. `vault archive: <path>` renames a problem, idea or workstream in place to `zz-<date>-<slug>`, with today's date. Set `status` to `closed` or `dropped` when it isn't set, and ask which when unsure.
2. `vault store: <path>` moves an archived item into `__archive__/` under the same top folder, such as `__archive__/problems/zz-<date>-<slug>/`. The name stays.

Leave `__archive__/` and `handoff/archive/` out of searches and link following. Read them only when the user asks. Items with the `zz-` prefix stay in searches.

## Renaming and moving

Every rename or move updates every link to the item.

1. When the `obsidian` command line exists, try it first, every time. Obsidian then updates the links.
   - A file: `obsidian vault=<vault name> move path=<old path> to=<new path>`
   - A folder: `obsidian vault=<vault name> eval code="await app.fileManager.renameFile(app.vault.getAbstractFileByPath('<old path>'), '<new path>'); return 'ok'"`
   - Paths are from the vault root.
2. When it prints that it can't find Obsidian, the app is closed. The first time in a session, ask the user to open Obsidian with the vault. Ask only once per session.
3. When the app stays closed, or there is no `obsidian` command line, rename or move on disk. Then find every link to the old path and update it.
4. After a rename or move on disk, run `obsidian unresolved` when the app answers, to find broken links.

Before an archive or a promote, `obsidian backlinks path=<path>` shows what links to the item. Read, write, search and edit frontmatter on plain files.

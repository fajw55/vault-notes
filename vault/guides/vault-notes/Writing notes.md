# Writing notes

## Style

- Write with the plain-writing skill when it is installed. Without it: short sentences, plain words, one idea per sentence.
- Set `updated` to today when you change a note with frontmatter.
- Links use Obsidian form with the path from the vault root: `[[problems/<slug>/README|text]]`.
- Text for other people, such as a PR, a tracker comment or a message, never holds a vault path or another private path. Paste the content instead.

## Decisions and proposals

- A decision says who decided, the date and why.
- A proposal says who proposed it and when. Keep proposals apart from decisions.
- Save decisions and findings as they happen. Don't wait for the end of the talk.
- When a proposal, decision or finding changes several times in one talk, keep only the last version. The exception: when a problem caused the change, write down that problem as the reason for the path taken.
- When a decision from an earlier talk changes, keep its old text and add what changed, who changed it and when.

## Handoff

- Keep one `handoff/current.md`.
- Before replacing it, move the old one to `handoff/archive/<date>-<topic>.md`.
- A handoff says where work stopped, what is done, what is not done and how to resume.

## Capture

When you notice a problem outside your current task, write a short note and go back to the task.

- The problem exists: a new `analysis/<date>-<topic>.md` in its folder, and one line in its README.
- It doesn't: a new `problems/<slug>/README.md` with `status: active`.

The user decides what happens next.

## Phone and web clients

- A client that can't edit files writes a new note `analysis/<date>-<topic>.md` in the problem it was given, with `status: unfiled`. With no problem, the note goes in `quick-notes/`.
- A client that can't create files gives the note as text in the chat for the user to save.
- The next computer session moves the content into the README or handoff and sets `status: filed`.

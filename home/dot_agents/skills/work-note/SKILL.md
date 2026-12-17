---
name: work-note
description: >
  Create or update a concise project work note with agreed behavior, decisions,
  and verification. Use when requested or when project instructions call for a
  note, including a single session working across a monorepo.
---

## Location

Reuse one note per feature. Follow the project's folder and naming conventions.
Otherwise use `<git-root>/.notes/work/` for a monorepo or
`<git-root>/../.notes/work/` for sibling repositories. The optional
`python3 ~/.agents/hooks/work-note-gate.py --where` command prints the default.
Name the note `<ticket>-<slug>.md` with a lowercase ticket, or `<slug>.md`.

## Keep routine notes short

- For a self-contained change, a few lines usually suffice. Record the outcome,
  the check and its result, and anything still open. Use the existing note
  format or start with `## Status`. Keep frontmatter when the project uses it.
- Before changing behavior, capture the agreed change and important preserved
  rules under `## Contract`. For each requirement, record the setup, expected
  result, source of the decision and check in one line when possible. Keep
  requirement IDs when the project uses them. Resolve open decisions before
  implementing the affected behavior.
- On completion, update the same note with actual results. For a bug fix,
  record the before and after checks when practical. Flag unrelated baseline
  failures and any required check that could not run.
- Omit empty sections, routine file lists and session history. Link existing
  evidence. When writing the completion message, link the note and summarize
  the result without repeating the note.

## Add detail when the work needs it

One session can use a single note while working across several parts of a
monorepo. Keep the shared contract in one place. Add sections using the
project's surface names only when separate decisions, interface details or
checks help someone pick up the work. Update the contract in place as decisions
change.

For a handoff, add the checkout, branch and observed HEAD, relevant dirty work,
evidence, blocker and next action. Follow any project-specific review or
checkpoint requirements and verify the checkout on resume.

If the project needs a new `.notes/` folder, add an `INDEX.md` and a
`work/README.md` for local conventions. Use the project's changelog convention.

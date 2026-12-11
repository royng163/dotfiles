---
name: commit-msg
description: >
  Generate a conventional commit message for staged (or unstaged) changes without committing.
  Put Jira references in the footer and include a concise body for multi-part commits.
  Follows the Conventional Commits v1.0.0 spec (https://www.conventionalcommits.org/en/v1.0.0/).
  Trigger: "commit message", "write commit", /commit-msg.
---

Generate a conventional commit message. Do NOT commit.

## Steps

1. Run `git diff --staged` — if empty, run `git diff HEAD` instead.
2. Run `git status --short`.
3. Analyse the diff to determine type, optional scope, subject, and meaningful parts for the body.
4. Verify the commit's Jira scope from the request, work note, or MR. For stacked branches,
   use the Jira keys assigned to the commit's own branch scope. Keep separately scoped
   follow-up tickets in the commit footers on their own branch.
5. When the workspace requires model attribution, use the exact model that contributed
   to the work. For Codex CLI, match `CODEX_THREAD_ID` to its rollout in the Codex
   sessions directory and read only `turn_context.payload.model` for the relevant
   turns. Use the verified model's display name, such as `GPT-6.2 Sol` for
   `gpt-6.2-sol`. A family label or configured default does not identify the
   session model. If the exact model cannot be verified, ask the user for it before
   finalizing a required `Co-authored-by:` trailer.

## Format

```
<type>(<optional scope>): <description>

<optional body>

<optional footer, e.g. Refs: HV-123>
```

## Types

The only types `config-conventional` allows (`type-enum`); use no others:

- `feat` — a new feature
- `fix` — a bug fix
- `build` — build system or external dependencies (e.g. deps, project version)
- `chore` — housekeeping; no src or test behaviour change
- `ci` — CI configuration files and scripts (e.g. `.gitlab-ci.yml`, pipelines)
- `docs` — documentation only
- `perf` — a code change that improves performance
- `refactor` — a code change that neither fixes a bug nor adds a feature
- `revert` — reverts a previous commit
- `style` — formatting/whitespace; no change to code meaning
- `test` — adds or corrects tests

Classify UAT feedback by the prior expected behavior. Use `feat` for newly requested capabilities,
including new fields in an existing report or export. Use `fix` when restoring an existing
requirement or correcting misleading wording. Follow the project's release guidance for changelog
categories.

Behavior gate: before choosing `style`, `chore`, `docs`, `ci`, or `build`, confirm runtime behavior is
unchanged. If any user-observable behavior changes (e.g. new options, altered defaults, different output),
it must be `feat` / `fix` / `refactor` / `perf` instead. Test the change against the type's stated
criterion — do not pick a type from the edit's surface appearance.

## Rules

Enforced by `config-conventional` — a message that breaks any of these fails lint:

- Type: required and lower-case, exactly one from the list above (`type-empty`, `type-case`, `type-enum`).
- Scope: optional; when present, lower-case (`scope-case`).
- Description: required (`subject-empty`); must NOT be Sentence-case, Start-Case, PascalCase, or UPPER-CASE (`subject-case`) — start lower-case. No trailing period (`subject-full-stop`).
- Header line `type(scope): description`: max 100 chars, trimmed (`header-max-length`, `header-trim`).
- Body: preceded by a blank line; each line max 100 chars (`body-leading-blank`, `body-max-line-length`).
- Footer: start the block after a blank line. Put each trailer on its own line, up to 100 characters
  (`footer-leading-blank`, `footer-max-line-length`). Put `Co-authored-by:` on the next line when
  it follows `Refs:`.
- Breaking change: append `!` before `:` (e.g. `feat(booking)!: remove legacy booking endpoint`) and/or add a `BREAKING CHANGE:` footer. `BREAKING CHANGE` must be upper-case (per the v1.0.0 spec the parser recognises).

House style (not enforced by the config, kept for quality):

- Scope: use a noun naming one affected feature area, such as `booking`, `quotation`, or `payment`.
  Put repository, portal, or layer names in the subject description when they help identify the change.
  Omit the scope when the change spans separate feature areas, as in
  `perf: optimize admin booking and invoice list queries`.
- Description: imperative present tense ("add" not "added"). The subject alone should convey the change.
- **Include a short body by default for multi-part commits**, even when the subject is clear.
  Summarise distinct behavior, rule, compatibility or downstream changes, not the file count.
  Use subject only for a genuinely single-purpose change whose subject explains it fully.
  A single-purpose change may also need a body for non-obvious rationale.
- Body: usually 2-4 concise bullets, imperative, one line each (no wrapped continuation). No prose
  paragraphs, no tables, no measurements, no restating the diff, no bullet per file. A commit
  spanning several areas may group them instead — see Grouped body.
- Explain WHY only when it is not obvious from the change and would otherwise be lost. One short clause.
- Aim for ~40-80 words when a body is needed. Keep the meaningful parts rather than dropping
  the body to meet a word target. Delete bullets that only rephrase the subject.
- List verified Jira keys in the footer only. Use `Refs: HV-123` for one key or
  `Refs: HV-123, HV-456` for multiple keys. Omit `Refs:` when there are no verified keys.

## Grouped body

Use a flat short body for ordinary multi-part commits. When several distinct domain areas
make that list hard to follow, group the body under plain label lines instead:

```
feat(booking): require contact details out of hours and notify every party

Requirements:
- Refuse the hold unless a second user and both contact numbers are supplied
- Judge the slot against the location's hours alone, never the equipment's

Notifications:
- Send the booker, equipment team and FMO a notice once the booking confirms
- Replace the ordinary confirmation out of hours rather than sending both
```

Escalate to this form only when it earns its length:

- Group related parts that need to land together. Respect an explicitly selected commit scope;
  do not ask to split it merely because the message needs a body.
- **2-4 groups**, 1-3 bullets each, **10 bullets total** across all groups. One group means a
  flat list; five means the commit is too big.
- Labels are domain areas, capitalised, ending in a colon on their own line — not layer or
  file names. "Notifications:", not "services/:" or "Backend:".
- A blank line between groups. Every bullet still one line, imperative, under 100 chars.
- Whole message under ~120 words at this size, and the subject alone must still convey the
  change — the groups add detail, they never carry the headline.

## Output

Print only the raw commit message text inside a code block. No explanation, no git command wrapping.

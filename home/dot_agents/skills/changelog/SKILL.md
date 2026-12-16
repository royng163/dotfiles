---
name: changelog
description: Write one concise, user-facing changelog per release. Compare released versions, combine backend and frontend changes, and save the entry in the workspace's shared .notes/changelog folder. Use for changelogs, release notes, or a summary of what changed between release tags.
---

# Changelog

Write one release entry to `<workspace-root>/.notes/changelog/v<VERSION>-release-notes.md`. Use the shared notes beside the repositories. If the workspace has no shared notes folder, ask before creating one. Do not commit or tag.

## Find the shipped changes

1. Use the requested release range. When only the target release is given, find the preceding reachable release tag. Prefer the published tag if the local tag points elsewhere.
2. Read the commits and relevant diffs for the released repositories. If a release pins components through submodules, compare their recorded commits at the two release points.
3. Build an internal checklist of shipped outcomes. Use commit references, merge requests and work notes to find candidate Jira tickets. For each candidate, identify the exact requirement in its summary, description, acceptance criteria or confirmed requirement clarifications. Verify the delivered behavior against the tagged code or pinned component diff.
4. Write one concise item per distinct user-facing outcome. Combine the backend, portal, PDF, email, and export changes that deliver the same ticket outcome. Combine related tickets when they describe one workflow; split a large ticket when it changes separate user tasks. Place each outcome once in the appropriate category.
5. Keep other verified user-facing changes as unlinked bullets. When updating an entry, preserve the user's edits, including intentionally removed links. Check the draft for omissions, duplicates, deferred requirements and incorrect links. Keep the research checklist and omission reasons private.

Omit internal implementation, maintenance, CI, and test changes unless they visibly affect users.

## Format

By default, end each ticket-backed bullet with the linked Jira key in parentheses, e.g. `([ABC-123](https://example.atlassian.net/browse/ABC-123))`. Use the verified Jira site for the project. Group multiple applicable keys in one pair of parentheses, separated by commas, and link each key. Repeat the link when a ticket covers several distinct outcomes.

Link a Jira key only when the ticket explicitly requires the outcome described in that bullet. A commit trailer, related workflow, implementation decision or review follow-up alone is insufficient. For example, a request to include unpaid bookings on the dashboard does not cover moving the booking filter. Separate independently added improvements from the linked outcome and leave them unlinked. If the requirement is unclear, omit the link. When both kinds appear, add a short legend explaining the distinction.

Use the version without a `v` prefix and the release date in ISO format. Start with one top-level heading and use second-level category headings.

```markdown
# 1.1.17 - 2026-11-24

## Changed

- Choose eligible payment methods from a single Pay button.

## Added

- Submit and track offline payments with proof. ([ABC-123](https://example.atlassian.net/browse/ABC-123))

## Fixed

- Preserve quotation versions and rejection history.
```

Use Changed, Added, Removed and Fixed in that order. Omit empty categories. Start each bullet with a present-tense verb, state the user or administrator outcome, and keep the full entry to a short list of the most important changes. Flag breaking changes first in their category. Leave commit details and author credits out of the release entry.

Save the file and show the release entry in the reply.

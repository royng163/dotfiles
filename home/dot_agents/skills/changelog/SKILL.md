---
name: changelog
description: Write one concise, user-facing changelog per release. Compare released versions, combine backend and frontend changes, and save the entry in the workspace's shared .notes/changelog folder. Use for changelogs, release notes, or a summary of what changed between release tags.
---

# Changelog

Write one release entry to `<workspace-root>/.notes/changelog/v<VERSION>-release-notes.md`. Use the shared notes beside the repositories. If the workspace has no shared notes folder, ask before creating one. Do not commit or tag.

## Find the shipped changes

1. Use the requested release range. When only the target release is given, find the preceding reachable release tag. Prefer the published tag if the local tag points elsewhere.
2. Read the commits and relevant diffs for the released repositories. If a release pins components through submodules, compare their recorded commits at the two release points.
3. Build an internal checklist by Jira ticket. Follow issue keys in shipped commits, merged requests, and work notes. Read the ticket summary, description, and relevant clarifications to identify the outcome and its audience. Confirm the outcome against the tagged code or pinned component diff. A ticket's status or fix version alone does not establish that it shipped.
4. Write one concise item per distinct user-facing outcome. Combine the backend, portal, PDF, email, and export changes that deliver the same ticket outcome. Combine related tickets when they describe one workflow; split a large ticket when it changes separate user tasks. Place each outcome once in the appropriate category.
5. Include verified user-facing changes that have no Jira ticket under their feature or workflow. Do not invent an issue association. Check the final draft against the checklist for omissions, duplicates, and deferred requirements. Keep the ticket mapping and omission reasons out of the release entry.

Omit internal implementation, maintenance, CI, and test changes unless they visibly affect users.

## Format

Use the version without a `v` prefix and the release date in ISO format. Start with one top-level heading and use second-level category headings.

```markdown
# 1.1.17 - 2026-11-24

## Changed

- Choose eligible payment methods from a single Pay button.

## Added

- Submit and track offline payments with proof.

## Fixed

- Preserve quotation versions and rejection history.
```

Use these categories in order: Changed, Added, Removed, Fixed. Omit empty categories. Start each bullet with a present-tense verb, state the user or administrator outcome, and keep the full entry to a short list of the most important changes. Flag breaking changes first in their category. Leave commit details, issue references, and author credits out of the release entry.

Save the file and show the release entry in the reply.

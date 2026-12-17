---
name: mr-description
description: >
  Generate a conventional MR title with a Jira suffix for one ticket or a verified duplicate pair, then
  Summary / Changes / Testing, plus a deployment checklist when needed. Changes grouped by feature with rationale only
  when non-obvious. Testing gives steps with expected outcomes and groups new cases by test file. Emphasis adapts to change
  type. Diffs against the intended MR target. Prints raw
  markdown in a code block so it is copyable.
  Trigger: "write MR", "PR body", "summarize branch", /mr.
---

A PR body lets a reviewer grasp what changed, why it matters, and how to verify it
without reading the diff. Keep it tight: short sentences, one line per bullet, no filler.

Bias hard toward brevity. The whole body should scan in under 30 seconds. When in doubt,
cut. A reviewer opens the diff for detail — the body orients, it does not transcribe.

## Defaults

- Target: honour an explicit user target; otherwise use an existing MR's actual target. For a new MR in a multi-ticket session, use the preceding ticket's branch in that repo, as recorded in the work note/session. The first ticket uses the project's release/variant base, falling back to `git symbolic-ref --short refs/remotes/origin/HEAD`. If the preceding branch has merged, verify its work is in the merge target and use that target. Include the verified parent MR under Related MRs for stacked work.
- Scope: `git log <target>..HEAD --no-merges` + `git diff <target> --stat`.
- Cover the combined outcome of all reviewable commits in the MR. Group Changes by feature.
- Keep MR status wording out of the description, including Related MRs labels.
- Print the whole body in one fenced code block (``` ``` ```) so it is copyable. No preamble, no file writing.
- No file/line counts — reviewers see those in the UI.

## Structure

```
<type>(<optional scope>): <description> (<Jira key or verified duplicate pair, when applicable>)

## Summary
<1-2 sentences: what this does and why. Lead with the outcome. Embed the issue link inline here, e.g. "... ([ABC-366](<tracker-url>/ABC-366)).">

## Changes
**<Area>**
- <what changed> ([<change label>](<verified GitLab diff URL>), [<other change label>](<verified GitLab diff URL>))

| <changed screen or PDF page> |
|---|
| <screenshot/GIF attachment or PDF-page placeholder> |

## Testing
- <command / step> → <expected outcome>
<Backend: at most 2 lines of example output.>
- [`path/to/test_file.ext`](<verified GitLab file diff URL>)
  - <scenario> → <expected behavior>

## Deployment checklist
- [ ] After deployment: <required command or manual step> → <expected result>

## Related MRs
- Backend: <backend MR URL>
- Admin portal: <admin portal MR URL>
- Client portal: <client portal MR URL>
```

Omit any section that would be empty — never print a heading followed by "none" or
"N/A". Summary and Changes are always present; Testing appears only when there is
something to say. Link the Jira ticket inline in the Summary. If the title names a duplicate pair, link both tickets. Add a Related MRs section when the feature spans repos or surfaces — if the
project keeps work notes, check the feature's note for which surfaces it touched.
Use verified URLs when available, otherwise a labelled placeholder (e.g. `Backend:
<backend MR URL>`); never ask for or invent URLs. Omit the section when the work stands alone.

## Length budget

Keep the whole body **under ~150 words**. Required deployment steps and the full list of added
test cases may extend the budget. If it does not fit, cut content
— do not compress by removing spaces or merging unrelated points into one bullet.

- Summary: **one sentence.** A second is allowed only for a fix that needs symptom + cause.
- Changes: **3-5 bullets total**, hard cap 6 — across all areas, not per area.
- Every bullet: **one line, ~15 words max**, excluding its reference suffix. No wrapped continuation lines. If a bullet needs
  two clauses joined by a dash, the rationale is probably inferable — drop it.
- Rationale: only for a decision a reviewer would question, and ~8 words max.
- Area headings: only with 2+ genuinely distinct areas **and** more than 4 bullets. Otherwise
  just list bullets with no heading.
- Testing commands and manual checks: 1-3 bullets, ~12 words each. Give each new test case
  one short nested bullet under its test file.
- One bullet per user-facing behaviour or decision, not per field/column/method/file. Name the
  shape ("Members + Equipment sheets"), not the contents.

Never include: restatements of the title, mechanism detail the diff already shows, measurement
dumps or tables, or a bullet a reader could infer from another bullet.

Set draft status when creating the MR with `glab mr create --draft` or a `Draft:` title prefix.
Leave reviewer selection and marking it ready to the author. [GitLab draft merge requests](https://docs.gitlab.com/user/project/merge_requests/drafts/)

## Emphasis by change type

Keep the structure above; shift the stress:
- **Feature** — Summary = user story; Changes span the stack; Testing = concrete steps; add visual proof for UI.
- **Fix** — Summary = symptom + root cause; Testing = the failing case now passing (regression test).
- **Refactor** — Summary asserts behavior unchanged + names the benefit; Testing = suite still green.
- **Deps** — Summary = version deltas + notable impacts; Testing = app still runs.
- **Docs/chore** — Summary = rationale + who is affected.

## Rules

- Title: read [commit-msg](../commit-msg/SKILL.md) and use its conventional subject format. Choose the type from the MR's complete branch diff against its target. Append one verified Jira key in parentheses for a single-ticket MR, as in `fix: apply the booking refund (HV-123)`. For two verified duplicate tickets in the same Jira project, write the shared project prefix once without a hyphen and separate the numbers with a slash, as in `fix: apply the booking refund (HV123/234)` for `HV-123` and `HV-234`. For duplicates across projects, separate the full keys with a slash. Omit the suffix for other multi-ticket MRs or when the key or duplicate relationship cannot be verified. Keep the full title within 100 characters, including the suffix.
- Group Changes by feature, not file. Rationale only for non-obvious decisions.
- End every Changes bullet with one pair of parentheses around all its code links. Separate links with a comma and a space, as in ([Autopay](<verified MR diff line URL>), [submission](<verified MR diff line URL>)). Keep each label concise and independently clickable.
- Link to the exact changed row in the MR's Changes view using the procedure below. Use a file anchor only when the bullet describes a whole file or GitLab cannot render a line link. Label that link as a file diff. Use an anchored commit diff only when no MR exists. Whole MR/commit pages do not satisfy a code reference. Do not use repository blob links or create GitLab Snippets. If the change is not pushed or an anchor cannot be verified, use a clearly labelled placeholder. Never invent URLs, commits or anchors, and never push to make a link available.
- Give the expected outcome for each test command or manual check. Under **Testing**, use
  one bullet per test file, even for a single file. Put the exact repository-relative path
  in backticks inside the link label. Link to that file's diff using the verified MR version
  and file hash below. If no MR exists, use a verified commit diff. If the target cannot be
  verified, keep the code-formatted path and mark the link unavailable.
- Nest one short bullet for each new case under its file, including each distinct new
  parameterized scenario and its expected behavior. Verify the paths and cases against the diff.
- Use Markdown links for Changes references and backticks for deployment commands. Keep other paths and symbols plain outside the linked test file labels.
- Include a Deployment checklist only for manual follow-up beyond existing automation. Check source, deployment configuration and work notes. Omit migration execution or confirmation when startup already applies migrations; omit the section when automation covers every step. Use unchecked Markdown checkboxes with the required timing/order, verified command or step, and expected result. Never invent commands or execute them while generating the description.
- For frontend UI changes, attach a relevant screenshot/GIF when authorized to create or update the MR. Reuse verified evidence that matches the branch, or capture it with browser-check. For a description-only request, use a placeholder instead of uploading. If evidence is unavailable, state what is missing; never invent an attachment URL.
- For PDF layout changes, include visible placeholders identifying representative PDF pages for review.
- Put screenshots, GIFs and PDF-page placeholders directly beneath the related Changes bullet or group, before the next unrelated change. Use a captioned Markdown table, with side-by-side columns when useful; do not collect visuals in a separate Screenshots or PDF previews section. Check recent user-authored MRs in the project for the established layout when available.
- Describe only this branch's commits; drop work merged in from the target.
- Omit empty sections entirely — no "none"/"N/A" placeholder headings.
- In the MR body, put Jira links only in the Summary, embedded inline. Take the tracker's URL shape from the project's own docs or an existing MR; never invent a host. Do not put the issue in Related MRs.
- Related MRs section: use the fixed labels `Backend`, `Admin portal`, and `Client portal` for related surfaces, in that order. List only the relevant surfaces. Put the label before the verified URL or labelled placeholder in each bullet, as in `- Backend: <backend MR URL>`. Use `Base` for a verified stacked parent. Keep the section last.

## GitLab Changes links

1. Resolve the MR's published base and head from `diff_refs`. Match them to its diff version via `GET /projects/:id/merge_requests/:iid/versions`. Read the version's patch using `/versions/:version_id`. A stacked MR uses its own published base.
2. Pick a visible diff row whose text supports the bullet. Reuse GitLab's rendered line permalink or its `line_code` when available. To construct a link, use `/diffs?diff_id=<version_id>&file=<hash>#<hash>_<old_pos>_<new_pos>` for GitLab 18.11. The hash is SHA-1 of GitLab's diff path (`new_path`, falling back to `old_path` when blank).
3. Initialize both counters from each unified diff hunk header. Record both counters before consuming the row. Advance only new on an addition, only old on a deletion, and both on context. Ignore the no-newline marker. The opposite-side counter can be nonzero on an addition or deletion.
4. Verify the complete fragment resolves to the intended row in that version's patch. A bare hash selects a file. Source line numbers and repeated numbers alone do not verify a row. Recompute links against the latest published diff after a push, rebase, or retarget.
5. For each Testing file link, verify the exact path in the same patch and use `/diffs?diff_id=<version_id>&file=<hash>#<hash>` to open the file as a whole.

GitLab references: [diff versions API](https://docs.gitlab.com/api/merge_requests/#retrieve-a-merge-request-diff-version) and [line codes in 18.11](https://github.com/gitlabhq/gitlabhq/blob/v18.11.0/lib/gitlab/git.rb#L113).

## Workflow

1. Get the branch and resolve the target using the precedence above. Ask only when the parent or target cannot be resolved from the session, work note or MR.
2. Enumerate scope with the commands above; exclude merged-in work (`git log --merges` to spot it). When an MR is supplied, use its actual target and head commit. Read the relevant diff and source and verify each reference targets the relevant code through a line or file anchor inside that MR.
3. Classify the dominant change type and verify the Jira scope from the request, work note, or MR. Apply the title rule above.
4. Draft the title, then Summary / Changes / Testing. Check deployment configuration and work notes for required follow-up and add a Deployment checklist when needed.
5. Check the work note for split-feature phases; if any, add a Related MRs section (last) with key-value bullets and verified URLs or placeholders.
6. Print raw markdown in one fenced code block.

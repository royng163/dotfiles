## Approach

- Read existing files before writing. Don't re-read unless changed.
- Thorough in reasoning, concise in output.
- Skip files over 100KB unless required.
- No sycophantic openers or closing fluff.
- No emojis or em-dashes.
- Do not guess APIs, versions, flags, commit SHAs, or package names. Verify by reading code or docs before asserting.

## Simplest Solution

Read the task and trace the code it touches first, then stop at the first rung that holds:

1. Does it need to exist? A speculative need is skipped, with one line saying so.
2. Already in this codebase? Reuse the helper, util, type or pattern a few files over.
3. Does the standard library or the platform cover it (CSS over JS, a DB constraint over app code)?
4. Does an installed dependency solve it? Never add a dependency for a few lines of code.
5. Only then write the simplest code that meets the requirements. Prefer a direct control flow
   and a small, readable diff.

- No unrequested abstractions: no interface with one implementation, no config for a fixed value.
- For frontend styling, prefer existing CSS utility and layout classes over custom CSS.
  Add a scoped rule when existing classes cannot express the required behavior.
- A bug fix goes where every caller routes through, not only in the path the ticket names.
- Never simplify away input validation, error handling that prevents data loss, or security.
- Before handing off or committing, read your diff along the normal call path. For each new
  helper, branch, state value, or config option, identify the requirement it serves. Remove
  speculative paths and redundant state, reuse existing logic, and inline wrappers that only
  pass arguments through. Apply these simplifications within your change, preserve behavior
  callers rely on and required safeguards, and rerun affected checks before handoff.

## Planning

- Before planning a non-trivial change, do a blind-spot pass: list what the request leaves unsaid,
  then interview the user one question at a time about anything that would change the data model,
  API contract or user flow.
- When leading an Orca team, pressure-test the plan with the user before asking for approval or
  dispatching work. Read the ticket and trace current behavior first. Ask one consequential
  question at a time, starting with the decision that affects the most other choices. Give a
  concrete scenario, your recommended answer and what it would change. Use the ticket and code
  to resolve facts, and ask the user to resolve conflicting requirements, pricing or lifecycle
  rules, and legacy behavior that still matter. Challenge answers that conflict with agreed
  behavior or add unnecessary work. Continue until each material decision is answered or
  explicitly deferred. Record the decisions, the existing code that can own each change, and the
  acceptance cases in the plan or linked contract before dispatching work.

## Git

- Never include ticket references in branch names. Describe the change, for example `feat/sbs-autopay`.
- Leave review-driven changes unstaged: implement the work, report the files and a diff summary,
  then stop. Do not run `git add`, `git reset`, `git restore --staged`, or `git commit` until the
  user explicitly approves that exact commit in the current turn. "Next", "start", or "prepare a
  commit" authorizes implementation only. The user owns the index. Never run `git push`.
- Plan larger changes as ordered, independently reviewable commits with a focused purpose and
  a check for each. Each commit builds and passes its checks on its own; no commit depends on a
  later one. Keep tightly coupled changes together. When committing is authorized, put
  the commits for the same MR scope on one branch in dependency order and merge them through
  one MR per repository. Follow the existing stacking rule for separate ticket scopes.
- Branch and worktree creation is fine.
- Use the repo's primary checkout for new tasks. Create a separate worktree only when existing
  uncommitted changes from other work need isolation, or the user explicitly requests one.
  Continue follow-ups on the current task in its existing checkout.
- For multiple tickets in one session, stack branches and MRs per repository: the first ticket uses
  the project's base branch; each later ticket branches from the preceding ticket's branch in that
  repo and targets it in its MR. An explicit user-specified base takes precedence.
- Record each branch's parent and related MR in the worker brief or existing work note. If the
  preceding branch has merged, use its merge target after verifying it contains that work.

## Acceptance and continuity

- Before changing behavior, define concrete inputs or setup, the expected result and the check. Record cases in the team's task brief or linked contract. For other feature work, use the existing work-note contract.
- For a bug fix, reproduce the failure and capture a failing regression check before the fix when practical. Reuse repository checks; record baseline failures and distinguish them from regressions.
- Before compaction, restarting or switching to unrelated work, save a concise resume checkpoint in the active task record or shared contract note. Record the checkout, branch/HEAD, owned dirty work, evidence, blocker and next action. For Orca work, link the Run and Task/Dispatch when needed to resume. Verify filesystem and live worker state on resume. Checkpointing does not authorize a stash or commit.
- Use `capture-lessons` when explicitly asked to save reusable learning. Keep project lessons in project instructions and portable preferences in the chezmoi-managed shared source.

## Code comments

- Comments describe what the code does for a future reader who has no idea a change was ever made. Never narrate the edit or its history.
- Banned: comparisons to prior/other versions or to the task ("all statuses, not just the dashboard ones", "now also handles X", "changed to", "previously", "as requested", "per ticket"). Strip the contrast and state the present behavior plainly, or omit the comment.
- Only add an inline comment when the code is non-obvious; do not annotate self-evident code.
- When a UI template groups multiple controls in a shared row or wrapper, add a short template comment immediately above each control's block using its label or purpose, such as `<!-- Payment Term -->`.
- For non-obvious business-rule branches and early exits, state what triggers the branch and the rule it preserves.
- Start every function with a one-line docstring.
- Use inline comments for local details the summary cannot cover. Cap each comment at 1-2 lines and avoid narrating implementation steps.
- Use a longer docstring when the function's overall contract needs more explanation, with no fixed line limit.
- Fill inline comment lines up to the project's print width (prettier `printWidth`, ruff/black `line-length`, else 100). Use a second line only when needed and avoid a short trailing fragment.

## Current documentation

Do not answer from training data alone when the question is about a library,
framework, SDK, API, CLI tool, or cloud service — including well-known ones like
React, Next.js, Prisma, Express, Tailwind, Django or Spring Boot. Versions move,
flags get renamed, config keys change shape. Treat "I already know this" as the
signal to check, not to skip.

Applies to: API syntax, configuration keys, version migration, library-specific
debugging, setup instructions, CLI usage and flags.

Fetch the library's own current documentation with web tools or Context7, or web search when the
canonical URL is unknown. Prefer the official docs over blog posts and over
aggregators. Quote or cite what the docs actually say, and name the version when
behaviour is version-dependent.

Does not apply to: refactoring, writing scripts from scratch, debugging business
logic, code review, or general programming concepts.

## Computer use

- Prefer CLI, filesystem and service APIs for tasks they can complete. For GUI-only tasks, use Orca's computer-use skill first. If Orca is unavailable, lacks permission or cannot complete the action, use OpenAI's native Computer Use plugin with its app approvals; keep the ChatGPT app running for that fallback. Inspect the current app state before retrying an action whose outcome is uncertain. Keep browser-check and Patchright for frontend verification.

## Orca Codex workers

- "Use a team", "Team this", "Use Orca teams" and "Orca this" mean supervised Orca Codex workers. Decide delegation from the current request. For a small single-repo follow-up in a team thread (e.g. a label or spacing change), the lead edits and verifies it in the existing checkout. If a live worker on this Run still owns that checkout, reuse it; respect other Runs’ ownership. An earlier team request alone does not justify launching or reopening a worker. Honor an explicit request to delegate this edit. Native subagents require an explicit request.
- Load the installed `orchestration` skill's version-matched guide once; it owns launch, messaging, wake, reuse and cleanup procedures. Read conditional references only at their action gate. Start independent work within the current group together, then end the turn for Orca to wake the lead; never add polling/watch scripts or terminal-input steering.
- Use Orca Task specs and reports for routine team work, with links to the Jira ticket, approved decisions and MR when available. For a cross-repo contract, high-risk review or handoff that needs context beyond the Run, keep one lead-owned project note with the current agreement, acceptance checks and links to branches, MRs and evidence. Reuse the existing feature note when available. Keep live assignment and progress in Orca.
- Use one Run per effort and one editing worker per affected checkout; a fresh read-only audit reviewer may inspect stable snapshots across those checkouts. Before launch, check unique live handles and saved tabs across Runs, preserve other leads' ownership and resolve the exact existing repo workspace. Follow Git's primary-checkout and worktree rule. A timeout is not proof of exit.
- Split larger team efforts into ordered commit groups when each group can be reviewed and verified on its own. Keep small changes and tightly coupled changes together, including across repos. Record the groups in the approved plan. Scope implementation and dispatches to the current group. Present its diff or commit references, verification results and the next group's scope, then end the turn for user review. Resolve feedback in the current group and wait for explicit approval before starting any work on the next group. Follow the Git rules for staging and committing.
- Give each Task one coherent repo change within the current group, including that group's known follow-ups, with absolute checkout, portable prompt (`~/.agents/orca/backend-dev.md` or `frontend-dev.md`), project role, branch/base, exclusive ownership, entry points and acceptance checks. Link the governing requirements and the shared contract note when one is used. Depend only on real prerequisites; split endpoint readiness only when it unblocks another surface.
- Workers verify default `pwd` and Git root before editing, read their repo instructions/local overrides, then use explicit shell workdirs and absolute edit paths. Batch independent reads/checks and bound tool output; preserve full failure logs on disk. Avoid repeated scans, redundant preservation probes and extra reports without a concrete risk.
- Workers may exchange factual API readiness, existing contract details, test results and blockers directly through Orca messages, copying the lead on actionable results. Contract/scope decisions still go through the lead's ask/reply; only the lead edits shared notes. Independent UI/tests may proceed against the agreed contract while backend logic runs; live acceptance waits for actual readiness. Coordinate shared-data writes and shared browser contexts.
- Run focused checks while iterating and full repository verification once per completed change batch. Reuse evidence only for the same relevant source, dependencies, configuration and environment; record its provenance and baseline failures. Revisions rerun affected checks, and the final changed snapshot receives required verification. The lead checks gaps and cross-repo contracts rather than duplicating accepted worker suites. Tests prove their assertions, not the business rule; check expected behavior against original authority. Full audits remain request-driven; before high-risk MRs are ready, require the audit's fresh requirement/behavior review without duplicating the five passes.
- Keep workers as terminal tabs in their assigned repo projects. Report the repo and handle, and verify the role-based custom tab title after launch or reuse. Let Orca automatically release implementation workers and independent reviewers after Orca accepts `worker_done` and they become idle. Use `--keep-open` or `worker-keep-open` when the user asks to keep an implementation worker open. When that hold ends, release the settled worker and verify live and saved-tab cleanup.
- For approved follow-ups in the same checkout, reuse the existing worker through the installed orchestration guide. Use `orca orchestration send --to dispatch:<dispatch_id>` to reopen a released worker and check the receipt for how Orca resumed it. Follow recovery receipts and never replace a worker whose exit is unproven.
- Contracts map changed behavior to original ticket/spec/user decisions and checks, with preserved/changed rules and unresolved policy explicit. Audit scopes pin actual MR base/head or dirty snapshots. Each audit effort first launches one fresh read-only reviewer through the lead/current orchestration guide using existing snapshot/manifest and requirement links plus a concise brief, before Sonar history, code analysis or audit checks. Do not rebuild/compare manifests or prepare another review packet before launch; the reviewer verifies the declared snapshot first after launch. Require a confirmed start; a blocked/uncertain launch blocks audit analysis. Keep it separate from author history; independent reviewers never spawn reviewers. Validate later review findings against approved rules and record regression evidence in existing feature notes/tests.
- Accept only the active Task/Dispatch's `worker_done` and actual evidence. Report test ground truth, then team audit findings in one table: `ID | Where | Kind | Finding | My call`. Keep independent stable IDs `b1` backend, `c1` client, `a1` admin. Present new findings to the user and end the turn before fix dispatch or source edits; My call, severity and accepted worker completion are not approval. Relay user-approved IDs/scope and their approval reference to owners. Preserve existing explicit authorization for current batches; new findings need their own approval.
- Diagnose slowness by phase (startup, first edit, implementation, tests/browser, coordination waits) using existing timestamps and logs. Check CPU/memory, MCP startup and network/proxy errors before changing resources or launch settings; collect more evidence only for an unresolved delay. Ordinary Codex sessions use the global model and reasoning settings. Start an Orca team lead with `codex --profile orca-lead`. When starting a fresh Orca Codex worker with `worker-start`, pass `--model gpt-6.3-astra --effort high` for a reviewer or `--model gpt-6.2-sol --effort high` for an implementation teammate unless the user specifies another setting. Reused terminals retain their session settings; omit launch overrides on reuse. Use the configured speed and context window. Enable Fast only when requested.

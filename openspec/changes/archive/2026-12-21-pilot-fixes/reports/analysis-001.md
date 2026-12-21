# Analysis report: pilot-fixes / Analysis 1 (final review)

## Review target

- Reviewer / role: code analyzer subagent / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code (version not visible to the subagent) / auto mode / `claude-opus-5-5`
- Date: 2026-12-21 08:21 UTC
- Change root / assignment: `openspec/changes/pilot-fixes` / Analysis 1
- Task and requirement references: tasks 1.1, 1.2, 2.1, 3.1, 4.1; the deltas in [specs/](../specs/); design decisions 1 to 9 in [design.md](../design.md)
- Scope and relevant neighboring paths: `git diff debd80b -- roles templates docs/how-to.md docs/ledger.md docs/profile-example.md README.md scripts tests`. Generated copies under `plugin/` and `codex/` were checked only as build output. Neighbors read: `scripts/crew.ps1` (tables, `Add-Problem`, `Read-Profile`, `Split-Sections`, `Invoke-Check`), `roles/qa.md`, `roles/developer.md`, `roles/code-analyzer.md`, `roles/bug-hunter.md`.
- Baseline commit: `debd80b`
- Implementation identity (before): `head=de7131d baseline=debd80b files=28 diff=d2d7e7b72015 untracked=0/e3b0c44298fc`
- Before/after identity: after the analysis the same command gave the same summary line. No unexpected change.
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Build output | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | "Up to date: 54 generated files." exit 0 | The `plugin/` and `codex/` changes are build output |
| One rule in one place | Read the diff of `roles/pm.md`, `roles/workflow.md`, templates, `docs/ledger.md`, `docs/how-to.md`, `README.md`; searched for the agent limit, `/agents`, the Codex line and `defaultBranch` outside `plugin/`, `codex/`, `openspec/` | Agent limit: one rule in `roles/workflow.md`; the how-to points to it. Codex line: README and how-to, as the `distribution` spec requires; no conflict. Next-step order: `roles/pm.md`, plus the restatement in the profile template that the `profile` spec requires. Base branch: see ANALYSIS-003. | ANALYSIS-003, ANALYSIS-005 |
| Developer choices (ledger History, Build 3) | Read `scripts/crew.ps1` and the new tests | `-Now`: see ANALYSIS-001. Stage check on number or gate only: matches design decision 8 and is the simplest check. No warning for a missing Stage line: simplest; the template always has the line. Base branch warning on `.agents/profile.md`: same file as the other profile problems (`Test-Keys`). | ANALYSIS-001; the other three choices are the simplest design |
| Fit with `crew check` structure | Compared `Test-Ledgers` and `Test-BaseBranch` with `Split-Sections`, `Read-Profile`, `Test-Addons` and `Invoke-Check` | The Stage check parses headings again, without the fence handling of `Split-Sections`. `Test-BaseBranch` sits in the ledger region and checks `$Profile` itself, while `Test-Addons` is called under `if ($profile)`. | ANALYSIS-002, ANALYSIS-006 |
| Probe of the Stage check | A disposable repository in the session scratchpad (deleted after): a current ledger with `- Stage: 2. Build` in Now, and a fenced `## Now` / `- Stage: Closed` under `## Before format 1`; ran `crew.ps1 check` | Output: `warning: openspec/changes/demo: The Stage line ... It is: '- Stage: Closed'` | False warning confirmed. ANALYSIS-002 |
| Targeted tests | `Invoke-Pester -Path tests/Check.Tests.ps1, tests/Migrate.Tests.ps1 -FullNameFilter '*Stage*','*base branch*','*History*','*given time*'`, run from the scratchpad folder | 9 passed, 0 failed (97 not run by the filter) | The full suite is QA's. No `testResults.xml` left. |
| Lighter context (roadmap step 3) | Read the template and example profile changes, `templates/brief.md` | Brief: one "Worktree" line, read by every specialist; small and needed. Profile example: the parity and two-systems rules moved into sections that specialists read, which is the purpose. Guidance text was added inside profile content. | ANALYSIS-004 |
| Performance | Inspection | `Test-Ledgers` reads each open ledger a second time; `Test-BaseBranch` runs at most two `git rev-parse` calls. | Not significant; no finding |

## Findings

### ANALYSIS-001: Remove the test-only `-Now` parameter

- Severity: suggestion
- Related task / requirement: 3.1; `ledger` "A migration writes its History entry"
- Locations: `scripts/crew.ps1:44-45` (help), `:52` (parameter), `:838` (use); `tests/Migrate.Tests.ps1:181-187` (its only user)
- Observation: `-Now` exists only so that a test can set the time. The only test that passes it is "uses the given time for the History heading", which tests `-Now` itself. The requirement is already proved by "writes its own first History entry ..." (`tests/Migrate.Tests.ps1:160-170`), which matches the heading with the pattern `\d{4}-\d{2}-\d{2} \d{2}:\d{2}`. So the parameter and its test check nothing that the requirement needs. It also adds an unvalidated option to the user-facing script. No environment variable or injected clock exists elsewhere in the script, and none is needed.
- Proposed improvement and benefit: delete the parameter, its help block, the `if ($Now)` branch (use the UTC time always) and the test. About 12 lines less, and one less option on the user's command line.
- Behavior-preservation risks: none for users. The kept test still checks the heading format, the summary lines and the absence of the placeholder.
- Evidence type: source observation
- Verification / measurement plan: run `Invoke-Pester -Path tests/Migrate.Tests.ps1`; `build.ps1 -Verify`.
- Relationship: none

### ANALYSIS-002: The Stage check repeats section parsing and gives a false warning for a fenced `## Now`

- Severity: suggestion
- Related task / requirement: 3.1; `crew-check` "Stage line problems"
- Locations: `scripts/crew.ps1:875-885` (`Test-Ledgers`); the helper it could use: `scripts/crew.ps1:593` (`Split-Sections`, fence-aware, used by `migrate` at `:733` and `:744`)
- Observation: the new loop finds `## ` headings with its own regex and ignores code fences. A migrated ledger keeps older text in a fence under `## Before format N`, and a History entry can quote text in a fence. When that text has a `## Now` heading and a `- Stage:` line, the check reports it. The probe in "Analysis performed" shows the false warning, while the real Now block says `- Stage: 2. Build`. The script already has `Split-Sections` for this job, so there are now two heading parsers for one ledger format.
- Proposed improvement and benefit: take the first section with the heading `Now` from `Split-Sections`, then the first `- Stage:` line in it, and test that line. This is about as short as the current loop, removes the second parser and handles fences the same way as `migrate`.
- Behavior-preservation risks: the three Stage tests and the archived-change test must still pass. `Split-Sections` compares headings by text; keep the case-sensitive `Now` match (`-ceq`).
- Evidence type: measured result (the probe) and source observation
- Verification / measurement plan: add the probe case (a fenced `## Now` with a bad Stage line after a good Now block) as a test, or check it once by hand; run the Stage tests with `-FullNameFilter '*Stage*'`.
- Relationship: none

### ANALYSIS-003: The Commits paragraph keeps the older rule for creating the change branch

- Severity: suggestion
- Related task / requirement: 1.1; `roles` "A change starts from the base branch"; design decision 1
- Locations: `roles/workflow.md:137` ("When the checkout is on the default branch, the profile's `commits.defaultBranch` in its "Settings and extensions" section, create a change branch first."); the new rule at `roles/workflow.md:76-80` ("Base branch and worktrees")
- Observation: the new section says where a change starts: from the base branch, in the current checkout or in a worktree, with the fallback to the repository's default branch. The Commits paragraph still says to create the change branch at commit time when the checkout is on the default branch, and it defines `commits.defaultBranch` again without the fallback. So two sentences now say when and from where the change branch is made, and they differ in timing and in the fallback. This is a leftover of the model before this change.
- Proposed improvement and benefit: delete the sentence from the Commits paragraph, or replace it with "Commit on the change branch (see "Base branch and worktrees")". One rule in one place, and the Commits paragraph gets shorter. Keep the merge sentence, which names the merge target.
- Behavior-preservation risks: the guard "do not commit on the default branch" must stay true. The new section already makes every change start on a change branch; if the PM wants the explicit guard, keep it as "Never commit a change on the base branch."
- Evidence type: source observation
- Verification / measurement plan: read the "Base branch and worktrees" and "Commits" sections together; `build.ps1 -Verify`.
- Relationship: none

### ANALYSIS-004: Guidance text inside profile content is read on every run

- Severity: suggestion
- Related task / requirement: 2.1; design decision 7; roadmap step 3 (lighter context)
- Locations: `docs/profile-example.md:37` (first bullet of "Product rules"); `templates/profile.md:97` (the parenthetical in the "Safety" example)
- Observation: the template's intro of "Product rules" (`templates/profile.md:51`) already tells the author where rules for specialists go. The example profile repeats it as a profile rule ("Only the PM reads this section. ... The parity rule and the rule for the two systems are in "Layout" and "Tests"."). In a real profile this line is read by the PM in every session and gives no project fact. The template's "Safety" example ends with "(A rule for code goes in this section, because specialists do not read "Product rules".)". An author who copies the example gets this note into "Safety", which every specialist reads in every run.
- Proposed improvement and benefit: delete the first "Product rules" bullet of the example. In the template, move the parenthetical out of the example list, or delete it, because the "Product rules" intro already says it. Less text per run, and the example shows only project facts.
- Behavior-preservation risks: the `profile` scenario "A product decision that changes code" stays met by the template's "Product rules" intro.
- Evidence type: source observation
- Verification / measurement plan: read the template and the example; `crew check` on the example is not affected (headings unchanged); `build.ps1 -Verify`.
- Relationship: none

### ANALYSIS-005: The template says specialists read "only" five sections, but the roles also read "Product"

- Severity: suggestion
- Related task / requirement: 2.1; `profile` "The template guides product rules and rules for specialists"
- Locations: `templates/profile.md:51`; `roles/developer.md:11`, `roles/qa.md:11`, `roles/code-analyzer.md:13`, `roles/bug-hunter.md:13` ("the project described in the profile's "Product" section"); add-on sections, for example the "Azure" section that an add-on names
- Observation: the new sentence "Specialists read only "Commands", "Layout", "Scope of robustness", "Tests" and "Safety"" contradicts the roles, which start from the profile's "Product" section, and add-ons, which can name their own section for their readers. The rule a reader takes from it (put specialist rules in a section that specialists read) is right, but the list is not complete.
- Proposed improvement and benefit: drop "only", or write "Specialists do not read this section. They read "Product", "Commands", "Layout", "Scope of robustness", "Tests", "Safety" and the sections of their add-ons." The template and the roles then agree.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: read the sentence against the four role files; `build.ps1 -Verify`.
- Relationship: none

### ANALYSIS-006: `Test-BaseBranch` is in the ledger region and repeats the profile guard

- Severity: suggestion
- Related task / requirement: 3.1; `crew-check` "Base branch problems"
- Locations: `scripts/crew.ps1:889-903` (inside "Ledger helpers", which starts at `:562`); call at `:950`; the existing pattern at `:916` (`if ($profile) { Test-Addons $kit $profile }`)
- Observation: the function checks a profile setting, not a ledger, but sits in the ledger region. It returns early on a missing profile, while the other profile checks are called under `if ($profile)`. It also checks `Get-Command git` after it has found `.git`, a path that the single user does not hit.
- Proposed improvement and benefit: move the function next to `Test-Addons`, call it as `if ($profile) { Test-Addons $kit $profile; Test-BaseBranch $profile }`, and drop the first guard. Optionally drop the `Get-Command git` guard. Two or three lines less, and the profile checks stay in one place.
- Behavior-preservation risks: the call order changes the order of output lines; the tests match by pattern, not by order. Without the `git` guard, a missing `git` throws under `$ErrorActionPreference = 'Stop'`; keep the guard if that matters.
- Evidence type: source observation
- Verification / measurement plan: run the base branch tests with `-FullNameFilter '*base branch*'`.
- Relationship: none

## Re-verification

None: this is not a recheck.

## Assessment and limitations

- Answers to the assignment's questions:
  1. Each new rule has one home, except ANALYSIS-003 (the change branch rule in "Commits") and the inexact list in ANALYSIS-005. The Codex line is in the README and the how-to because the `distribution` spec requires both. The README also repeats the "answers as itself" note and the two questions, but it links to the how-to and does not contradict it. The template's sentence on the next step without a roadmap repeats `roles/pm.md`, as the `profile` spec requires.
  2. The Stage check on number or gate, no warning for a missing Stage line, and the base branch warning on `.agents/profile.md` are the simplest designs. `-Now` is not needed at all (ANALYSIS-001). An environment variable or a clock would add code for the same nothing.
  3. The new code uses `Add-Problem` and `Get-LedgerState` correctly. It duplicates the ledger heading parsing of `Split-Sections` (ANALYSIS-002) and places the base branch check outside the profile checks (ANALYSIS-006).
  4. The brief's "Worktree" line is small and needed. Moving the example's parity and two-systems rules into sections that specialists read adds text to every specialist run, but that is the purpose of the move: specialists do not read `roles/workflow.md`, where the matching Crew rule lives. ANALYSIS-004 names the guidance text that adds context without a fact.
- Considered and not raised: the git isolation setup of the tests is now in three places (`tests/Check.Tests.ps1:705-706`, `:773-774`, `tests/Migrate.Tests.ps1:426`); a shared helper would add about as much code as it removes. The new worktree test (`tests/Check.Tests.ps1:805-817`) is the only proof that a `.git` file works, so it is not a duplicate.
- Not performed: the full Pester suite (QA runs it); `build.ps1` without `-Verify` (it writes).
- Writes: only this report, and a disposable probe folder in the session scratchpad, deleted after the probe.
- No finding blocks the change. All six are suggestions for the PM's triage.

# Analysis report: addons / 001

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-20 09:52 UTC
- Change root / assignment: `openspec/changes/addons` / milestone review of task group 1
- Task and requirement references: tasks 1.1-1.5 ([tasks.md](../tasks.md)); design decisions 1-5 ([design.md](../design.md)); spec deltas `review-settings`, `addons`, `profile`, `roles` ([specs/](../specs/))
- Scope and relevant neighboring paths: `roles/workflow.md`, `roles/pm.md`, `roles/contract.md`, `templates/brief.md`, `templates/ledger.md`, `templates/profile.md`, `docs/how-to.md`, `docs/profile-example.md`, `docs/ledger.md`, `README.md`. Neighbors read: `roles/qa.md`, `templates/qa-report.md`, `roles/pm-output-style.md`, `scripts/crew.ps1`.
- Baseline commit: `f3af746`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline f3af746 -Paths roles templates scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md README.md plugin codex` -> `head=f3af746 baseline=f3af746 files=29 diff=358ffff4ea96 untracked=0/e3b0c44298fc`
- Before/after identity: the same command after the analysis gave the same summary line. No unexpected change.
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Copies of one rule: review defaults | Read `roles/workflow.md`, `roles/pm.md`, `templates/profile.md`, `templates/brief.md`, `docs/how-to.md`, `README.md` | The defaults (`qa` and `code-analyzer`, `fixRounds` 2) are written only in `roles/workflow.md:52-54`. The profile template and the how-to point to the workflow. | Passed. Other rules have copies: ANALYSIS-005, -006, -007, -008, -011 |
| Contradictions | Read the new section against the rest of the workflow, the PM role, the contract and the templates | `final` without `qa` and the QA-only commit gate; "never removes or relaxes" and the `review` override; add-on rules that place a role | ANALYSIS-001, -002, -004, -009 |
| Leftovers of tiers, `reviewTier`, `optionalRoles` | `grep -rn -i "tier\|optionalRoles\|reviewTier\|milestone\|both"` over `roles templates docs README.md plugin codex scripts tests` | `roles/qa.md:27` and `templates/qa-report.md:28` still name "the tier". `optionalRoles` and `reviewTier` stay only in `scripts/crew.ps1` and `tests/` (group 3) | ANALYSIS-003, ANALYSIS-010 |
| Spec scenarios against the text | Read each `review-settings` scenario and the `addons` scenarios "The profile turns add-ons on" and "Add-on rules reach their readers" against `roles/workflow.md` | No review key, small product, light review of documentation, recheck by finder, empty `final`, add-on off, QA reads an add-on: each can be checked against the text | Passed, with the gap of ANALYSIS-001 for a `final` with no `qa` |
| Generated files | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 34 generated files.` | Passed |
| Ledger template first line, brief template size | `git diff f3af746 -- templates/ledger.md`; `wc -l templates/brief.md` | Only line 42 of the ledger template changed. The brief template has 40 lines (38 at the baseline) | Passed. The two new lines are a small growth; not a finding |
| Pester | Not run | QA runs it on the same target. The known failure of the profile template test is expected until group 3 | Not performed |
| Performance | Not applicable | Role text only | Not applicable |

## Findings

### ANALYSIS-001: A `final` list without `qa` blocks the commit gate and verify

- Severity: warning
- Related task / requirement: 1.1; design decision 2; `review-settings` "Review defaults that the profile can override"
- Locations: `roles/workflow.md:53` (`final` accepts any reviewer), `roles/workflow.md:121` ("confirm the current QA report has a passing hygiene check"), `roles/workflow.md:11` ("verify's ... criteria through independent QA evidence")
- Observation: The `review` setting lets `final` be, for example, `["code-analyzer"]` or `["bug-hunter"]`. Then the finished change has no QA report. The commit rule needs a current QA report with a passing hygiene check, and the apply rule needs independent QA evidence for verify. With such a setting the PM can never commit, or it skips the hygiene check, which is a base rule of the role contract. All examples in the design and the spec deltas name `qa` in `final`, so no agreed scenario needs a `final` without `qa`.
- Proposed improvement and benefit: Decision for the PM, as it changes design decision 2. Recommended: `final` always names `qa`. Write it in the `final` bullet of the workflow ("The list always names `qa`; a profile that leaves it out conflicts with the base: add `qa` and tell the user"), and add the check to `crew check` in group 3. Alternative: move the hygiene search to the PM when `final` has no `qa`; this keeps a gap for "independent QA evidence".
- Behavior-preservation risks: None for the defaults and the small-product example. A profile with `final: ["code-analyzer"]` becomes an error.
- Evidence type: source observation
- Verification / measurement plan: Read the `final` bullet and the Commits section together; in group 3, a Check test for a `final` without `qa`.
- Relationship: none

### ANALYSIS-002: "The profile never removes or relaxes a rule" contradicts the `review` override

- Severity: warning
- Related task / requirement: 1.1, 1.4; design decision 1 (settings layer)
- Locations: `roles/pm.md:14`, `templates/profile.md:5`, `docs/profile-example.md:5`
- Observation: The three files still say that a profile adds to Crew's rules and never removes or relaxes one. The `review` setting removes the group reviews (`groups: []`) and the code analysis of the final target (`final: ["qa"]`). A PM that reads `roles/pm.md:14` first can treat the small-product setting as a relaxation, follow Crew and report a conflict. This breaks the `review-settings` scenario "A small product". `roles/pm.md:15` names the settings in the next line, but does not say that they are the exception.
- Proposed improvement and benefit: Name the exception once, in `roles/pm.md:14`: "the profile adds to Crew's rules and never removes or relaxes one, except the defaults that the workflow lists as settings". In `templates/profile.md:5` and `docs/profile-example.md:5`, add "Settings such as `review` are the exception: they override a default of the workflow." Then `roles/pm.md:15` can go into line 14.
- Behavior-preservation risks: None. The base rules stay closed to the profile.
- Evidence type: source observation
- Verification / measurement plan: Read the three locations against the small-product scenario.
- Relationship: none

### ANALYSIS-003: QA role and QA report still name the removed review tier

- Severity: warning
- Related task / requirement: 1.1 (replace the fixed review tiers)
- Locations: `roles/qa.md:27` ("In a light review (the tier that your assignment names, defined in the workflow)"), `templates/qa-report.md:28` ("In a light review (the tier that the assignment names)"), and their generated copies in `plugin/` and `codex/`
- Observation: The workflow no longer defines tiers. QA's role text points to a definition that does not exist. The light review is now the case "a group that changes only tests, scripts, configuration or documentation" in `roles/workflow.md:52`. QA needs the assignment to say "light review", but no field of the assignment table (`roles/workflow.md:18-29`) and no rule of the new section tells the PM to say it.
- Proposed improvement and benefit: In `roles/qa.md:27` and `templates/qa-report.md:28`, write "In a light review (your assignment names it; the workflow defines it)". In `roles/workflow.md:52`, add "Name the light review in the assignment." `roles/qa.md` is outside the permitted paths of every group; the PM must add it to a group (group 2 is the natural place).
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: `grep -rn -i tier roles templates` finds no hit.
- Relationship: none

### ANALYSIS-004: An add-on's rules can place its role outside the `review` setting

- Severity: warning
- Related task / requirement: 1.2; design decisions 1 and 6
- Locations: `roles/workflow.md:63` ("only where the `review` setting names it, or the add-on's rules say")
- Observation: Design decision 1 says that an add-on cannot change a setting, so "the result of a setting has one place to look". Design decision 6 says that the bug hunter runs where the `review` setting names it. The words "or the add-on's rules say" let an add-on add a reviewer to the groups or the final target outside `review`. That is a second mechanism for one job, and no add-on of this change uses it (the Azure add-on has no role).
- Proposed improvement and benefit: Remove "or the add-on's rules say". If a later add-on needs a role outside review, a later change can add it with a requirement.
- Behavior-preservation risks: None for this change.
- Evidence type: source observation
- Verification / measurement plan: Read `roles/workflow.md:63` against design decision 1.
- Relationship: ANALYSIS-007 (the same bullet repeats line 60)

### ANALYSIS-005: The `fixRounds` stop rule is written twice in the workflow, with two names

- Severity: suggestion
- Related task / requirement: 1.1 ("each default once")
- Locations: `roles/workflow.md:54` ("After this many failed fix rounds on one finding, stop and ask the user"), `roles/workflow.md:100` ("After `fixRounds` failed fix-and-recheck cycles on the same finding, stop. Escalate ...")
- Observation: The default is written once, but the stop rule is in two places of the same file. One says "fix rounds", the other "fix-and-recheck cycles". The plain-words rule asks for one word for one thing. `roles/pm.md:27` and `:41` use "rounds" and point to the setting, as task 1.1 asks.
- Proposed improvement and benefit: Keep the rule at line 100 and write "fix rounds" there. At line 54 keep only "a whole number from 1 to 5. Default: 2. See 'Finding triage and fix routing'."
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: `grep -n "cycle" roles/workflow.md` finds no hit.
- Relationship: none

### ANALYSIS-006: The recheck rules are split between two sections

- Severity: suggestion
- Related task / requirement: 1.1 (the recheck by the finder)
- Locations: `roles/workflow.md:56` ("A reviewer reads the finding, the diff and the evidence when it rechecks a fix"), `roles/workflow.md:99` and `:103`
- Observation: Who rechecks and what a recheck assignment names are in "Finding triage and fix routing". What the rechecker reads is in the review setting section. This is the remainder of the old "Fix" tier.
- Proposed improvement and benefit: Move the sentence of line 56 into the bullet of line 99. The review setting section then holds only the setting.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read the triage section; all recheck rules are in it.
- Relationship: none

### ANALYSIS-007: Two add-on rules are written twice

- Severity: suggestion
- Related task / requirement: 1.2 ("no rule is in two files")
- Locations: `roles/pm.md:23` ("The PM has read each add-on that is on") and `roles/workflow.md:62` ("Read each add-on that is on at stage 1, before you plan"); `roles/workflow.md:60` ("you do not start its role") and `roles/workflow.md:63` ("Start the role ... only when that add-on is on")
- Observation: The read rule is in two files. The start rule is in two adjacent bullets of one file.
- Proposed improvement and benefit: Keep the read rule in the loop table of `roles/pm.md` (it is a "finished when" condition) and remove "Read each add-on that is on at stage 1, before you plan." from the workflow, or the reverse. Remove "and you do not start its role" from line 60.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read both files; each rule is once.
- Relationship: ANALYSIS-004

### ANALYSIS-008: The conflict rule for the PM is in two files

- Severity: suggestion
- Related task / requirement: 1.2 ("a conflict goes to the user"; "no rule is in two files")
- Locations: `roles/pm.md:14` (profile or project role: follow Crew, tell the user, propose a fix in Crew or in the project), `roles/workflow.md:64` (add-on: follow Crew, tell the user, propose a fix in the add-on)
- Observation: One rule for the PM, in two files, for two kinds of source. `roles/contract.md:12` is the specialist's form and is needed.
- Proposed improvement and benefit: Write `roles/pm.md:14` as "Where a profile, an add-on or a project's role contradicts a Crew rule, ..." and remove `roles/workflow.md:64`. This fits the fix of ANALYSIS-002.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: `grep -n "contradicts" roles/workflow.md roles/pm.md` finds one PM rule.
- Relationship: ANALYSIS-002

### ANALYSIS-009: Completion and the Accept stage still read as two fixed reviews

- Severity: suggestion
- Related task / requirement: 1.1; `review-settings` "A small product"
- Locations: `roles/workflow.md:125` ("a current report from each role that the `review` setting names for the target, and from the roles of `final` for the finished change"), `roles/pm.md:28` ("All groups are built and reviewed")
- Observation: The completion sentence names the final roles twice: the first clause already covers the final target. With `groups: []`, "all groups are ... reviewed" can make the PM look for group reviews that the setting removed.
- Proposed improvement and benefit: Completion: "a current report on the finished change from each role of `final`". Accept: "All groups are built, the reviews of the `review` setting are done".
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read both against the small-product scenario.
- Relationship: none

### ANALYSIS-010: Fixed lists of three specialists remain

- Severity: suggestion
- Related task / requirement: 1.1, 1.2, 1.5
- Locations: `roles/workflow.md:3` (the specialists that do not read the workflow, and the list of what the file owns, which does not name review settings and add-ons), `roles/workflow.md:21` ("Developer, QA, or code-analyzer"), `docs/how-to.md:19` ("QA + code analyzer review"), `roles/pm-output-style.md:3` and `:6` ("leading three specialist agents")
- Observation: Each names only the three base specialists. Registered roles and add-on roles are left out. `roles/pm-output-style.md` is in no group's permitted paths, and group 2 adds a fourth Crew role.
- Proposed improvement and benefit: Line 3: add "review settings and add-ons" to the owned list. Line 21: "A Crew role, an add-on's role or a registered role". How-to line 19: "reviewers review". Add `roles/pm-output-style.md` to group 2's paths, or accept that it names only the roles that every project has.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read the four locations.
- Relationship: none

### ANALYSIS-011: Crew's add-on names and the `review` rules are copied into the user documents

- Severity: suggestion
- Related task / requirement: 1.4, 1.5; design decision 5 (kit add-on names come from the folder, not from a table)
- Locations: `README.md:19`, `docs/how-to.md:49`, `templates/profile.md:125` (the list `bug-hunter` and `azure`); `templates/profile.md:126` (`final` never empty, `fixRounds` 1 to 5, the allowed roles, and "Add it to override them. It overrides the review defaults of the workflow.")
- Observation: Each new Crew add-on needs three text edits, and group 2 adds a fourth list in `docs/how-to.md`. The profile template copies three rules of the workflow, and says "override" twice in one line. The defaults themselves are not copied.
- Proposed improvement and benefit: Keep the list of Crew's add-ons in `docs/how-to.md` only; README and the profile template point there. In the profile template, keep the meaning of the three entries and the small-product example, and point to the workflow for the limits.
- Behavior-preservation risks: None. `crew check` (group 3) still reports the limits.
- Evidence type: source observation
- Verification / measurement plan: `grep -rn "bug-hunter" README.md templates docs/how-to.md` after group 2.
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| none | | | |

## Assessment and limitations

Group 1 meets the main goals. Each review default is written once, in `roles/workflow.md:52-54`. `reviewTier` and `optionalRoles` are gone from the role text, the templates and the docs; they remain only in `scripts/crew.ps1` and `tests/`, which group 3 changes. The `review-settings` and `addons` scenarios can be checked against the text. The build's verify mode passes.

Four warnings: ANALYSIS-001 (a `final` without `qa` blocks the commit gate) needs a decision, because it changes design decision 2. ANALYSIS-002 and ANALYSIS-004 are contradictions with design decision 1. ANALYSIS-003 is a tier leftover in `roles/qa.md`, which is outside every group's permitted paths. The seven suggestions remove copies and fixed lists; each is a few words.

Not performed: Pester (QA runs it), a product-name search (QA's acceptance check). No measurements; no performance claims.

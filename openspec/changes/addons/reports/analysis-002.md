# Analysis report: addons / 002

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-20 10:01 UTC
- Change root / assignment: `openspec/changes/addons` / fix-tier recheck of ANALYSIS-001 to ANALYSIS-011
- Task and requirement references: tasks 1.1-1.5 ([tasks.md](../tasks.md)); design decisions 1, 2 and 6 ([design.md](../design.md)); spec deltas `review-settings`, `crew-check` ([specs/](../specs/))
- Scope and relevant neighboring paths: the diff from `f3af746` in `roles/`, `templates/`, `docs/how-to.md`, `docs/profile-example.md`, `README.md`. Generated copies in `plugin/` and `codex/` checked through the build's verify mode.
- Baseline commit: `f3af746`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline f3af746 -Paths roles templates scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md README.md plugin codex` -> `head=f3af746 baseline=f3af746 files=34 diff=7a13386a1619 untracked=0/e3b0c44298fc`
- Before/after identity: the same command before and after the analysis gave the same summary line. No unexpected change.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md); ANALYSIS-001 to ANALYSIS-011

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Diff of the fix round | `git diff f3af746 -- roles templates docs/how-to.md docs/profile-example.md README.md` | Changes in `roles/workflow.md`, `roles/pm.md`, `roles/qa.md`, `roles/pm-output-style.md`, `roles/contract.md`, the templates, the how-to, the example and README | Read in full against each finding |
| Tier leftovers | `grep -rn -i "tier" roles templates docs/how-to.md docs/profile-example.md README.md` | No hit | ANALYSIS-003 holds |
| Stop rule | `grep -n -i "cycle" roles/workflow.md` | No hit | ANALYSIS-005 holds |
| Conflict rule | `grep -n "contradicts" roles/workflow.md roles/pm.md roles/contract.md` | `roles/pm.md:14` (PM) and `roles/contract.md:12` (specialist) only | ANALYSIS-008 holds |
| Crew add-on list | `grep -rn "bug-hunter\|azure" README.md templates docs/how-to.md roles` | `docs/how-to.md:49` only | ANALYSIS-011 holds |
| Light review | `grep -rn -i "light review" roles templates docs/how-to.md` | `roles/workflow.md:21` and `:52` both tell the PM to name the light review in the assignment | ANALYSIS-021 |
| `final` names `qa` | `grep` of `final` in `roles/`, `templates/`, the design and the spec deltas | `roles/workflow.md:53` matches design decision 2, `review-settings` "A profile with no final QA review" and the `crew-check` delta. `templates/profile.md:126` repeats the limit | ANALYSIS-001 holds; ANALYSIS-022 |
| Profile rule wording | Read `templates/profile.md:5`, `docs/profile-example.md:5`, `roles/pm.md:14` | The exception sentence now stands before "This covers the sections ..." | ANALYSIS-002 holds in `roles/pm.md`; ANALYSIS-023 |
| Generated files | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 34 generated files.` | Passed |
| Pester | `Invoke-Pester -Path tests` | 73 passed, 1 failed: `crew check.passes the headings and keys of the profile template and the example` | The failure is the known one, expected until group 3 |
| Performance | Not applicable | Role text only | Not applicable |

## Findings

### ANALYSIS-021: The rule "name the light review in the assignment" is written twice

- Severity: suggestion
- Related task / requirement: 1.1; the change's acceptance "each rule in one place"; regression of the fix of ANALYSIS-003
- Locations: `roles/workflow.md:21` ("Name a light review here"), `roles/workflow.md:52` ("Name the light review in the assignment.")
- Observation: The fix of ANALYSIS-003 added the rule in both places of the same file. The assignment table is the place for the fields of an assignment; the `groups` bullet defines the light review.
- Proposed improvement and benefit: Keep "Name a light review here" in the assignment table, and remove "Name the light review in the assignment." from line 52. Or the reverse.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: `grep -n -i "name.*light review" roles/workflow.md` finds one hit.
- Relationship: ANALYSIS-003

### ANALYSIS-022: The profile template repeats the limit that `final` names `qa`

- Severity: suggestion
- Related task / requirement: 1.4; the change's acceptance "each rule in one place"; regression of the fix of ANALYSIS-001 against the fix of ANALYSIS-011
- Locations: `templates/profile.md:126` ("`final` lists the roles that review the finished change, and it must name `qa`."), `roles/workflow.md:53`
- Observation: The fix of ANALYSIS-011 moved the limits of `review` to the workflow, and the template says "The workflow gives the limits". The same bullet still gives one limit, the one that ANALYSIS-001 added. `fixRounds` 1 to 5 and the allowed roles are not copied, so this one stands alone. `crew check` reports it in group 3.
- Proposed improvement and benefit: Remove ", and it must name `qa`" from the template. If the PM wants the user to see it when filling the profile, keep it and accept the copy; then also say "The workflow gives the other limits".
- Behavior-preservation risks: None. The small-product example still names `qa`.
- Evidence type: source observation
- Verification / measurement plan: `grep -rn "must name" templates` finds no hit, or the PM records the copy as accepted.
- Relationship: ANALYSIS-001, ANALYSIS-011

### ANALYSIS-023: In the profile template, "This covers the sections ..." now follows the settings exception

- Severity: suggestion
- Related task / requirement: 1.4; design decision 1; regression of the fix of ANALYSIS-002
- Locations: `templates/profile.md:5`; `docs/profile-example.md:5` ("Where it contradicts Crew" follows the same sentence)
- Observation: The template now reads: "It never removes or relaxes a rule of Crew. Settings such as `review` are the exception: they override a default of the workflow. This covers the sections "Product rules", "Scope of robustness", "Tests" and "Safety"." "This" can be read as the exception, so that these four sections may override Crew. That contradicts design decision 1. In the example, "it" in the next sentence reads less clearly for the same reason.
- Proposed improvement and benefit: Put the exception sentence after the sentence "This covers the sections ...", in the template and in the example (after "tells the user").
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read `templates/profile.md:5` and `docs/profile-example.md:5`: "This" and "it" follow a sentence about the profile.
- Relationship: ANALYSIS-002

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `roles/workflow.md:53` | The `final` bullet says the list always names `qa` and gives the conflict action ("add `qa` and tell the user"). Read with the Commits section (`:120`, current QA report with a passing hygiene check) and the verify rule (`:11`): no setting can leave them without a QA report. The text matches design decision 2 and the `review-settings` scenario "A profile with no final QA review". The `crew check` rule and its test come in group 3, as the PM decided. | Holds |
| ANALYSIS-002 | `roles/pm.md:14`, `templates/profile.md:5`, `docs/profile-example.md:5` | `roles/pm.md:14` names the exception once and points to the workflow; the old line 15 is part of line 14. The template and the example name the exception. With the small-product setting, the PM reads it as a setting, not as a relaxation. | Holds. The place of the sentence in the template gives ANALYSIS-023 |
| ANALYSIS-003 | `roles/qa.md:27`, `templates/qa-report.md:28`, `roles/workflow.md:21` and `:52` | No "tier" in `roles/`, `templates/`, the docs or README. QA's text points to the assignment and the workflow. The PM is told to name the light review. | Holds. The rule is written twice: ANALYSIS-021 |
| ANALYSIS-004 | `roles/workflow.md:63` | "or the add-on's rules say" is gone. An add-on role starts only where the `review` setting names it. | Holds |
| ANALYSIS-005 | `roles/workflow.md:54`, `:99` | Line 54 holds only the limits and the default and points to the triage section. Line 99 uses "fix rounds". No "cycle". `roles/pm.md:26` and the stop list use "rounds" and `fixRounds`. | Holds |
| ANALYSIS-006 | `roles/workflow.md:98` | "The rechecker reads the finding, the diff and the evidence" is in the triage section. The review setting section has no recheck rule. | Holds |
| ANALYSIS-007 | `roles/pm.md:22`, `roles/workflow.md:58-63` | The read rule is only in the loop table of `roles/pm.md`. The start rule is only at `roles/workflow.md:63`; line 60 no longer says it. | Holds |
| ANALYSIS-008 | `roles/pm.md:14` | One PM conflict rule covers a profile, an add-on and a project's role. The workflow has no conflict rule. `roles/contract.md:12` is the specialist's form. | Holds |
| ANALYSIS-009 | `roles/workflow.md:124`, `roles/pm.md:27` | Completion names the reports of `final` once, and the group reports that the setting requires. Accept says "the reviews of the `review` setting are done". With `groups: []` no group review is required. | Holds |
| ANALYSIS-010 | `roles/workflow.md:3`, `:21`; `docs/how-to.md:19`; `roles/pm-output-style.md:3`, `:6` | Workflow line 3 names review settings and add-ons in the owned list. Line 21 names a Crew role, an add-on's role or a registered role. The how-to says "reviewers review". `roles/pm-output-style.md:6` is changed. `roles/pm-output-style.md:3`, the front-matter `description`, still says "delegates to the developer, QA and code-analyzer agents", and so do its generated copy and the client's style picker. Line 6 names Crew's roles and add-on roles, but not the roles that the profile registers. | Partly holds: line 3 is not changed. Fix: "delegates to the specialist agents" in the description |
| ANALYSIS-011 | `README.md:19`, `docs/how-to.md:49`, `templates/profile.md:125-126` | The list of Crew's add-ons is only in `docs/how-to.md:49`. README and the template point there. The template gives the meaning of the three entries and the small-product example, and points to the workflow for the limits. "override" is no longer twice in one sentence. | Holds. One limit is still copied: ANALYSIS-022 |

## Assessment and limitations

Ten of the eleven fixes hold. ANALYSIS-001 is consistent across the workflow, design decision 2 and the `review-settings` and `crew-check` deltas. ANALYSIS-010 partly holds: the front-matter description of `roles/pm-output-style.md` still names the three base specialists.

The fixes caused three small regressions, each a suggestion: a rule written twice in the workflow (ANALYSIS-021), a limit copied into the profile template (ANALYSIS-022), and a sentence order in the profile template and the example that can read as a wider exception (ANALYSIS-023). None blocks the change's behavior. Each breaks the change's acceptance "each rule in one place" or design decision 1 only by its text.

The build's verify mode passes. Pester gives 73 passed and 1 failed; the failure is the known profile template test, expected until group 3.

Not performed: the hygiene search (QA's check). No measurements; no performance claims.

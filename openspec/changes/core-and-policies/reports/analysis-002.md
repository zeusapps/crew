# Analysis report: core-and-policies / Analysis 2

Recheck of fix round 1. All eleven findings pass. Two new suggestions, both on text that the fix wrote.

## Review target

- Reviewer / role: code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / subagent run in auto mode / `claude-opus-5-6`
- Date: 2026-12-30 (UTC), after the hand-back of Fix 1 at 18:02
- Change root / assignment: `openspec/changes/core-and-policies` / Analysis 2
- Task and requirement references: the findings below; [ledger.md](ledger.md), entries "QA 1 and Analysis 1, triage, Fix 1 started" and "Fix 1 hand-back, rechecks started"
- Scope and relevant neighboring paths: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `roles/workflow.md`, `roles/pm.md`, `roles/pm-output-style.md`, `policies/`, `skills/pm.*.md`, `docs/how-to.md`. Neighbors: `roles/contract.md`, `roles/qa.md`, `templates/brief.md`, `templates/profile.md`, and the two files at the baseline
- Baseline commit: `50ad97c`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 50ad97c -Paths scripts tests roles skills templates addons policies docs/how-to.md docs/ledger.md README.md plugin codex` gives `Summary: head=fbde39e baseline=50ad97c files=56 diff=01111674025c untracked=18/a7f3c4f93409`
- Before/after identity: the same summary line before and after. No unexpected difference
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md): ANALYSIS-001 to 009, 011, 012. ANALYSIS-010, 013, 014 and 015 are deferred and were not rechecked

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| `crew check` | Fourteen trials in scratch repositories outside the repository, with a temporary home folder | Results in the table below | Measured results |
| The new function | Read `scripts/crew.ps1:450-566,660-689` and searched for each use of it, of the settings and of the allowed values | `Test-DefaultInForce` at line 534 is the one mechanism | ANALYSIS-002 |
| Tests | Read the new tests. Ran only the "policies" tests of `tests/Check.Tests.ps1` | 17 passed, 0 failed, 108 not run | The full suite is QA's |
| Generated files | `pwsh -File scripts/build.ps1 -Verify` | "Up to date: 66 generated files" | Passed |
| The policies | Read the eight files in full. For each pair of the findings, read the default of one with the other replaced. Compared the stops with the text at `50ad97c` | Tables below | ANALYSIS-003 to 007 |
| One owner for each rule | One pass over the eight files | See "The pass over the eight files" | No rule with two owners left by Fix 1 |

### Trials of `crew check`

| Trial | Result |
| --- | --- |
| Unchanged copies of the six defaults, every setting set | No problems |
| The same with the six files of `codex/crew/policies/` | No problems |
| The same with the short names of before the fix put back | The three false warnings of ANALYSIS-001 come back |
| Own `delivery` that names no setting, `pull-request` flow and standing approval | One warning: `commits.flow` has no effect |
| The same after the entry is removed, as the warning says | No problems. The second message, which contradicted the first, is gone |
| Own `triage` that names `review.fixRounds`, value 0 | No problems |
| Own `delivery` that names `commits.flow`, value `trunk` | No problems |
| No replaced policy, a wrong value in each setting | Nine errors, one for each value check and each check that joins two settings |
| No replaced policy, the two pull request entries and no flow | Both errors that ask for the `pull-request` flow |
| Own `approvals` only, `pullRequestSkill` with no flow | The error for the skill stays. No line about the approval |
| Own `feedback` only, wrong values for other policies | The errors stay |
| Own files for all six, a wrong JSON type in each setting | Errors for `review.groups` and `review.final` only. See ANALYSIS-016 |
| Own files for all six, unknown keys in `review` and `commits` | Both errors stay |
| `delivery` listed with no file | One error for the missing file |

### The defaults with one policy replaced

| Replaced | What the other defaults say now | Contradiction with no notice |
| --- | --- | --- |
| `triage` (003) | `approvals:51` stops only when a policy in force says to ask | None |
| `approvals` (003) | `triage:19` still stops after the failed rounds. It is the owner of that rule, and `approvals` no longer states it | None |
| `approvals` (004, 007) | `feedback:23`, `delivery:15,22` and `close:10` act "when the `approvals` policy allows it" | None |
| `approvals` (005) | `workflow:9` leaves the question to the `approvals` policy | None. `roles/contract.md:13` and `roles/qa.md:24` ask that the assignment says that the user allowed the check. By core limit 5, a rule of the policy in force is that approval |
| `delivery` (004, 007) | `approvals:11` names the delivery that the `delivery` policy describes, and no setting. `close:10` starts when the change is in the base branch | None |
| `feedback` (004) | `approvals:29` holds the stop before the push of a fix | None |
| `team` (006) | `workflow:12,181` and `pm:33` name the review that the `team` policy gives for the finished change | None |

### The stops of the defaults

| Stop at `50ad97c` | Now | Outcome |
| --- | --- | --- |
| After the last failed fix round | `triage:19`, and `approvals:51` for the list that unattended work uses | Same |
| Before each push of a fix, with `ask` | `approvals:29`, with `feedback:23` as the pointer. A push in the `merge` flow needs the user's word by `approvals:19`, as before | Same |
| Before the archive, in both flows | `approvals:22,23`, with `close:10` for the time | Same |
| Before a visible check | `approvals:44`, with `workflow:9` as the pointer | Same |

## Findings

Two new findings, both suggestions, both made by Fix 1.

### ANALYSIS-016: The help text says that the JSON shape is always checked, and five of the seven checked settings are not

- Severity: suggestion
- Related task / requirement: 1.3; the fix of ANALYSIS-002
- Locations: `scripts/crew.ps1:33-34`; `scripts/crew.ps1:545-547,682,688`
- Observation: The help says "The checks of the JSON shape always apply". That holds for the list checks of `review.groups` and `review.final`, and for unknown keys. For `review.fixRounds`, `review.suggestions`, `commits.flow`, `commits.pullRequestApproval` and `commits.pullRequestSkill`, the check of the type is part of the check of the value, so it is off with it. Trial: with own files for all six policies, an object as `commits.flow`, `true` as `commits.pullRequestApproval` and a text as `review.fixRounds` gave no line. The ledger's entry of the hand-back has the same sentence.
- Proposed improvement and benefit: Correct the sentence: "The checks that `review.groups` and `review.final` are lists, and the check for unknown keys, always apply". The behavior follows the PM's rule and can stay.
- Behavior-preservation risks: None. It is a comment, and the build copies it to the two kits.
- Evidence type: measured result
- Verification / measurement plan: Read the sentence.
- Relationship: ANALYSIS-002

### ANALYSIS-017: The how-to gives the core's rule for the base branch in a narrower form

- Severity: suggestion
- Related task / requirement: 4.2; the fix of ANALYSIS-009
- Locations: `docs/how-to.md:136`; `roles/workflow.md:181`
- Observation: The workflow says "Never commit an implementation file or an open change on the base branch". The how-to says that the PM commits "no implementation file of an open change on the base branch". The second half is lost: the planning files of an open change may not go there either. An author whose `delivery` policy puts plans on the base branch reads the how-to and sees no conflict. The PM then follows the core and reports one.
- Proposed improvement and benefit: "the PM commits no implementation file and no open change on the base branch".
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Compare the two sentences.
- Relationship: ANALYSIS-009

## Re-verification

Corrected target of each row: `diff=01111674025c untracked=18/a7f3c4f93409`.

| Finding ID | Independent evidence | Outcome |
| --- | --- | --- |
| ANALYSIS-001 | `policies/team.md:12-13` and `policies/triage.md:12-13` have the full names. The trial with unchanged copies gives no problem, and the short names bring the warnings back. The new test copies the real six files, writes the six names out, sets all eight settings and expects "no problems" | passed |
| ANALYSIS-002 | One function, `Test-DefaultInForce`, guards each value check and both joined checks. The older exception for QA in `review.final` uses it too, so no special case is left. The four trials pass. See "The checks that the rule turns off" | passed |
| ANALYSIS-003 | `triage:19` is the only place with the number of rounds and the stop. `approvals:51` is the pointer that I asked for. The sentence on silence is in `approvals:55` only | passed |
| ANALYSIS-004 | `feedback:23`, `delivery:22`, `approvals:11` and the example at `docs/how-to.md:186` have the new wording. The stop before the push of a fix arrived at `approvals:29` | passed |
| ANALYSIS-005 | `workflow:9` says that the `approvals` policy says whether to ask first. The pointer to the section with no such rule is gone | passed |
| ANALYSIS-006 | The three places name the review by its purpose. Each "QA" that is left in the core is a default for the test run, a model default, or the one runner of visible checks | passed |
| ANALYSIS-007 | `close:10` starts the archive after the change is in the base branch, for both flows. `approvals:23` asks first | passed |
| ANALYSIS-008 | `pm:18` says to read the workflow and the policies again after a summary. Limit 6 at `workflow:92` holds again until then. No client was tested | passed |
| ANALYSIS-009 | `docs/how-to.md:136` says that the other rules of the workflow and the PM role bind a policy too, and names the three. One of the three is too narrow: ANALYSIS-017 | passed |
| ANALYSIS-011 | A search of `policies/`, `plugin/policies/` and `codex/crew/policies/` for `{{`, `.crew`, the plugin variable, `/docs/`, `/roles/` and `.ps1` gives no hit. `delivery:41` names the ledger format | passed |
| ANALYSIS-012 | The four places are correct. A search of the sources for "gates" finds no sentence that gives the user's gates to the PM role | passed |

### The checks that the rule turns off

- No check in the developer's list had to stay. The nearest one is the check that a name in `review.groups` or `review.final` is a reviewer that is on. Under an own `team` policy, the core still forbids an unregistered role (`workflow:32`) and a review of one's own change (limit 2). The PM holds both when it assigns the work, so only the early report of a typing error is lost. That is the cost that ANALYSIS-002 named.
- No check still applies that the rule should turn off. What stays is the two list checks, unknown keys, and the settings that the core reads.
- A policy that is listed with no file counts as replaced. The error for the missing file is then the only line, which is right.

### The pass over the eight files

- Fix 1 left no rule with two owners.
- The reading after a summary is in the PM role and in limit 6. I proposed both places and the PM chose them: the PM role stays in the session, and the limit is the rule.
- `approvals:20,22,23` now say three times, in one section, that an archive waits for the user. They have one owner and agree. This belongs to the repeats of ANALYSIS-013, which is deferred.

## Assessment and limitations

- Recommended: accept the eleven fixes. ANALYSIS-016 and 017 are one sentence each and block nothing.
- `design.md` and the deltas still have their text of gate A. As assigned, this is not a finding.
- Not performed: the full Pester suite, a trial in a live client session, a session that a client summarized, and macOS.
- Writes: this report only. The scratch folders were outside the repository. The real settings of the clients were not read.
- Decision needed from the PM: whether to correct the two sentences in this change.

Ledger format: 1

# Ledger: templates-without-mark

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-19 20:40
- Stage: 6. Close. Gate B passed
- Target: the closing commit on branch `change/templates-without-mark`, then `main`
- Waiting for the user: nothing
- Next: none

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `3244445a-e976-4197-9da4-05efb2a840c3`
- Since (UTC): 2026-12-19 20:05
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-19 19:55 | Copy the templates with no "Do not edit" comment, as its own small change (ANALYSIS-004 of step 2, at step 2's gate B) | This change |
| 2026-12-19 20:05 | "do the templates change first", before step 3 | Planning starts |
| 2026-12-19 20:13 | Gate A: "yes" to the plan | Build 1 may start |
| 2026-12-19 20:39 | Gate B: "yes, push and merge" | Push, merge and close |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.353 / sonnet | none | Tasks 1.1-1.4 | `2ab5ea3`, `files=0` | 2026-12-19 20:14 | 2026-12-19 20:17 | handed off | `scripts/build.ps1`, `scripts/crew.ps1`, `tests/Build.Tests.ps1`, `docs/ledger.md`, generated files; handoff in History | none |
| QA 1 | qa | Claude Code 2.1.353 / sonnet | none | Milestone: tasks 1.1-1.4 | `2ab5ea3` + `files=16 diff=8a6a92985206 untracked=0/e3b0c44298fc` | 2026-12-19 20:18 | 2026-12-19 20:21 | handed off | [`qa-001.md`](qa-001.md) | QA-001-020 (none used) |
| Analysis 1 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Milestone: tasks 1.1-1.4 | same as QA 1 | 2026-12-19 20:18 | 2026-12-19 20:24 | handed off | [`analysis-001.md`](analysis-001.md) | ANALYSIS-001-020 (used 001-003) |
| Build 2 | developer | Claude Code 2.1.353 / sonnet | none | Fix round 1: ANALYSIS-001, ANALYSIS-002 | `2ab5ea3` + `files=16 diff=8a6a92985206 untracked=0/e3b0c44298fc` | 2026-12-19 20:25 | 2026-12-19 20:27 | handed off | `tests/Build.Tests.ps1`, `tests/Migrate.Tests.ps1`; handoff in History | none |
| Analysis 2 | code-analyzer | Claude Code 2.1.353 / opus, effort high | none | Fix tier: recheck of ANALYSIS-001, ANALYSIS-002 | `2ab5ea3` + `files=17 diff=130c71c42f08 untracked=0/e3b0c44298fc` | 2026-12-19 20:28 | 2026-12-19 20:32 | handed off | [`analysis-002.md`](analysis-002.md) | ANALYSIS-021-030 (none used) |

## Findings

Open 0 · deferred 0 · verified 2 · dismissed 1 · duplicate 0

QA 1 found nothing.

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | `distribution` "One source for both clients"; 1.2 | suggestion | Yes: the modified requirement names the version pin, and no test checks that its copies carry no comment | verified | none | [Analysis 2](analysis-002.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | 1.3 | suggestion | Yes: the test belongs to the filter this change removes, and it can no longer fail. Task 1.3 is reworded to allow its removal | verified | none | [Analysis 2](analysis-002.md) |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | 1.2; design decision 2 | suggestion | No | dismissed | none | not needed |

## History

### 2026-12-19 20:10 · Plan

- The `distribution` spec requires every generated file to say that it is generated. The change modifies that requirement to exempt the templates and the OpenSpec version pin. The pin already had no comment, so the spec and the build disagreed before this change, and the modified requirement covers it too.
- One task group, reviewed as one milestone by QA and the code analyzer: the build is Crew's product code.

### 2026-12-19 20:17 · Build 1 hand-back

- Tasks 1.1 to 1.4 are written. The copy table marks the templates and the version pin with `Mark = $false`; the `.txt` form and the ledger form are gone. `crew migrate` no longer filters the comment. `docs/ledger.md` lost the two sentences about it.
- Tests: the mark test skips `templates/`, a new test checks each generated template against its source byte for byte, a new verify test edits a generated template, and the line-order test is removed. The developer ran the old build in a scratch copy, and the new equality test failed there as it should.
- Checks: build `-Verify` up to date with 32 files; Pester 73 passed, 0 failed. macOS not run.
- PM check: the identity matches the hand-back, `-Verify` passes, the generated ledger template starts with the version line, and the source diff is what design decisions 1 and 3 describe.

### 2026-12-19 20:25 · Review and triage

- QA 1: no findings. Pester 73 passed, `-Verify` passed, the 8 templates equal their sources, `-Verify` fails after a hand edit of a template and after a stale source, `migrate` works with the unmarked template, and a ledger with the old comment on line 2 stays current for `migrate` and `check`. macOS not run. QA did not run the regression trial with the old build, because it may not edit the repository; Build 1 and Analysis 1 each ran it in a temporary copy.
- ANALYSIS-001: fix. The pin's row could lose `Mark = $false` and every test would still pass.
- ANALYSIS-002: fix. The Migrate test "does not copy the generated mark of the template" runs against the source template, which never had the comment, so it never tested the filter. Task 1.3 said the Migrate tests pass unchanged; the PM rewords it to allow removing this test.
- ANALYSIS-003: dismissed. The test for a hand-edited template is the named check of the spec scenario, and it guards the new no-comment branch of the build: if a later edit made that branch skip the comparison, only this test would catch it. Task 1.2's check is read as "the equality test fails", which Build 1 and Analysis 1 showed.
- The analyzer also noted that the roadmap's line on this change says it "rewords design decision 1 of step 2". The archived design stays as it is. Task 2.1 corrects that line.

### 2026-12-19 20:27 · Build 2 hand-back

- ANALYSIS-001: a new Build test compares both kit copies of the version pin with `openspec-version.txt` byte for byte. In a temporary copy, with `Mark = $false` removed from the pin's row, it failed and the other Build tests passed.
- ANALYSIS-002: the Migrate test of the removed filter is gone.
- Checks: Pester 73 passed, 0 failed (Build 15, Check 30, Install 7, Migrate 21); `-Verify` passed. The PM checked the identity and the two test diffs.
- Task 1.2's check now says that the equality test fails when the templates are marked again, after the triage of ANALYSIS-003.

### 2026-12-19 20:34 · Analysis 2 recheck, and acceptance

- ANALYSIS-001 verified: the analyzer repeated the trial in a temporary copy; with `Mark = $false` removed from the pin's row only the new pin test failed, and with it restored all 15 Build tests passed. ANALYSIS-002 verified: the test is gone and nothing refers to it. No regression, no new findings.
- PM acceptance checks on the final tree: Pester 73 passed, 0 failed; `build.ps1 -Verify` up to date with 32 files; `openspec validate --all --strict` passed; the hygiene search over the diff from `2ab5ea3` and the change's reports found nothing.
- Every scenario of the modified requirement has evidence: "Templates copied unchanged" and the pin by the two equality tests and QA 1; "Hand edit of a generated template" by its test and QA 1; the three older scenarios by the existing tests.
- Tasks 1.1 to 1.4 are ticked. Task 2.1 is done at closing, after the merge.

### 2026-12-19 20:40 · Closing

- Task 2.1 is done: the roadmap shows this change done and ANALYSIS-005 moot, and the cleanup before format 2 keeps ANALYSIS-023, 024 and 025. Its line no longer says that this change rewords the archived design of step 2.
- No finding was deferred, so Follow-ups is empty.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: [QA 1](qa-001.md) and [Analysis 1](analysis-001.md) for tasks 1.1 to 1.4, with the fix recheck [Analysis 2](analysis-002.md)
- Acceptance: every scenario of the modified `distribution` requirement has a test, and QA 1 checked each by hand in temporary folders
- Findings: 3 in all. 2 verified, 1 dismissed, none open
- Gaps not verified: macOS (no system available). Codex reads the same generated files as Claude Code; no Codex session ran in this change
- Commit: acceptance `03d04a8` and the closing commit on branch `change/templates-without-mark`, merged into `main` by fast-forward on 2026-12-19, and its CI run: not run (this repository has no CI workflow)
- OpenSpec tasks: 1.1 to 2.1 done

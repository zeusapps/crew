# Analysis report: adopt-ledger-format / recheck 1 (analysis-003)

## Review target

- Reviewer / role: Crew code-analyzer specialist / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / claude-opus-5-5
- Date: 2026-12-19 (UTC)
- Change root / assignment: `openspec/changes/adopt-ledger-format` / fix-tier recheck of ANALYSIS-021, ANALYSIS-022, ANALYSIS-026
- Task and requirement references: tasks 2.1, 2.2, 3.1, 3.4; design decision 3; `ledger` spec "Resume from the ledger", "An interrupted run"
- Scope and relevant neighboring paths: `scripts/crew.ps1`, `tests/Migrate.Tests.ps1`, `roles/pm.md`, `roles/workflow.md`, `docs/ledger.md`, `templates/ledger.md`, generated copies in `plugin/` and `codex/`, `design.md`
- Baseline commit: `751716a`
- Implementation identity: `pwsh -NoProfile -File plugin/bin/review-identity.ps1 -Baseline 751716a -Paths templates scripts tests docs roles skills README.md plugin codex` -> `Summary: head=751716a baseline=751716a files=32 diff=34334ce9dd02 untracked=6/fff6505b632a` (matches the assigned target)
- Before/after identity: the same summary line after the recheck. No unexpected mutation.
- Prior reports / rechecked findings: [analysis-002.md](analysis-002.md): ANALYSIS-021, ANALYSIS-022, ANALYSIS-026

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Run state mapping | Read `scripts/crew.ps1:60`, `:448` | `$Format0States` has `assigned = 'running'`; the first word decides | Code fixed |
| Test for the mapping | Read `tests/Migrate.Tests.ps1:43`, `:138-145`; `Invoke-Pester -Path tests/Migrate.Tests.ps1` | Fixture row `Build 2 ... assigned`; `$rows[3]` asserts `running`. 22 passed, 0 failed | Passes |
| Design table | Read `design.md:41-53` | Row "Assignments and reservations" still says "State `reserved` or `running` becomes `running`" | `assigned` is missing; see ANALYSIS-021 below |
| Decision 3 model | Read `design.md:53` against `scripts/crew.ps1` `Invoke-Migrate` | Text: each older format is converted straight to the current one; the choice of a chain is left for format 2. Code: one format 0 converter that writes the current template's headings and columns | Agrees |
| One home for the resume order | Grep `resum`, `may still be active`, `in this order` over `roles/`, `docs/`, `templates/`, `skills/`, `README.md`, `plugin/`, `codex/` | `roles/pm.md:18` holds the order and "check its outputs and the target identity". `docs/ledger.md:30` and `roles/workflow.md:45`, `:90` point to "The loop". `templates/ledger.md` has no order. Generated copies match | One copy. `docs/how-to.md:61-64` is user help, as ANALYSIS-026 allowed |

## Findings

**No findings.** (Recheck only; no new IDs used.)

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-021 | `files=32 diff=34334ce9dd02 untracked=6/fff6505b632a` | Code and test: `scripts/crew.ps1:60` maps `assigned` to `running`; `tests/Migrate.Tests.ps1:43`, `:144` cover it; Pester 22/22 passed. Design: `design.md:45` still names only `reserved` or `running`, so decision 3's table disagrees with the code. The proposed fix in analysis-002 included "the word to the design 3 table" | Verified in code and test. Still failing in `design.md:45` (one word to add) |
| ANALYSIS-022 | same | `design.md:53` now describes direct conversion to the current format and defers the chain choice to format 2. That matches the single format 0 converter in `Invoke-Migrate` | Verified |
| ANALYSIS-026 | same | Grep above: the resume order and the outputs and identity check live only in `roles/pm.md:18` (generated: `plugin/output-styles/pm.md:28`, `codex/crew/roles/pm.md:20`); `docs/ledger.md` "Resuming" is one pointer; no second order in `templates/ledger.md`, `roles/workflow.md` or the copies | Verified |

## Assessment and limitations

ANALYSIS-022 and ANALYSIS-026 hold. ANALYSIS-021 holds in behavior. The design table at `design.md:45` still needs `assigned` beside `reserved` and `running`, so that decision 3 agrees with the code. That is a one-word plan edit for the PM. No regression found. I ran only `tests/Migrate.Tests.ps1`, not `Build.Tests.ps1` or `Check.Tests.ps1`. No unexpected writes: the identity before and after is the same. The orchestrator owns triage and ledger status.

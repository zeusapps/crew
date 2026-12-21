# Proposal

## Why

Step 5 of the [roadmap](../../../docs/roadmap.md), the Bell Tower pilot, is done (2026-12-21). It ran two changes in Bell Tower: `adopt-crew`, which moved Bell Tower to the kit, and `silence-alert-on-navigation`, the first change from plan to archive under Crew. Both left small gaps in Crew's rules, templates, script and setup documents. The roadmap lists them as "Small changes, from the Bell Tower pilot". The user asked to fix them as one change before the roll-out (step 7) and the overlay mode (step 6), so that the next adoptions start from a cleaner kit (2026-12-21).

On 2026-12-21 the user also said how their repositories differ: pet projects have only `main` and use few worktrees; at work, almost every change runs in a worktree, and changes start from `develop`. Crew must treat both as normal.

## What Changes

- **The PM and its next step.** A project can have no standing roadmap. A new idea starts with OpenSpec explore, and a roadmap is written only for an effort: a set of related changes, one change for each step. With no roadmap, the PM takes the next step from `openspec list` and the roadmap of the current effort, or asks the user (ANALYSIS-005 and CMP-005 of `adopt-crew` in Bell Tower).
- **The base of a change.** A change starts from the branch `commits.defaultBranch` of the profile, the branch that it merges into, in the same checkout or in a new worktree. A worktree for each change is normal. Before the PM starts a change, it checks that the base has the profile. If not, it stops and asks.
- **The PM uses the OpenSpec skills by name**, for example `openspec-propose` to make a change, and does not write the planning files by hand.
- **Reviewers that share a worktree run the full test suite one at a time.** In Bell Tower, QA and the code analyzer ran it at the same time in one worktree and got false failures.
- **The PM checks what a commit holds before it pushes it.** In Bell Tower, a commit with half of its ledger entry was pushed.
- **The agent limit names the client.** At most four agents run at the same time, and fewer when the client's limit is lower. In Codex, the user's configuration sets the limit.
- **The profile template** names the follow-up list in "Product rules", says what the PM does with no roadmap, and says that rules for specialists go in "Commands", "Layout", "Scope of robustness", "Tests" or "Safety", because specialists do not read "Product rules" (CMP-006).
- **The ledger.** `crew migrate` writes its own History entry and leaves no template placeholder. The Stage line starts with the number of its stage, or with the name of a gate. `crew check` warns about both a Stage line without a stage and a `commits.defaultBranch` that names no branch.
- **The setup documents** give the exact Codex line for `AGENTS.md`, and check the installation by asking a new session two questions, because Claude Code 2.1.353 removed `/agents`.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `roles`: how the PM finds its next step, the base of a change, the OpenSpec skills by name, the commit check, the agent limit, worktrees and the test suite of reviewers.
- `profile`: the template's guidance for product rules and for rules that specialists read; `commits.defaultBranch` as the base of every change.
- `ledger`: the migration's History entry; the Stage line.
- `crew-check`: warnings for the base branch and the Stage line.
- `distribution`: the Codex line and the installation check.

## Non-goals

- The overlay mode (step 6) and the roll-out to Switchyard and WorkLog (step 7). The roadmap gets a note for step 6: worktrees are the normal case on the work machine.
- A new branch setting. `commits.defaultBranch` already names the branch that changes merge into.
- A change to the user's Codex configuration. The PM only respects its limit.
- The older small changes: `testResults.xml`, and F-1 and F-2 of `openspec-2`.

## Impact

- `roles/pm.md`, `roles/workflow.md`, `templates/profile.md`, `templates/brief.md`, `templates/ledger.md`, `docs/profile-example.md`, `docs/ledger.md`, `docs/how-to.md`, `README.md`, `scripts/crew.ps1`, `tests/`, the generated copies, and `docs/roadmap.md`.

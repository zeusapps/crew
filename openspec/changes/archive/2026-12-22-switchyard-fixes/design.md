# Design

## Context

See [proposal.md](proposal.md) for the reasons. The evidence is in Switchyard (`ZeusApps.Git`): `reports/comparison.md` (CMP-007, CMP-008, CMP-017, "Unattended work") and `reports/analysis-001.md` (ANALYSIS-001) of the archived change `adopt-crew`, the ledger of `show-author-avatars`, and the "unattended work" sections of `docs/roadmaps/v1.md`.

- `roles/developer.md` tells the developer to run every test of the profile's "Interface tests" entry. `roles/workflow.md`, "Assignment and reservation", limits only full test runs at the same time.
- `roles/workflow.md`, "Planning and authorization", says that an apply request authorizes developer work. It does not name checks. Crew's example has the rule in "Product rules", which specialists do not read.
- `roles/pm.md`, "The loop", says that a request to continue does not approve a new plan. Nothing says what a user can hand over. Switchyard did it on at least three nights, with 5 to 18 choices for each step.
- `scripts/review-identity.ps1` prints `head=` in its summary, so a commit during a review changes the identity.

## Goals / Non-Goals

**Goals:** each rule is in one place, and a project that uses none of the new options sees no change.

**Non-Goals:** a setting for unattended work, and a schedule or timer that starts it. The user's words start it.

## Decisions

### 1. The slow suite is an entry in "Commands", not a setting

The template gets "Slow suite", after "Interface tests": the command, the role that runs it (QA by default), the reason, and how to run single tests of it. `roles/developer.md` and `roles/qa.md` each get one sentence, and `roles/workflow.md` says that the PM names the suite in the owner's assignment. A `slowSuite` settings key would need a schema and a check for a fact that only agents read. The other way, to let the developer choose by the time that a suite takes, gives a different result in each run.

The rule for one full test run at a time in one checkout stays. It covers the slow suite too.

### 2. The approval of checks is in the workflow, with a short form in the contract

The PM reads the workflow, and specialists read only the contract, so each needs its sentence. The contract's form: "The checks that the profile and your assignment require are authorized. Run them without asking. Report a blocked check, and never bypass a refusal." The rule leaves "Product rules" in the example profile.

It approves the act, not the means: the profile's "Safety" section and the client's own permission prompts still apply.

### 3. Unattended work is a section of the PM role

`roles/pm.md` gets the section "When the user is away", after "When else to stop". It owns who starts it, what the PM may decide, what still waits, and the list at gate B. "The loop" refers to it where it says that a request to continue does not approve a plan.

| The PM decides in the user's place | Waits for the user |
| --- | --- |
| Gate A of the named changes | Gate B: push, merge or pull request |
| A choice between reasonable options | Archive, release and any publication |
| | Required behavior that would be dropped, deferred or changed; a change of the product decisions |
| | A finding still open after `fixRounds` |
| | An account, money, a new public resource, or something only the user can do |
| | Any change that the user did not name |

A named change that must wait can leave uncommitted implementation files. The next change then gets its own worktree (QA-002).

The user's own words can allow less or more for one night, as for any explicit instruction. The PM records those words exactly.

### 4. A change can start from an earlier named one

Switchyard built steps 5a, 6 and 10 on the branch before them. Without this exception, the second change of a night would wait for a merge that only the user approves. A change that does not need the earlier one still starts from the base branch, so that the user can merge them in any order. When the user changes the first one at gate B, the PM brings the second one onto the result and has the affected checks run again.

### 5. Choices use the User decisions table

The choices are rows there with the prefix "In the user's place:". The next session and gate B need them in one list, and the table is read for that. A new section would need ledger format 2 and a migration. History is not read on resume. `docs/ledger.md` gets the rule and an example row.

### 6. Records are committed at each stop

The trigger is "the PM stops for the user": a gate, a question, or the end of the change. The PM cannot see when the user starts another session, so a rule about that moment would not work. The commit uses explicit paths, and its message says that it holds records, for example "Plan <change>". It is local. The push rules do not change.

The PM runs the hygiene search over the records itself, because no QA report exists before the first review. While a run is active the PM does not commit: it waits for the run, or it uses a worktree. The rule is in "Commits" of `roles/workflow.md`. Some records have no open change branch: a roadmap note between changes, a closing record, and the archive with its main specs. With `merge` they go on the base branch, as Crew's own history does. With `pull-request` the PM never commits on the base branch, so they go on a new branch from it, for a pull request that the user approves (QA-003, ANALYSIS-003). In overlay mode the records are in the store outside the repository, so it has no effect there.

### 7. The example profile comes from commit `1e48e47`

That is Switchyard's adoption commit. The example takes its facts from `.agents/profile.md` there, uses the new "Slow suite" and "Visible checks" entries (the smoke test and the checks in the real window), and names the commit. It keeps a `models` value, because Switchyard has none now and the example should show the key; the text says that this value is an example. No local path or personal detail goes into it.

### 8. Headless is a rule for every role

The rule is in `roles/contract.md`, because the developer, QA and the analyzer all run tests, and `roles/pm.md` or `roles/workflow.md` holds it for the PM's own trials. A rule only for the slow suite would miss the cause: Switchyard's browser suite is headless already (`headless: true` in `ui/playwright.config.ts`, backend with `--no-window`). Its windows most likely come from `scripts/smoke-test.ps1`, which opens the real window by design, and from QA's checks in the real window, which its profile allows. No run was watched to confirm this.

A visible check still has value, so it is not forbidden. `roles/workflow.md` owns when it runs: QA only, together, for the kinds of change that the entry names, after the PM asks. Unattended work allows it, because nobody is at the screen. A CI run of the same check does not open a window for the user and needs no question.

The user's own trial at gate B is not a check of an agent, and it stays as it is.

A check is visible because it opens a window, not because of its place in the profile. Without this, a profile from before the change could not run its window checks at all (ANALYSIS-002). At stage 5 the PM looks at the running app only where it runs with no window, and otherwise relies on QA's evidence (ANALYSIS-001).

### 9. Client parity

| Feature | Claude Code | Codex |
| --- | --- | --- |
| Slow suite, approval of checks (specialists) | The agent files, which carry the role and the contract | The role `.toml` files, which carry the same text |
| Headless tests (specialists) | The agent files, through the contract | The role `.toml` files, through the contract |
| Approval of checks (PM), visible checks, unattended work, records | The `crew:pm` skill and the PM output style | The `crew-pm` skill |
| Profile template, ledger rules | Same files | Same files |

Both clients can stop at a permission prompt when nobody is there to answer. The PM reports it, as decision 2 says.

## Risks / Trade-offs

- The PM reads a loose phrase as permission for unattended work → the user must name the changes, and the PM records the exact words. "Continue" is excluded.
- A stack of changes needs more work when the user changes the first one → only a change that needs the earlier one is stacked.
- More small commits on a change branch → they hold only records, and they also protect the plan when a session ends.
- A profile that lists a visible test under "Tests" → the role reports the window, and the PM proposes to move the entry.
- A visible check is refused or forgotten → it is shown at gate B as not verified, never as passed.
- A profile written before this change has no "Slow suite" entry → nothing changes for it. The entry is optional.

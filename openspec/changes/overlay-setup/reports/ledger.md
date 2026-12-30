Ledger format: 1

# Ledger: overlay-setup

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-30 16:02
- Stage: Gate A. The plan waits for the user's approval
- Target: baseline `236a524`; no implementation yet
- Waiting for the user: approval of the plan, and the order of this change and `core-and-policies`
- Next: After the approval: a worktree for the change, then Build 1 for group 1

## Current orchestrator

- Client / version: Claude Code 2.1.358
- Session identity: `70549fb8-09a7-423f-a75e-9312ec7f0ad8`
- Since (UTC): 2026-12-30 16:02
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-30 | The user passed on a follow-up of the session that read Crew against a team repository. Its items 2 and 3 ask for two additions to `crew overlay`. The user asked for a follow-up change for the split of Crew's rules, and gave no word on these two items | The PM planned them as this change, so that they are not lost, and presents the plan at gate A together with `core-and-policies`. Nothing is built before the user's approval |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

No review has run yet.

## History

### 2026-12-30 16:02 · Plan

- The plan was made with the OpenSpec propose skill, on the branch `change/overlay-setup` from `main` at `236a524`. `openspec validate overlay-setup --strict` passed.
- What the PM read first: the client file and profile steps of `crew overlay` and the `agent` and template checks of `crew check` in `scripts/crew.ps1`; the requirements of `overlay-mode` and `crew-check` on them; the how-to's text on the `agent` setting; the home folder handling of the two test files.
- Choices of the PM in the plan, for the user to check at gate A:
  - The command acts only when the user's own settings file is the one that decides. It keeps an `agent` of the checkout's local file, and it does not turn off an `agent` of the repository's own tracked settings: that is the team's choice, and `crew check` keeps its warning. The follow-up named only the user's own file.
  - The base branch comes from `origin/HEAD` of the local repository, with no call to the remote. With no `origin/HEAD`, the profile keeps `main`, and the command says so.
  - The how-to records the result on an empty `agent` over the user's own file as a report from another repository, with the client version and the date. Crew's own trial of 2026-12-30 covered only the repository's settings file.
- The order of the two plans: both change `scripts/crew.ps1`, the two test files and the how-to, so they are built one after the other. The PM's recommendation: this change first, because it is small, and `core-and-policies` then starts from its result.
- The PM read the planning files, the brief and this ledger for home paths, account and machine names, addresses, and names of a tool of one project: no hit. The user's words are paraphrased.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: none yet
- Acceptance: not started
- Findings: none yet
- Gaps not verified: nothing is built
- Commit: the plan is committed on `change/overlay-setup`; no implementation commit yet. CI run: none (Crew has no CI check)
- OpenSpec tasks: 0 of 7

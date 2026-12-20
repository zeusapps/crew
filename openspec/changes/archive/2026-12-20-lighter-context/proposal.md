# Proposal

## Why

This change delivers step 3 of the [roadmap](../../../docs/roadmap.md), "Lighter context". Today an assignment repeats the whole change in its prompt, and a hand-back can run to 40 lines. Both fill the PM's context, and a long session reaches a usage limit sooner. The user chose one change with three task groups, and left out the usage readings and the stop at a usage limit (2026-12-19).

## What Changes

**Group 1: role and workflow text**

- A hand-back is at most 15 lines and starts with its result. Hand-backs, reports, the ledger, OpenSpec artifacts and commit messages follow the core rules of ASD-STE100 Simplified Technical English. The role contract holds these rules once.
- A new template, `templates/brief.md`. At stage 1 the PM writes the change brief, `brief.md` in the change folder: the facts that every assignment of the change needs. An assignment names the brief and gives only what is new for the run: task IDs, target, reserved IDs and paths. The brief also names the skill that started the work.
- The PM splits a change into code areas. Each area is one developer assignment that ends well inside one usage window. Two developers run at the same time only with no shared files and no dependency, and the second one works in its own worktree. At most four agents run at the same time.
- The role contract forbids specialists to run `stash`, `reset`, `checkout -- <path>`, `restore`, `clean`, `switch`, `rebase`, `worktree add` and `worktree remove` in the shared checkout.
- Screenshots depend on the project. The profile's "Tests" section says whether QA takes them and of what. QA puts them in the change's `screenshots/` folder, as today, and the PM looks at them at acceptance.
- The report-write fallback covers every failed write, not only a refusal by the client. A reviewer sometimes cannot write its report for no clear reason; it then returns the report as text, and the PM saves it.

**Group 2: turn limits**

- Each Claude Code role gets a turn limit (`maxTurns`), so a run that does not end stops. Codex roles have no such setting; the how-to records this as a client restriction.

**Group 3: local extras**

- The PM reads `~/crew-extras/voice.md` when it exists and uses that voice in its chat with the user only. Gate questions stay in plain words.
- The PM reads role names from `~/crew-extras/names.md` when it exists. It uses them in the chat, and the ledger shows each name next to its role.

## Capabilities

### New Capabilities

- `local-extras`: the PM's voice and the role names, kept on one machine.

### Modified Capabilities

- `roles`: short plain-word hand-backs, the change brief in assignments, splitting by code area, git safety for specialists, screenshots as the profile says, the report-write fallback for every failed write, and turn limits.

## Non-goals

- Usage readings, the `usageStop` setting and the PM's stop at a usage limit. The user left them out on 2026-12-19: Claude Code gives the readings only to the status line, so they are not easy to get. The roadmap records this.
- Step 4 (bug hunter and cloud access), step 4a (OpenSpec 2) and every later step.
- A project's own roles as local extras, and an install step for `~/crew-extras/`. This change reads only the voice and the names.
- The fixed order of the "Not read" items of `crew migrate`. It is a separate small change in the roadmap.

## Impact

- Changed sources: `roles/contract.md`, `roles/workflow.md`, `roles/pm.md`, `roles/qa.md`, `roles/developer.md`, `roles/code-analyzer.md`, `templates/brief.md` (new), `templates/profile.md`, `templates/qa-report.md`, `docs/profile-example.md`, `docs/how-to.md`, `scripts/crew.ps1` (the template name `brief`), `scripts/build.ps1` (`maxTurns`), and the tests in `tests/`.
- The generated files in `plugin/` and `codex/`.
- No setting of the profile changes, so no profile breaks.
- Both clients get groups 1 and 3 through the same role files. Group 2 is for Claude Code only.

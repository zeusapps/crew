# Design

## Context

See `proposal.md` for why. Facts that shape the approach, observed on 2026-12-19:

- The role contract is in each Crew agent file, so a rule in the contract reaches every specialist in both clients. The PM reads `roles/pm.md` (in Claude Code through the output style) and `roles/workflow.md`.
- The ledger format already shows a role's name in the Role cell (`docs/ledger.md`). Group 3 needs no change of the ledger format, so the ledger stays at format 1.
- The contract's report-write fallback applies today only "if the client refuses" the write.
- QA saves screenshots in the change's `screenshots/` folder with reserved names, and the QA report template links them. Nothing says when a project wants them.
- Claude Code agent files accept `maxTurns`. The Codex configuration has no turn limit for a role: its only runtime limit, `job_max_runtime_seconds`, is now kept only so that old files still load, and does nothing (Codex source `config_toml.rs`, Codex 0.179.0).

## Goals / Non-Goals

**Goals:**

- An assignment and a hand-back each fit in a screen.
- A voice and names change only the chat.

**Non-Goals:**

- A limit for a run that has started, other than the turn limit. Neither client lets the PM set one when it starts a run.

## Decisions

### 1. The plain-words rules live in the role contract

The contract gets a section "Plain words", with the ASD-STE100 core rules and the 15-line hand-back. The return block counts in the 15 lines. The workflow tells the PM to follow the same section for the ledger, OpenSpec artifacts and commit messages, so the rule has one place. The contract's `Return` section says "Start with the result".

### 2. The change brief is a template and a file in the change folder

`templates/brief.md` has these parts: change (root, branch, base commit), goal in at most three lines, read first (profile, skill name and path, proposal, design, specs, tasks, ledger), task groups (code area, task IDs, permitted paths), writes no specialist makes (planning files, the ledger, other reports), and decisions that every specialist needs. The PM writes `brief.md` at stage 1, with the plan, so the user sees it at gate A. When the plan changes, the PM updates the brief. The template name `brief` becomes a Crew template name in `crew check`.

The workflow's table "Assignment and reservation" changes: the fields that the brief holds are given by the brief's path, and the table lists what each assignment still gives.

Alternative: put the same facts in `proposal.md`. The proposal is for the user and OpenSpec, and it says why, not where to write. A brief of about 30 lines is cheaper to read than the four planning files.

### 3. The profile says when QA takes screenshots

The profile template's "Tests" section gets a fourth item, "Screenshots": whether QA takes them, and of which screens or states, for example "none" for a command-line tool, or "each changed screen, in light and dark mode" for an app. QA's role follows it; the folder and the reserved names stay as today. The profile's settings block does not change, because a sentence says more than a key here, and `crew check` needs nothing from it.

### 4. The report-write fallback covers every failed write

The contract's section changes from "if the client refuses it" to "if the write fails for any reason". The how-to's "Known client restrictions" adds that the failure also happens at times with no clear cause. The PM's save-under-a-header rule in the workflow names the failure, not only a refusal message.

### 5. Turn limits

The role sources get `claude-max-turns`, and the build writes it as `maxTurns`. The values: developer 150, QA 100, code analyzer 100. The runs of the last two changes used 14 to 27 tool calls, so these values stop only a run that does not end. A Codex role gets nothing, and the how-to records the restriction with its evidence.

### 6. Local extras are read by the PM, not built

The PM role tells the PM to read `~/crew-extras/voice.md` and `~/crew-extras/names.md` at the start of a session when they exist. `names.md` is a list of lines `- <role>: <name>`. No script reads or copies these files, so they cannot reach a build or a repository. Both clients read `roles/pm.md`, so both get the rule. The roadmap's "built into the user-level agent folders by the install script" is for a project's roles as local extras, which this change leaves out.

### Claude Code and Codex

| Feature | Claude Code | Codex |
| --- | --- | --- |
| Plain words, brief, code areas, git safety, screenshots, report fallback | Role files and the contract, through the plugin and the output style | The same files, through `~/.codex/agents` and the `crew-pm` skill |
| Turn limit | `maxTurns` in each agent file | None: a recorded client restriction |
| Voice and names | `roles/pm.md` in the output style | `roles/pm.md` through the `crew-pm` skill |

## Risks / Trade-offs

- [Shorter hand-backs hide a problem] → The report still holds every detail. The PM checks claims against evidence, as before.
- [A turn limit stops a long but healthy run] → The values are five times the largest run so far. The PM records a run that stops at the limit as `partial` and checks its outputs.
- [A brief that is out of date] → The PM updates the brief with every change of the plan, and the assignment's own fields win where they differ.

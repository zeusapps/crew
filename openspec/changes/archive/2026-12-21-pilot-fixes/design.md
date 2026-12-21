# Design

## Context

- The pilot's records are in Bell Tower: `openspec/changes/archive/2026-12-21-adopt-crew/` (comparison CMP-005 and CMP-006, analysis ANALYSIS-005, the ledger) and `openspec/changes/archive/2026-12-21-silence-alert-on-navigation/reports/ledger.md` (the parallel test runs, commit `978e6b9`, the Stage line).
- `roles/pm.md` says "keep the roadmap true" and "An idea gets ... a place in the roadmap", and assumes one roadmap. `roles/workflow.md` "Commits" uses `commits.defaultBranch` only to create a branch and to merge. "Assignment and reservation" has the four-agent limit and the worktree of a second developer.
- Specialists read the profile sections "Commands", "Layout", "Scope of robustness", "Tests" and "Safety" (`roles/developer.md`, `roles/qa.md`, `roles/code-analyzer.md`). `templates/profile.md` puts a code rule ("No feature may need a network") in "Product rules".
- `crew migrate` copies the template's History placeholder into a migrated ledger, and its last line tells the PM to add a History entry.
- Codex: `[agents] max_concurrent_threads_per_session` (legacy `max_threads`) in the user's Codex configuration limits the subagents of one session; when it is unset, the multi-agent backend's default applies (Codex source `codex-rs/config/src/config_toml.rs` and `codex-rs/core/src/config/mod.rs`, read through Context7 on 2026-12-21). In Bell Tower, Codex said that it runs at most three at once.

## Decisions

### 1. No new branch setting

`commits.defaultBranch` already names the branch that a change merges into. A change starts from the same branch, so one key is enough. A second key, such as `branches.base`, would let the two differ, and no project needs that. When the key is not set, the repository's default branch applies (`origin/HEAD`, else the current default branch of Git).

### 2. Worktrees are normal, not an exception

The PM may run each change in its own worktree, made from the base branch, and records its path in the ledger's History and in the brief (the brief has "Branch" and gets a "Worktree" line). The rules about a shared checkout apply to that worktree in the same way. Crew does not decide for the user whether to use worktrees: the user uses them at work and seldom in pet projects.

### 3. The profile check comes before the first planning file

The PM checks the base commit with `git cat-file -e <base>:.agents/profile.md` (or the overlay profile path in step 6, later). Without the profile the specialists would read no project facts, and `crew check` on the change branch would fail. The PM stops and asks, because only the user knows whether the adoption is about to merge. The check compares with the profile that the PM reads: a repository with no profile at all, such as Crew's own, has nothing to compare, and the PM goes on as today.

### 4. The test suite of reviewers

Reviewers of one target may still run at the same time. The PM writes in the assignment which reviewer runs the full test suite. QA runs it by default, because its acceptance needs the evidence; the analyzer runs only targeted tests, or runs the full suite after QA is done. A separate worktree for each reviewer would need a second build each time, which costs too much as a default. Where a project's suite is fast and shares no state, the profile can say so in "Tests", and the rule still holds: one full run at a time in one checkout.

### 5. The agent limit

"At most four agents at the same time, and never more than the client's limit." The how-to's "Known client restrictions" gives the Codex setting and its source. The PM does not change the user's Codex configuration; if the user wants more, they change it themselves.

### 6. The next step without a standing roadmap

The PM's order: open changes, then the roadmap of the current effort, then the user. Crew's own repository keeps its one roadmap: it is one long effort, and the rule allows it. The profile's "Product rules" say where effort roadmaps are, and the follow-up list. `docs/ledger.md` and `roles/workflow.md` already say "the project's follow-up list"; the template now asks for it.

### 7. Rules for specialists

The template says that specialists do not read "Product rules", and names the sections that they read ("Product", "Commands", "Layout", "Scope of robustness", "Tests", "Safety", and the sections of their add-ons). The specialist roles stay as they are. Making specialists read "Product rules" would add the PM's product decisions to every run, which is against step 3 (lighter context). In "Product rules", the example "No feature may need a network" moves to "Safety" in the template, with a note.

### 8. The ledger

- `crew migrate` writes the first History entry: `### <UTC time> · crew migrate`, then one line for each line of its summary and the "Not read" line. Its last output line still tells the PM to fill the Now block and the User decisions; the PM adds its own History entry for what it fills.
- The Stage line starts with `1.` to `6.` with the stage name of the PM loop, or with `Gate A` or `Gate B`. The template's placeholder says so. `crew check` matches `^- Stage: (([1-6]\. )|(Gate [AB]))` in the Now block of each current ledger of an open change.

### 9. The base branch check

`crew check` runs `git rev-parse --verify --quiet refs/heads/<branch>` and `refs/remotes/origin/<branch>` when `.git` exists and `commits.defaultBranch` is set. It is a warning, not an error, because a fresh clone may not have fetched the branch yet.

### 10. Client parity

| Feature | Claude Code | Codex |
| --- | --- | --- |
| PM rules (next step, base, skills, commit check, worktrees, test suite) | The `crew:pm` skill and the PM output style carry `roles/pm.md` and `roles/workflow.md` | The `crew-pm` skill carries the same files |
| Agent limit | Four | Four, or the user's Codex limit when it is lower |
| Profile template, ledger, `crew check`, `crew migrate` | Same files and script | Same files and script |
| Becoming the PM | `"outputStyle": "crew:PM"` | The exact `AGENTS.md` line |
| Installation check | The two questions in a restarted session | The two questions in a new session |

## Risks

- The `AGENTS.md` line was tried in one repository, and the Codex version of that trial was not recorded. Mitigation: the how-to says it was tried in one repository, and the next adoption records the version.
- The Stage check could warn on ledgers that were written before this change. Mitigation: it is a warning, and it looks only at open changes.

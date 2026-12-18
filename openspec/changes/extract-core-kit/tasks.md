# Tasks

Each numbered group is one developer assignment. QA and the code analyzer review groups 1 and 2 together, then groups 3 to 5 together.

## 1. Role and workflow text

- [x] 1.1 Make `roles/developer.md`, `roles/qa.md` and `roles/code-analyzer.md` from Switchyard's roles at `07aa7ec`, with the client front matter of design decision 1. Replace product names and project lines with references to profile sections. Verify: a comparison with the sources shows only moved lines, and the search of the `roles` spec finds no project facts.
- [x] 1.2 Make `roles/pm.md` and `roles/workflow.md` from Switchyard's PM role and orchestrator workflow, with the roadmap path, the Windows and macOS cases and the Claude Code and Codex cases moved to profile references. Add that every assignment gives the paths of the profile and the active skill, and that an assignment to a project's role also gives the path of the role contract. Verify: the same comparison and search.
- [x] 1.3 Merge WorkLog's QA heuristics into `roles/qa.md` and add the heuristic table to `templates/qa-report.md`. Copy `templates/analysis-report.md` and `templates/findings.md` without project facts. Verify: the QA report template has one row for each of the six heuristics, with a result and a reason column.

## 2. Role contract and profile template

- [x] 2.1 Write `roles/contract.md` with the shared rules from the `roles` spec, and remove those rules from the three specialist roles so they only refer to it. Verify: each contract rule appears once in `roles/`.
- [x] 2.2 Write `templates/profile.md` with the sections of the `profile` spec, an example in each section, and the JSON block for settings and extensions. Verify: every section of Switchyard's project facts has a place in the template.
- [x] 2.3 Write `docs/profile-example.md`: Switchyard's project facts written as a profile. This is test input for `crew check` and preparation for the pilot. Verify: the JSON block parses and holds only defined settings.

## 3. Build and the Claude Code plugin

- [x] 3.1 Write `scripts/build.ps1` that makes every output in design decision 1, marks each generated file with its source, and has a `-Verify` mode. Verify: Pester tests show that a second run changes nothing and that `-Verify` fails after a source edit.
- [x] 3.2 Add `.claude-plugin/marketplace.json`, `plugin/.claude-plugin/plugin.json`, the `pm` skill, the PM output style with the PM role text in it (both made by the build), and the scripts in `plugin/bin/`. Verify: `claude plugin validate` (or the CLI's equivalent) accepts the plugin.
- [x] 3.3 Probe: start Claude Code with `--plugin-dir ./plugin` and confirm that `/agents` lists `crew:developer`, `crew:qa` and `crew:code-analyzer`, that a session with `"outputStyle": "crew:PM"` in its settings follows the PM role before any skill runs, and that `${CLAUDE_PLUGIN_ROOT}` is replaced in the `pm` skill. Record the client version and the result in the handoff.

## 4. Install and crew check

- [x] 4.1 Write `scripts/install.ps1` with a `-TargetHome` parameter (`$Home` is read-only in PowerShell, so the parameter cannot be `-Home`). It copies the Codex roles, skills, contract, templates and scripts, removes Crew files that the build no longer contains, and leaves other files unchanged. Verify: Pester tests with a temporary home, including a home that already has other roles and a home that has a `crew-` role from an earlier build.
- [ ] 4.2 Probe: run Codex with the roles installed in a temporary home and confirm that the three `crew-` roles and the `crew-pm` skill are available. Point both the Codex home and the user's home folder at the temporary home, because Codex reads skills from `~/.agents/skills`, outside its own folder. Record the client version and the result. If the roles are not loaded, stop and report, and do not build a fallback.
- [x] 4.3 Write `crew.ps1 check` with every kind of problem in the `crew-check` spec. Verify: Pester tests with one fixture repository for each problem and one clean repository, plus a test that the check changes no file.
- [x] 4.4 Add `openspec-version.txt` with `1.13.1` and the version comparison of the `openspec-versions` spec to `crew check`. Verify: Pester tests for equal versions, old repository skills and a repository without OpenSpec.
- [x] 4.5 Run `crew check` on a read-only copy of Switchyard at `07aa7ec` made with `git archive`. Verify: it reports the expected problems from the `crew-check` spec scenario, and nothing else.

## 5. Documentation

- [x] 5.1 Write the README: what Crew is, install for Claude Code (marketplace and `--plugin-dir`) and Codex (`install.ps1`), update, and the first session. Verify: each command in it runs as written on Windows.
- [x] 5.2 Write `docs/how-to.md` from Switchyard's `docs/agent-workflow.md`, without project facts, and with the known client restrictions kept. Verify: the project-facts search finds nothing.
- [x] 5.3 Write `docs/openspec-upgrade.md` with the procedure of the `openspec-versions` spec. Verify: it names each step of the requirement.

## 6. Close

- [ ] 6.1 Update step 1's status in `docs/roadmap.md` and record the probe results under its open questions. Verify: the roadmap shows step 1 done, and the Codex question has an answer.

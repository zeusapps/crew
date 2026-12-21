# Tasks

Three developer assignments, one after the other. QA and the code analyzer review the finished change; only QA runs the full Pester suite.

## 1. The overlay command

- [ ] 1.1 In `scripts/crew.ps1`, add the subcommand `overlay <checkout> [-Name <name>] [-OverlayRoot <folder>]`, as design decisions 1, 2, 4 and 5 say: the overlay folder with `profile.md` from the kit's template and the store (`openspec store setup --no-init-git`), `git config --local crew.overlay` and `crew.store`, the store's skills (`openspec update` in the store) copied to the checkout, `.claude/settings.local.json` and `AGENTS.override.md`, the exclude lines, and the stop on a tracked path. Update the help text. Add `tests/Overlay.Tests.ps1` with a test for each scenario of the `overlay-mode` delta that the script can show, in temporary folders with `XDG_CONFIG_HOME` set (decision 9). Verify: the new tests pass; `build.ps1 -Verify` passes; the user's `%APPDATA%/openspec/config.json` is unchanged after the run.

## 2. The check

- [ ] 2.1 In `scripts/crew.ps1`, make `crew check` overlay-aware (decision 8) and add `flow` to the `commits` keys with the values `merge` and `pull-request`. Add a test for each scenario of the `crew-check` delta to `tests/Check.Tests.ps1`. Verify: the new tests pass; `build.ps1 -Verify` passes.

## 3. The rules and documents

- [ ] 3.1 In `roles/workflow.md`, add the section "Overlay mode" (decision 6) and the pull-request flow in "Commits" (decision 7); in `roles/pm.md`, the stage table's gate B and stage 6 for `pull-request` in a few words. In `templates/profile.md`, the `flow` key of `commits`; in `templates/brief.md`, an "Overlay" line. In `docs/how-to.md`, a section "Overlay mode": when to use it, `crew overlay` and when to run it again, the files it writes and hides, Codex with `--add-dir`, the folder has no history. In `README.md`, one line that points to it. Run the build. Verify: `build.ps1 -Verify` passes; each scenario of the `overlay-mode` delta about the PM and Codex, and of the `profile` delta, maps to one sentence.

## 4. Close

- [ ] 4.1 Update `docs/roadmap.md`: step 6 says built, with the date and the user's approval; the work trial is the user's next step. Verify: the row says so.

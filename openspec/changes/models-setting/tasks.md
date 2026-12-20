# Tasks

Two developer assignments, one after the other. QA and the code analyzer review the finished change.

## 1. Rules and templates

- [ ] 1.1 Write the `models` setting into `roles/workflow.md` (Layers; a new subsection "The `models` setting" with the defaults written once; Model selection refers to it), `roles/pm.md` (the profile rule names `models`), `templates/brief.md` (a "Models" line), `templates/profile.md` (the key, its meaning and a thrifty example with `sonnet` for every role, as design decision 4 says), `docs/profile-example.md`, and `docs/how-to.md` (the settings list; "Known client restrictions": Codex does not apply it), as design decisions 2 and 4 say. Run the build. Verify: `build.ps1 -Verify` passes; each rule of design decision 2 is in exactly one place in `roles/`.

## 2. The checks

- [ ] 2.1 In `scripts/crew.ps1`, add `models` to the settings keys and the checks of design decision 3, with the lists as tables; update the help text. Verify: a Check test for each scenario of `model-settings` "The models setting" and of `crew-check` "Model setting problems", and for each error of decision 3; the full Pester suite passes in one run; `build.ps1 -Verify` passes.

## 3. Close

- [ ] 3.1 Update `docs/roadmap.md`: mark the `models` small change done with the date and the user's approval. Verify: the item says done.

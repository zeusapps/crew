# Tasks

Two developer assignments, one after the other. QA and the code analyzer review the finished change. Only QA runs the full Pester suite. The PM does group 3.

## 1. The overlay command and the check

- [ ] 1.1 In `scripts/crew.ps1`: make one function that returns the first settings file with an `agent` key and its value, and use it in `crew check` (design decision 1). In `crew overlay`, write `"agent": ""` into the checkout's local settings as the `overlay-mode` delta says, and print the line of design decision 6. Add a test for each of the five scenarios of the requirement to `tests/Overlay.Tests.ps1`. Verify: the new tests pass, and the existing `agent` tests of `tests/Check.Tests.ps1` pass unchanged.
- [ ] 1.2 In `scripts/crew.ps1`: when `crew overlay` creates a profile, fill `commits.defaultBranch` from `origin/HEAD` as design decisions 3 and 4 say, and print the line of design decision 6. Add a test for each of the four scenarios of the requirement to `tests/Overlay.Tests.ps1`, and the test that pins the key in the template. Verify: the new tests pass, and no test calls a remote.
- [ ] 1.3 In `scripts/crew.ps1`: leave the value of `commits.defaultBranch` out of the comparison with the template (design decision 5). Add a test for the new scenario of the `crew-check` delta to `tests/Check.Tests.ps1`. Verify: the new test passes, and the existing tests of the template warning pass unchanged.
- [ ] 1.4 Update the help text of `crew overlay` for both additions, and run the build. Verify: `pwsh -File scripts/build.ps1 -Verify` passes, and `tests/Build.Tests.ps1` passes.

## 2. The how-to

- [ ] 2.1 In `docs/how-to.md`: in "The loop" and "Overlay mode", say that `crew overlay` turns off an `agent` of the user's own settings for the checkout and fills the base branch of a new profile, and keep the edit by hand only for the cases that the command does not cover. In "Known client restrictions", record the result on the user's own settings file with its client version, date and source, and take that case out of "Not tried" (design, "What is known about an empty `agent`"). Verify: the text agrees with the two requirements and names no project.
- [ ] 2.2 Run the build. Verify: `pwsh -File scripts/build.ps1 -Verify` passes.

## 3. The roadmap (PM)

- [ ] 3.1 In `docs/roadmap.md`: mark as built by this change the item on the base branch in the small changes of step 2, and items 2 and 3 and the result on `agent` in the block of 2026-12-30. Verify: the roadmap agrees with the change, and it quotes no words of the user. At the close, after the user's approval at gate B, the PM changes the status to done, with the date and the approval; that edit is a closing record and not part of this task.

## Workflow follow-up

- Archive the change after the user's approval.

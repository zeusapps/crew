# Tasks

One developer assignment for group 1, because both tasks are short text edits. QA and the code analyzer review the finished change. The PM does group 2.

## 1. The voice rule and its how-to

- [x] 1.1 In `roles/pm.md`, "Local extras", add the bullet "Images" after "Voice" (design decisions 1 and 2). Run the build. Verify: `build.ps1 -Verify` passes, the same bullet is in `plugin/output-styles/pm.md` and `codex/crew/roles/pm.md`, and each scenario of "An image that explains is exact" maps to a sentence.
- [x] 1.2 In `docs/how-to.md`, "Local extras", add the advice for the writer of a voice file and the one example (decisions 3 and 4). Run the build. Verify: `build.ps1 -Verify` passes, the text agrees with the bullet of 1.1 and does not repeat it as a rule, and the example is the one of decision 4.

## 2. The roadmap

- [x] 2.1 In `docs/roadmap.md`, add the rule for exact images to the shared decision under "Communication", and add this change with its status to the small changes. Verify: the text agrees with `roles/pm.md`.

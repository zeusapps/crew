# Tasks

Group 1 is one developer assignment. QA and the code analyzer review it as one milestone, because `crew.ps1` is Crew's product code.

## 1. `crew.ps1` and its tests

- [x] 1.1 In `tests/Migrate.Tests.ps1`, add the test of design decision 3: an older ledger with one finding for each known status and one unknown status, with checks of the count line and the order of the IDs. Run it before you change `crew.ps1`. Verify: it passes on the code at the base commit.
- [x] 1.2 In `scripts/crew.ps1`, replace `$FindingGroups` and the `switch` with one status table of five slots (design decision 1). Verify: all Migrate tests pass, including the new one, and none of the existing tests changed.
- [x] 1.3 In `scripts/crew.ps1`, add one helper for "is the ledger current", use it in `Invoke-Migrate` and `Test-Ledgers`, and remove the three `TrimEnd("`r")` calls (design decision 2). Keep the version line check in migrate. Verify: the Migrate and Check tests pass unchanged, and a search for ``TrimEnd("`r")`` in `scripts/crew.ps1` finds nothing.
- [x] 1.4 In `tests/Check.Tests.ps1`, remove the test "treats ledger as a reserved template name" (design decision 4). Run the build. Verify: all Pester tests pass, `build.ps1 -Verify` passes, and in a temporary copy of the repository where `ledger` is taken out of the template names in `$CrewNames`, the loop test fails and no other test does.

## 2. Close

- [x] 2.1 Update `docs/roadmap.md`: mark the cleanup done in the "Small changes" list. Verify: the list shows this change done, with the date and the user's approval.

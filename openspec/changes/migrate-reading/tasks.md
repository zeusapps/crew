# Tasks

One developer assignment. QA and the code analyzer review the finished change.

## 1. Reading older ledgers

- [x] 1.1 In `scripts/crew.ps1`, replace `$Format0States` with the ordered rules of design decision 1, read statuses by their first word (decision 2), and give the "Not read" items a fixed order (decision 3). Verify: a Migrate test for each scenario of "A migration reads older run states and statuses by their words" and for "The same order on every run", with the real values of the design's Context table; all Migrate tests pass.
- [x] 1.2 In `docs/ledger.md`, describe how a migration reads older states and statuses, with the rules in their order. Run the build. Verify: all Pester tests pass in one run, `build.ps1 -Verify` passes, and a run of `crew migrate` on copies of Bell Tower's three open changes outside the repository gives no state or status listed that the design's table maps.

## 2. Close

- [x] 2.1 Update `docs/roadmap.md`: mark the two `crew migrate` small changes done with the date and the user's approval. Verify: both items say done.

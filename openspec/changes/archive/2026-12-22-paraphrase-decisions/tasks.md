# Tasks

One developer assignment for groups 1 and 2, because both are short text edits. QA and the code analyzer review the finished change. The PM does group 3.

## 1. The rules of the roles

- [x] 1.1 In `roles/contract.md`, replace the rule for the user's words in "Plain words" with the paraphrase rule, and add the category "Private context" with one example to "Committable content hygiene" (design decisions 1, 4 and 5). Run the build. Verify: `build.ps1 -Verify` passes, and each scenario of "User decisions are paraphrased" and "Records hold no private context" maps to a sentence.
- [x] 1.2 In `roles/pm.md`, "When the user is away", replace the exact words with the paraphrased permission, its limits and the question in doubt (decision 2). Run the build. Verify: `build.ps1 -Verify` passes, and both scenarios of "A recorded permission keeps its limits" map to a sentence.
- [x] 1.3 In `roles/qa.md` and `templates/qa-report.md`, add the reading of added text for quotes and private context (decision 3). Run the build. Verify: `build.ps1 -Verify` passes, and the pattern search still covers whole files.
- [x] 1.4 In `roles/workflow.md`, add one sentence to "Commits" for the PM's reading of its new text, and one to "Planning and authorization" that the contract's rules on user decisions and private context cover every record of the PM (decision 3). Run the build. Verify: `build.ps1 -Verify` passes, and both scenarios of "The PM reads its records before a commit" map to a sentence.

## 2. The ledger

- [x] 2.1 In `docs/ledger.md`, change the example row for unattended work and its introduction to a paraphrase with a named change and a limit. Run the build. Verify: `build.ps1 -Verify` passes, and a search of `roles/`, `templates/`, `skills/`, `addons/` and `docs/ledger.md` finds no rule that asks for the user's exact words in a record.

## 3. The roadmap

- [x] 3.1 In `docs/roadmap.md`, change the shared decision under "Communication" to the new rule, and add this change with its status to the small changes. Verify: the text agrees with `roles/contract.md`, and the added lines follow the new rule.

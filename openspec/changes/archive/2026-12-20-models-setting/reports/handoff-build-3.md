# Handoff: build 3 (fix round 1)

Result: done. ANALYSIS-001 to ANALYSIS-005 are fixed and await verification.

- 001: `overrides` is `ask` (default) or `never`. The PM never overrides on its own judgment. Updated: `roles/workflow.md`, `docs/how-to.md`, `templates/profile.md`, `scripts/crew.ps1` (`$OverrideValues`), tests. Effort rule: passed only because the setting asks.
- 002: the override rule is only in "The `models` setting"; "Model selection" and `docs/how-to.md` refer to it. The brief rule is in the subsection; the add-on bullet refers to it.
- 003: role defaults say "in Claude Code" and name the role-file fields.
- 004: one profile for case and type defects, one for bad role values, merged accepted profiles. A test for the removed value `allowed`.
- 005: `crew.ps1` makes a string role value an object, then uses `Test-Keys` and one model check and one effort check. A value that is not text gives "must be a text, one of: ...".
- Note: the effort check for a non-string value now is equal in effect to the type check, so mutation M10 is an equivalent mutant. I did not rerun the mutation trials.
- Checks: `build.ps1` and `-Verify` passed; Pester 125/125 in one run; no `testResults.xml` left.
- Identity: `Summary: head=214261f baseline=214261f files=20 diff=a9f65987992b untracked=0/e3b0c44298fc` (the untracked handoff files are outside the scoped paths).

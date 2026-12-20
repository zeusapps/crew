# Handoff: build 1 (task 1.1)

status: done
role / client / model: developer / Claude Code / claude-sonnet-5-5
task / finding IDs: 1.1 / none
changed paths: roles/workflow.md, roles/pm.md, templates/brief.md, templates/profile.md, docs/profile-example.md, docs/how-to.md; generated: codex/crew/{docs/how-to.md,roles/pm.md,roles/workflow.md,templates/brief.md,templates/profile.md}, plugin/{docs/how-to.md,output-styles/pm.md,roles/workflow.md,templates/brief.md,templates/profile.md}
checks: build.ps1 -> passed (10 written); build.ps1 -Verify -> passed; Invoke-Pester tests/Build.Tests.ps1 -> passed (19/19)
target identity: Summary: head=214261f baseline=214261f files=16 diff=78106441bae0 untracked=0/e3b0c44298fc

## Notes
- The rules of design decision 2 are only in `roles/workflow.md`, subsection "The `models` setting". "Model selection", `roles/pm.md`, the brief template, the profile template and the docs refer to it or name the key.
- Examples use `sonnet` for every role and the code analyzer at `medium`. No example uses `haiku`.
- Not run: the full Pester suite (group 2 changes the checks). No testResults.xml is left.

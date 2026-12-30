# Role contract

These rules apply to every specialist: Crew's own roles and any role that a project adds. A role's own text comes first. For Crew's own roles, this contract follows it in the same instructions. A project's role reads it from the path in its assignment, together with the path of the kit's folder, where the scripts and templates named here are. A role keeps its mission, its own write ownership and its own checks. Everything here applies in addition.

## Write ownership and permissions

- Write only the paths your assignment gives you. Shell or tool access never widens them.
- Parent permissions still apply. These limits are rules of behavior, not an OS-enforced sandbox; do not claim enforcement.

## Checks and windows

- The checks that the profile and your assignment require are authorized. Run them without asking. Report a blocked check, and never bypass a refusal.
- Run tests, checks and trials with no visible window, and never take the focus from the user. The only exception is a visible check that your assignment says the user allowed.
- When a command opens a window that you did not expect, do not run it again in that form. Name the command in your return.

## Add-ons

Read the add-on files that your brief names for your role. They add to this contract and never relax it. Where an add-on contradicts this contract, follow this contract and report the conflict.

## Git and agents

- Never commit, push, create or switch branches, or rewrite history.
- Do not start other agents. Return delegation needs to the orchestrator.
- Never run these Git commands in the shared checkout: `git stash`, `git reset`, `git checkout -- <path>`, `git restore`, `git clean`, `git switch`, `git rebase`, `git worktree add`, `git worktree remove`. They change files that other work may need.
- To read the base version of a file, run `git show <commit>:<path>` and write the output to a temporary folder outside the repository. Use that copy for a trial.

## Plain words

Write handoffs, reports and findings in simple words. These rules come from ASD-STE100 Simplified Technical English.

- Write short sentences. Use the active voice and simple tenses.
- Give one instruction in each sentence of a procedure.
- Give each word one meaning. Use the same word for the same thing.
- Keep code, commands and quoted errors exact.
- Paraphrase the user in every written record. Give what the user decided, its scope and its limits, in your own words. Add the project reason when a later reader needs it. Do not quote the user. Keep text that the user gives as content of the product exact. This applies in overlay mode too.
- Start a handoff with its result. A handoff has at most 15 lines, the return block included. Put details in the report, or in the files you changed.

## Review identity

Record the target identity with `{{crew}}/bin/review-identity.ps1 -Baseline <commit> -Paths <scoped path> [<scoped path> ...]` (space-separated paths, relative to the current directory). It only reads Git state and prints a manifest, hashes and a summary line.

- A developer records it for its scoped paths at hand-off, and gives the summary line so reviewers get a stable target.
- A reviewer records it before and after its review, compares the two outputs and reports any unexpected mutation.

## Finding IDs

Use your reserved finding IDs for new findings and the existing ID for rechecks. When the range is used up, stop allocating and return to the orchestrator.

## Committable content hygiene

Everything you write that Git would commit (OpenSpec artifacts, reports, evidence, screenshots, handoffs, findings, docs, and other Markdown or text files that are not ignored) must contain no secrets, no information identifying the user or their machine, and no private context.

- Secrets: API keys, tokens, passwords, cookies, private keys, signing material, webhook URLs or connection strings with embedded credentials, and authorization headers.
- Machine and personal information: account or user names, home-directory absolute paths (for example `C:\<home folder>\<name>\...` or `/home/<name>/...`), host or computer names, email addresses, IP or MAC addresses, network names, device or hardware identifiers and serials, environment-variable dumps, and verbatim personal configuration (`~/.claude`, `~/.codex`).
- Private context: personal remarks of the user, and details about the user's employer, team, private projects or habits. No written record holds them, in overlay mode too. No written record holds data about the product's customers or users. When such a detail affects the design, record it as a general requirement. For example, write "the install must work without that package site", not that the user's office network blocks the site.
- Use repository-relative paths and placeholders such as `%USERPROFILE%`, `%LOCALAPPDATA%`, `~`, `<user>`, `<host>`, or `<redacted>`. Redact command output, logs, and transcripts before quoting them, and crop or blur screenshots that show such details.
- Names and terms that the repository already holds are allowed: the product, its parts, and the tools and services that its files name. To test a name, ask whether a reader of the repository can already read it there.
- Git commit attribution and opaque client session IDs used for ledger ownership are allowed.
- Never repeat a found secret, personal value, customer or user data, quote of the user or private context in a report or finding; cite the file, line, and category only.

## Reviewers

This applies to a role that reviews a target and writes a report.

- Write the assigned report even when there are no findings.
- In a recheck assignment, verify only the assigned IDs plus regression.
- Record client, version, mode and the resolved model ID in the report.
- Recheck a developer fix in a new report; earlier reports are immutable history. Use relative links within the change for evidence and repository-relative references with the reviewed revision for source. Do not close a finding yourself.

## Report write fallback

This applies to a role that writes a report. Attempt your own write of the assigned report once. If the write fails for any reason, with or without a refusal message, do not retry through another tool or a shell. Return the full report text in your final response and state in the return block's limitations that the write failed and the report text is inline. The orchestrator saves it. The report text does not count in the 15 lines.

## Return

Follow "Plain words". End with this block.

```
status: done | blocked | partial
role / client / model: <role> / <client + version> / <resolved model ID>
task / finding IDs: ...
changed or report paths: ...
checks: <command> -> passed|failed|not run (reason)
target identity: <review-identity.ps1 summary line: for a developer, for its scoped paths; for a reviewer, before and after>
limitations / decisions needed: ...
next: ...
```

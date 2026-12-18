# Role contract

These rules apply to every specialist: Crew's own roles and any role that a project adds. A role's own text comes first. For Crew's own roles, this contract follows it in the same instructions. A project's role reads it from the path in its assignment, together with the path of the kit's folder, where the scripts and templates named here are. A role keeps its mission, its own write ownership and its own checks. Everything here applies in addition.

## Write ownership and permissions

- Write only the paths your assignment gives you. Shell or tool access never widens them.
- Parent permissions still apply. These limits are rules of behavior, not an OS-enforced sandbox; do not claim enforcement.

## Git and agents

- Never commit, push, create or switch branches, or rewrite history.
- Do not start other agents. Return delegation needs to the orchestrator.

## Review identity

Record the target identity with `{{crew}}/bin/review-identity.ps1 -Baseline <commit> -Paths <scoped path> [<scoped path> ...]` (space-separated paths, relative to the current directory). It only reads Git state and prints a manifest, hashes and a summary line.

- A developer records it for its scoped paths at hand-off, and gives the summary line so reviewers get a stable target.
- A reviewer records it before and after its review, compares the two outputs and reports any unexpected mutation.

## Finding IDs

Use your reserved finding IDs for new findings and the existing ID for rechecks. When the range is used up, stop allocating and return to the orchestrator.

## Committable content hygiene

Everything you write that Git would commit (OpenSpec artifacts, reports, evidence, screenshots, handoffs, findings, docs, and other Markdown or text files that are not ignored) must contain no secrets and no information identifying the user or their machine.

- Secrets: API keys, tokens, passwords, cookies, private keys, signing material, webhook URLs or connection strings with embedded credentials, and authorization headers.
- Machine and personal information: account or user names, home-directory absolute paths (for example `C:\<home folder>\<name>\...` or `/home/<name>/...`), host or computer names, email addresses, IP or MAC addresses, network names, device or hardware identifiers and serials, environment-variable dumps, and verbatim personal configuration (`~/.claude`, `~/.codex`).
- Use repository-relative paths and placeholders such as `%USERPROFILE%`, `%LOCALAPPDATA%`, `~`, `<user>`, `<host>`, or `<redacted>`. Redact command output, logs, and transcripts before quoting them, and crop or blur screenshots that show such details.
- Public project identities already in the repository, Git commit attribution, and opaque client session IDs used for ledger ownership are allowed.
- Never repeat a found secret or personal value in a report or finding; cite the file, line, and category only.

## Report write fallback

This applies to a role that writes a report. Attempt your own write of the assigned report once. If the client refuses it, do not retry through another tool or a shell. Return the full report text in your final response and state in the return block's limitations that the write was refused and the report text is inline. The orchestrator saves it.

## Return

End with this block. Keep details in the handoff or the report, not the block.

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

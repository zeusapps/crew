# Design

## Context

See `proposal.md` for the reason. The code that the change touches, all in `scripts/crew.ps1`:

- `crew overlay` reads `.claude/settings.local.json` of the checkout as an object, sets the output style and the overlay folder, keeps every other key, and writes the file.
- `crew check` reads the `agent` key from three files in the order of their precedence: the checkout's local settings, the repository's `.claude/settings.json`, and the user's own file. The first file that has the key decides.
- `crew overlay` makes a new profile as a copy of the template. The template says `"defaultBranch": "main"`.
- `crew check` compares the profile with the template, with line endings and trailing spaces left out, to warn about a profile that nobody filled.

## Goals / Non-Goals

**Goals:**

- A new worktree of a team repository needs no edit by hand after `crew overlay`.
- The command changes only what it wrote or what is still untouched.

**Non-Goals:**

- A decision for the team: an `agent` of the repository's tracked settings stays.
- A repair of a profile that exists.

## Decisions

### 1. The file that decides, read the same way in both commands

`crew check` and `crew overlay` use one function that returns the first settings file with an `agent` key, and its value. `crew overlay` acts only when that file is the user's own and the value is not empty. So:

- A key in the checkout's local file wins and stays, whatever its value. A user who wants their agent in one checkout sets it there, and the command keeps it.
- A key in the repository's `.claude/settings.json` stays. It already overrides the user's file, and it is the team's choice. `crew check` keeps its warning.
- A user's file that is missing, or is not a JSON object, is skipped, as in the check.

Alternative: always write an empty `agent`. Rejected: it would turn off an agent that a team set for its repository, and would add a key for users who never set one.

### 2. An empty value, written once

A local file cannot remove a key of the user's file. An empty value is what was tried (see "What is known" below). The command writes the key in the same step as the output style, so the file is written once. On a later run the local file has the key, and decision 1 keeps it.

### 3. The base branch comes from the local repository

- The command reads `git symbolic-ref --quiet --short refs/remotes/origin/HEAD` and takes the name after the first `origin/`. A branch name may hold a slash.
- It makes no call to the remote and never sets `origin/HEAD`. `crew overlay` needs no network today.
- With no `origin/HEAD`, the profile keeps the template's value, and the output says to check the base branch in the profile.

Alternatives: the branch that is checked out (rejected: a worktree for a change is on the change branch); Git's `init.defaultBranch` (rejected: it says nothing about this repository); a question to the remote (rejected: it needs the network and the user's credentials).

### 4. How the value gets into the profile

Only when the command creates the profile: it replaces the value of `"defaultBranch"` in the text of the template, with the name escaped for JSON, and writes the result. A test pins that the template has this key exactly once, so that a later edit of the template cannot turn the step off without notice.

### 5. The comparison with the template

The function that prepares a text for the comparison replaces the value of `"defaultBranch"` by one fixed token, in the profile and in the template. Everything else is compared as before. The rule is the same with and without an overlay.

### 6. What the command says

One line for each action: the agent that it turned off, with the file that named it; the base branch that it wrote and where it came from; or that the profile keeps the template's base branch because the repository has no `origin/HEAD`.

### 7. Claude Code and Codex

- The `agent` setting is Claude Code's. Codex has no such setting; its `AGENTS.override.md` is not changed.
- The base branch is in the profile, which both clients read.

## What is known about an empty `agent`

- Claude Code 2.1.358 on Windows, print mode, tried in Crew's repository on 2026-12-30: an empty value in the local file overrides an `agent` of the repository's `.claude/settings.json`. The how-to records this.
- Claude Code 2.1.358 on Windows, reported on 2026-12-30 by the session that works in a team repository: an empty value in the local file overrides an `agent` of the user's own settings file. The how-to lists this case as not tried; task 2.1 records it with its source.
- Not tried: macOS, managed settings, the `--agent` flag.

## Risks / Trade-offs

- [A later Claude Code version reads an empty `agent` in another way] → The how-to lists the result under the restrictions to recheck after an upgrade. The answer to "who are you?" shows the problem at once.
- [`origin/HEAD` is missing or old in the local repository] → The command says which value the profile got and why. `crew check` warns when the branch does not exist.
- [The user removes the `agent` of their own file later] → The empty key stays in the checkout. It has no effect.
- [This change and `core-and-policies` both change `scripts/crew.ps1`, the two test files and the how-to] → They are built one after the other. The second starts from the result of the first.

## Migration Plan

Nothing to migrate. A profile that exists is not changed. To get the `agent` line in a checkout that exists, run `crew overlay` there again.

## Open Questions

None.

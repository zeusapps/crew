# Design

## Context

- `crew check` finds a project add-on only in `.agents/addons/` of the checked checkout (`Test-Addons` and the name check in `Invoke-Check`). The workflow and the profile template say the same.
- In overlay mode the brief already gives the absolute path of each add-on file. Claude Code specialists read the overlay folder through `permissions.additionalDirectories`, and Codex through `--add-dir`. `crew overlay` and the how-to already set both.
- A trial on a scratch repository in overlay mode, on 2026-12-30, showed two things. An add-on in `<overlay>/addons/` gets the error "neither the kit's addons/ folder nor .agents/addons/ holds it". A profile that is the unchanged template gets no problem line.
- `crew overlay` stops unless the installed OpenSpec CLI is the pinned version. `crew check` only warns. The upgrade document says that no repository moves before Crew's pin moves.
- Claude Code documentation, read on 2026-12-30 (settings reference and the subagents page): the `agent` key runs the main thread as a named subagent, and a custom subagent's system prompt replaces the default one. The key may be in any settings file. The `--agent` flag overrides it for one session. The documentation does not say what happens to an output style.
- The role contract allows "public project identities already in the repository". A private team repository holds no public identity, so the sentence allows nothing there.
- Scope, set by the user on 2026-12-30: a team repository that tracks no agent files of its own.

## Goals / Non-Goals

**Goals:**

- Overlay mode has one complete place for a project's content: the overlay folder.
- No role text gives a path that is wrong in overlay mode.
- `crew check` shows the two states that stop a first session from working: an unfilled profile, and an `agent` setting.
- A record in a team repository may use the product's own words.

**Non-Goals:**

- A change to who decides about OpenSpec versions. The pin and the upgrade steps stay as they are.
- A check of the user-level skill and agent folders.
- A fix for the `agent` setting by a script. This change warns and documents.

## Decisions

### 1. Project add-ons in overlay mode live in the overlay

- Without an overlay: `.agents/addons/<name>/addon.md`, as today.
- In overlay mode: `<overlay>/addons/<name>/addon.md`. `crew check` takes the project's add-on folder from one place in the script: the overlay's `addons` folder in overlay mode, and `.agents/addons` otherwise. The rules on names and front matter do not change. Problem lines name an overlay file by its absolute path, as they do for the profile.
- An `.agents/addons/` folder in a checkout in overlay mode is an error, tracked or not. The message says to move its add-ons to the overlay.
- `crew overlay` makes no `addons` folder. A missing folder means that the project has no add-on of its own.
- The PM reads the add-ons from the overlay and gives their absolute paths in the brief, as it does today.

Alternatives:

- `crew overlay` copies `.agents/addons/` into each worktree and hides it. Rejected: copies differ after an edit, and the brief can name any absolute path.
- Both places are valid in overlay mode. Rejected: one name could then have two files.

### 2. The profile's path comes from the brief

- The four specialist roles say: follow the project's profile, at the path that your brief gives.
- `roles/workflow.md`, its first paragraph, says that the brief gives the profile's path.
- `skills/pm.shared.md` and `docs/how-to.md` name both places: `.agents/profile.md` in the repository, and `profile.md` in the overlay folder in overlay mode.
- The README's "First session in a repository" stays as it is. It is about a repository without an overlay, and it already points to the how-to for a team repository.

### 3. A profile that is still the template gets a warning

- `crew check` compares the profile with the kit's `templates/profile.md`, with line endings and trailing spaces left out. When they are equal, it warns and says to fill every section.
- It is a warning, not an error. The check cannot see a profile that is only partly filled, so it cannot promise a filled profile.
- The how-to gets a step after `crew overlay`: fill the profile, and set `commits.defaultBranch` and `commits.flow`.

Alternative: look for the example product's name. Rejected: the script would hold a product name, and one edited line would hide the rest.

### 4. `crew overlay` keeps the stop for another OpenSpec version

- The stop stays for every version other than the pin, and for a missing CLI.
- Both messages now give the command that installs the pinned version: `npm install -g @fission-ai/openspec@<pin>`.
- The README gives the same command and names the pin file as the source of the version, so that the README holds no second copy of the number.

Alternative, from the read: warn and go on for a newer version with the same major number. Rejected for now. `crew overlay` is the one place where Crew itself generates the OpenSpec skills of a repository. A newer CLI would move that repository's store before Crew examined the version. That contradicts the roadmap's shared decision on OpenSpec versions and the upgrade document. If the user wants the warning, that shared decision must change in the same change. A newer pin is its own change.

### 5. The README says what a machine needs

A section before the install sections lists:

- PowerShell 7, the command `pwsh`, with the install command for Windows and for macOS. The developer takes both commands from the vendor's current documentation and names the source in the hand-back.
- Git.
- Node.js with npm, and OpenSpec at the version of `openspec-version.txt`, with the command of decision 4.

It says that Windows PowerShell 5.1 is not enough, that the scripts are not ported to it, and that specialists run `pwsh` at run time for the review identity script.

### 6. The `agent` setting: a trial, a warning and a how-to entry

- **Trial first.** The PM runs it with no window, in a scratch repository outside this one, with the built plugin loaded for that session. The settings hold `"outputStyle": "crew:PM"` and `agent` with a scratch agent. The question is "who are you?". A second run puts an empty `agent` in `.claude/settings.local.json` over a value in `.claude/settings.json`, to learn whether a local file can clear the key. When the client does not allow such a session, the user asks the question in a session of their own.
- **The warning does not depend on the result.** With `agent` set, the session is not a plain PM session in either case: the style does not apply, or two sets of rules load. `crew check` reads three files in the order of their precedence: `.claude/settings.local.json` and `.claude/settings.json` in the checked repository, then `~/.claude/settings.json`. The first file that has the key decides. A value that is not empty gives one warning that names the file and the agent. An empty value gives no warning.
- `crew check` does not see managed settings or the `--agent` flag. The how-to says so.
- **The how-to** records the trial under "Known client restrictions" with the client version, and says in "Overlay mode" and in "The loop" what to do when "who are you?" does not answer as the PM.

### 7. Names that the repository already holds are not private context

- The role contract keeps the ban on personal remarks of the user, and on details about the user's employer, team, private projects or habits.
- It replaces the sentence about public project identities with a general one: names and terms that the repository already holds are allowed. These are the product, its parts, and the tools and services that its files name. Git commit attribution and client session IDs stay allowed.
- It adds data about the product's customers or users to what no record holds.
- The test for a reviewer is: can a reader of the repository already read this in it?
- QA's role text does not change. It reads for private context "as the role contract describes" it.
- The rule for the kit does not change: Crew's own files hold nothing about an employer or a customer.

### 8. Where a project's other content lives in overlay mode

The how-to's "Overlay mode" section says:

- Project add-ons: `<overlay>/addons/<name>/addon.md`.
- The user's own skills and roles: the user-level folders of each client, unless the team's repository tracks them. They are registered in the profile as usual. `crew check` does not read the user-level folders, so the user keeps the name rules.
- The follow-up list and the roadmaps: files in the overlay folder, named in the profile's "Product rules".

### 9. Client parity

| Feature | Claude Code | Codex |
| --- | --- | --- |
| Add-ons in the overlay | The same files. Specialists read the overlay through `permissions.additionalDirectories` | The same files. Subagents read the overlay through `--add-dir` |
| The profile's path | From the brief | From the brief |
| The template warning, the OpenSpec stop | `crew.ps1`, the same script | The same script |
| The `agent` warning | Reads Claude Code's settings files | Not applicable: `agent` is a Claude Code setting. Codex becomes the PM through `AGENTS.md` or `AGENTS.override.md` |
| The user's own skills and roles | `~/.claude/skills`, `~/.claude/agents` | `~/.agents/skills`, `~/.codex/agents` |
| Private context | The role contract, built into each agent | The same contract |

## Risks / Trade-offs

- [The trial of `agent` cannot run with no window] → The user asks the question in a session of their own. The warning and its test do not wait for the trial.
- [A profile that is partly filled gets no warning] → The how-to step says to fill every section. The adoption of a repository compares the old rules with the profile.
- [A user-level skill or role can use a Crew name, and `crew check` does not see it] → The how-to gives the name rules. A check of the home folder is not built.
- [`crew check` reads a file in the home folder] → It reads one key of one file and writes nothing. The tests point the home variables at a temporary folder.
- [The new allowance for repository terms is read too widely] → The contract keeps the ban on details that the repository does not hold, with the test of decision 7 and a scenario for each side.
- [A team repository tracks agent files of its own] → Not covered. The roadmap records it as a known limit.
- [The roadmap has an open item that makes `crew overlay` write the repository's own base branch into the new profile. Such a profile no longer equals the template, and the warning of decision 3 would stay silent] → This change does not build that item. Task 5.1 adds to its roadmap line that the comparison must then leave the seeded value out.

# Spec Delta

## MODIFIED Requirements

### Requirement: Add-on problems

The check SHALL report an error for an add-on in the `addons` setting that neither the kit nor the project's add-on folder holds; for an `addon.md` whose front matter is missing a key, has an unknown key or has a `name` that is not its folder name; and for an add-on that is on whose `section` is not a heading of the profile. It SHALL take the names of Crew's add-ons from the kit's `addons/` folder.

#### Scenario: An add-on without its name key
- **WHEN** a project's `.agents/addons/notes/addon.md` has no `name` in its front matter
- **THEN** the check reports an error that names the missing key

#### Scenario: A wrong name in an overlay add-on
- **WHEN** a repository is in overlay mode and `<overlay>/addons/notes/addon.md` has the `name` `note` in its front matter
- **THEN** the check reports an error that names the file by its absolute path

### Requirement: Check in overlay mode

When the repository's Git configuration has `crew.overlay`, `crew check` SHALL read the profile from the overlay folder and the open changes from the overlay's store, and run the same checks on them. It SHALL report an error for each Crew file that the repository tracks (`.agents/profile.md`, `.claude/settings.local.json`, `AGENTS.override.md`, an `openspec/` folder), and a warning for a missing client file or a missing line in `.git/info/exclude`.

#### Scenario: A clean overlay
- **WHEN** a checkout was set up with `crew overlay` and the overlay's profile is filled and valid
- **THEN** the check reports no problem and exits with success

#### Scenario: A tracked Crew file
- **WHEN** a repository in overlay mode tracks `.agents/profile.md`
- **THEN** the check reports an error for that file

#### Scenario: A worktree that was not set up
- **WHEN** a worktree of a repository in overlay mode has no `.claude/settings.local.json`
- **THEN** the check reports a warning that says to run `crew overlay` in that worktree

## ADDED Requirements

### Requirement: Add-ons in overlay mode

In overlay mode, `crew check` SHALL take the project's add-ons from the `addons/` folder of the overlay, and SHALL apply the rules on names and front matter to them unchanged. It SHALL report an error when the checked checkout has an `.agents/addons/` folder, tracked or not, and the message SHALL say to move its add-ons to the overlay. Without an overlay, it SHALL take the project's add-ons from `.agents/addons/`.

#### Scenario: An add-on in the overlay
- **WHEN** the overlay's profile lists `notes` in `addons`, and `<overlay>/addons/notes/addon.md` has valid front matter
- **THEN** the check reports no problem for the add-on

#### Scenario: An add-on left in the checkout
- **WHEN** a checkout of a repository in overlay mode has `.agents/addons/notes/addon.md`
- **THEN** the check reports an error for `.agents/addons` that says to move the add-on to the overlay's `addons/` folder

#### Scenario: A Crew name in the overlay
- **WHEN** the overlay holds `addons/azure/addon.md`
- **THEN** the check reports an error for it, because `azure` is the name of a Crew add-on

#### Scenario: A repository without an overlay
- **WHEN** a repository with no `crew.overlay` has `.agents/addons/notes/addon.md` with valid front matter and lists `notes` in `addons`
- **THEN** the check reports no problem for the add-on

### Requirement: A profile that is still the template

`crew check` SHALL report a warning when the profile has the same text as the kit's profile template, with line endings and trailing spaces left out. The warning SHALL say to fill every section. The rule SHALL apply with and without an overlay.

#### Scenario: A new overlay
- **WHEN** `crew overlay` wrote the profile from the template and nobody changed it
- **THEN** the check reports a warning that says to fill the profile, and exits with success if there are no errors

#### Scenario: A profile with its own text
- **WHEN** the profile differs from the template in any section
- **THEN** the check reports no template warning

### Requirement: A settings file that sets agent

`crew check` SHALL report a warning when a Claude Code settings file that applies to the checked repository sets `agent` to a value that is not empty. It SHALL read `.claude/settings.local.json` and `.claude/settings.json` in the repository and then the user's `~/.claude/settings.json`, and the first file that has the key SHALL decide. The warning SHALL name the file and the agent, and SHALL say that the main session may then not be the PM.

#### Scenario: The user's settings name an agent
- **WHEN** `~/.claude/settings.json` has `"agent": "lead"` and neither settings file of the repository has the key
- **THEN** the check reports one warning that names that file and `lead`

#### Scenario: A local file with an empty value
- **WHEN** `.claude/settings.local.json` in the repository has `"agent": ""` and the user's file names an agent
- **THEN** the check reports no `agent` warning

#### Scenario: No file has the key
- **WHEN** none of the three files has the key `agent`
- **THEN** the check reports no `agent` warning

#### Scenario: A settings file that is not JSON
- **WHEN** one of the three files does not parse as a JSON object
- **THEN** the check goes on to the next file and does not stop

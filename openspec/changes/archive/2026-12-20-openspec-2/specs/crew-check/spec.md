## ADDED Requirements

### Requirement: Add-on problems

The check SHALL report an error for an add-on in the `addons` setting that neither the kit nor `.agents/addons/` holds; for an `addon.md` whose front matter is missing a key, has an unknown key or has a `name` that is not its folder name; and for an add-on that is on whose `section` is not a heading of the profile. It SHALL take the names of Crew's add-ons from the kit's `addons/` folder.

#### Scenario: An add-on without its name key
- **WHEN** a project's `.agents/addons/notes/addon.md` has no `name` in its front matter
- **THEN** the check reports an error that names the missing key

### Requirement: Review setting problems

The check SHALL report an error for a role in `review.groups` or `review.final` that is not QA, the code analyzer, the role of an add-on that is on, or a registered role; for a `review.final` that does not name `qa`; for a `review.fixRounds` that is not a whole number from 1 to 5; and for a `review` or `commits` value that is not one object.

#### Scenario: Fix rounds out of range
- **WHEN** a profile sets `review.fixRounds` to 6
- **THEN** the check reports an error that gives the allowed range


## MODIFIED Requirements

### Requirement: Kinds of problems

The check SHALL report these problems:
- an error for a project role, skill, template or add-on whose name a Crew one already uses, or that uses the `crew` prefix;
- an error for a role in the project's agent folders that the profile does not register;
- an error for a profile setting that Crew does not define;
- an error for a missing profile, or a profile without a required section;
- a warning when OpenSpec versions differ or skills are missing (see `openspec-versions`).

#### Scenario: Shadowed name
- **WHEN** a project has `.claude/agents/developer.md` or `.codex/agents/crew-qa.toml`
- **THEN** the check reports an error for that file

#### Scenario: Switchyard before the pilot
- **WHEN** the check runs on Switchyard as it is at commit `07aa7ec`
- **THEN** it reports Switchyard's own developer, QA and code-analyzer files, its three report and ledger templates, and the missing profile, which is expected until the pilot step

#### Scenario: An add-on that no folder holds
- **WHEN** the profile lists `"addons": ["nightly"]` and there is no `nightly` add-on in the kit or in `.agents/addons/`
- **THEN** the check reports an error that names `nightly`

#### Scenario: A reviewer that is off
- **WHEN** `review.final` names `bug-hunter` and `addons` does not list `bug-hunter`
- **THEN** the check reports an error that says to turn the add-on on or remove the role

#### Scenario: A new Crew add-on
- **WHEN** the kit gets a new folder under `addons/`
- **THEN** the check treats its name as a Crew add-on name with no change to the script

# Spec Delta

## ADDED Requirements

### Requirement: A slow suite has its own entry

The template's "Commands" section SHALL offer an optional "Slow suite" entry, apart from "Interface tests", for a suite that is too slow for each developer run. The entry SHALL give the command, the role that runs it, and the reason. The role SHALL be QA when the entry names none, and SHALL be a role that reviews the finished change.

#### Scenario: A project with a browser suite of ten minutes
- **WHEN** a project's full browser suite takes about ten minutes and its unit tests take seconds
- **THEN** the template tells the author to put the unit tests under "Interface tests" and the full browser suite under "Slow suite", with QA as the role that runs it

#### Scenario: A project with no slow suite
- **WHEN** a profile has no "Slow suite" entry
- **THEN** the profile is valid, and the developer runs every test of "Interface tests" when an interface changes

### Requirement: Test commands are headless

The template's "Commands" section SHALL ask for the headless form of each test command. It SHALL offer an optional "Visible checks" entry for a check that must open a visible window. The entry SHALL give the command, the reason that it cannot be headless, and the changes that need it.

#### Scenario: A browser suite with a headless option
- **WHEN** a project's browser tests can run with or without a visible browser
- **THEN** the template tells the author to write the headless command

#### Scenario: A smoke test of the real window
- **WHEN** a project has a smoke test that opens the app's real window
- **THEN** the author writes it under "Visible checks", for example for changes of the window, the startup or the packaging, and not under "Tests" or "Slow suite"

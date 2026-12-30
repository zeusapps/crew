# Spec Delta

## ADDED Requirements

### Requirement: The README states what a machine needs

The README SHALL state what a machine needs before the install: PowerShell 7 with an install command for Windows and one for macOS, Git, and OpenSpec at the version of the pin file with its install command. It SHALL say that Windows PowerShell 5.1 is not enough, and that the specialists run `pwsh` for the review identity script.

#### Scenario: A new Windows machine
- **WHEN** a user reads the README on a Windows machine that has only Windows PowerShell 5.1
- **THEN** the README tells them to install PowerShell 7 and gives the command, before any step that runs `pwsh`

#### Scenario: The OpenSpec version to install
- **WHEN** a reader looks for the OpenSpec version to install
- **THEN** the README names the pin file as the source of the version and gives the install command

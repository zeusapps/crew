# Proposal

## Why

Step 6 of the [roadmap](../../../docs/roadmap.md) built overlay mode. Its next part is the first trial in a team repository. A read of Crew against one team repository on 2026-12-30 found gaps that get in the way of that trial. Nobody ran Crew in that repository, so each gap comes from reading. Two of them were also shown with `crew check` on a scratch repository.

- A project add-on works only from `.agents/addons/` in the checkout. Overlay mode moves the profile and the store out of the checkout, but not the add-ons. Each worktree then needs its own hidden copy.
- The four specialist roles, the PM skill, the workflow and the how-to give the profile's path as `.agents/profile.md`. In overlay mode that path is wrong, and the brief gives another one.
- `crew overlay` writes the profile from the template. `crew check` accepts that profile with the example product still in it, and the how-to does not say to fill it.
- `crew overlay` stops when the installed OpenSpec is not the pinned version. The message does not say how to install the pinned one, and the README does not say what a machine needs.
- A Claude Code settings file can set `agent`, which makes another agent the main session. The PM output style may then not apply, or two sets of rules may load.
- The rule on private context forbids details about a team in every record. In a team repository the product belongs to the team, so a normal product term can look like a critical finding.

This change delivers the part of step 6, "Overlay mode", that comes before the trial.

## What Changes

- **Project add-ons in the overlay.** In overlay mode a project add-on is `<overlay>/addons/<name>/addon.md`. `crew check`, the workflow, the profile template and the how-to agree. An `.agents/addons/` folder in a checkout in overlay mode is an error, so that there is one place. A repository without an overlay behaves as before.
- **The profile's path comes from the brief.** The specialist roles name no fixed path. The text for the PM and the how-to name both places.
- **A warning for an unfilled profile.** `crew check` warns when the profile is still the template. The how-to tells the user to fill it after `crew overlay`.
- **The stop for another OpenSpec version says what to do.** `crew overlay` keeps the stop, and its message gives the command that installs the pinned version. A warning in place of the stop for a newer version was considered and is not built: see the design.
- **What a machine needs, in the README:** PowerShell 7, Git and the pinned OpenSpec, each with its install command.
- **A warning for the `agent` setting.** `crew check` warns when a settings file that applies to the repository sets `agent`. A trial shows what Claude Code does with `agent` and the PM output style together, and the how-to records the result.
- **Names that the repository already holds are not private context.** The role contract says what a record may hold in a team repository. Secrets, data about customers and personal remarks stay out.
- **The how-to for a team repository** says where a project's add-ons, the user's own skills and roles, the follow-up list and the roadmaps live in overlay mode.
- **The roadmap** records every item of the read, each with its change or its status, so that none is lost.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `addons`: a project's own add-ons are in the overlay in overlay mode.
- `crew-check`: add-ons in overlay mode, a warning for a profile that is still the template, and a warning for a settings file that sets `agent`.
- `overlay-mode`: the overlay folder holds the project's add-ons, the PM reads them there, and the stop for another OpenSpec version gives the install command.
- `roles`: records may hold names that the repository already holds, and the specialist roles take the profile's path from the brief.
- `distribution`: the README states what a machine needs.

## Non-goals

- A project skill for the pull request, standing approval for it, and comments on an open pull request. They are the change `pull-request-delivery`.
- A setting that lets the PM fix small suggestions. It is the change `suggestion-fixes`.
- A newer OpenSpec pin. A new version comes to Crew as its own change, by the upgrade steps.
- Rules of `crew check` for a team repository that tracks agent files of its own. The roadmap records this as a known limit.
- A way to copy the user's own skills and roles into each worktree. In overlay mode they live at the user level.
- New adoption steps for overlay mode. The trial comes first, and the roadmap records what to check in it.
- A review of another person's pull request.
- A port of the scripts to Windows PowerShell 5.1.
- The later steps of the roadmap: the trial itself, which is the rest of step 6, and the roll-out of step 7.

## Impact

- `scripts/crew.ps1`, `tests/Check.Tests.ps1` and `tests/Overlay.Tests.ps1`.
- `roles/workflow.md`, `roles/contract.md`, the four specialist roles, `skills/pm.shared.md`, `templates/profile.md`, and the generated copies in `plugin/` and `codex/`.
- `docs/how-to.md`, `README.md` and `docs/roadmap.md`.
- A repository in overlay mode that keeps add-ons in `.agents/addons/` gets a new error. No repository is in that state today.
- `crew check` reads one file outside the repository, the user's Claude Code settings. It still writes nothing.

# Spec Delta

## MODIFIED Requirements

### Requirement: An add-on is a folder of rules

An add-on SHALL be a folder named after the add-on, with a file `addon.md`. The file SHALL start with front matter that has `name` (the folder name), `description` and `readers` (the roles that read it), and MAY have `role` (a role that the add-on turns on) and `section` (a profile section that the add-on needs). The body SHALL hold the add-on's rules. Crew's add-ons SHALL be in the kit's `addons/` folder, and a project's own in `.agents/addons/`, or in `<overlay>/addons/` in overlay mode.

#### Scenario: A project writes its own add-on
- **WHEN** a project adds `.agents/addons/release-notes/addon.md` with valid front matter and lists `release-notes` in its `addons` setting
- **THEN** `crew check` reports no problem for it, and the PM gives its path to the roles that it names as readers

#### Scenario: A project add-on in overlay mode
- **WHEN** a repository in overlay mode has `<overlay>/addons/release-notes/addon.md` with valid front matter, and the overlay's profile lists `release-notes`
- **THEN** `crew check` reports no problem for it from the main checkout and from a new worktree, and neither holds a copy of the file

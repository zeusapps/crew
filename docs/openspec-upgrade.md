# Adopt a new OpenSpec version

Crew works with one OpenSpec version at a time. The pin is the file `openspec-version.txt` at the root of Crew's repository. It holds only the version. Today it is `2.4.1`.

`crew check <repository>` compares three versions: the installed OpenSpec CLI (`openspec --version`), the pin, and the state of the OpenSpec skills in the repository. A skill from OpenSpec 1.x has a `generatedBy` line, and `crew check` compares it with the pin. A skill from OpenSpec 2 has none, so `crew check` runs `openspec update --dry-run --json <repository>` once and warns when the result lists a change to a file in the repository. A planned change to a file in the home folder, such as OpenSpec's own config, does not count. If the dry run fails, the warning gives the CLI's message. If the update would delete a workflow skill, because the machine's OpenSpec profile lacks it, the warning names the profile setting and says to fix it before you run `openspec update`. It warns when versions differ or files are behind, and it says which one to update. It also warns when a workflow skill is missing (Crew's workflow uses explore, propose, apply, verify, archive and update) or when `openspec/config.yaml` lacks `skillsScope: project`.

OpenSpec 2 keeps the skills in `.agents/skills/`, and `.claude/skills/` holds a link or a copy of each. Crew keeps the skills in the project, not in the home folder. The core profile lacks verify, so Crew needs the `custom` profile with at least these six workflows (`openspec config profile`). Overlay mode does not depend on the machine's profile: `crew overlay` writes the store's skills with a private configuration that holds exactly these six workflows, and leaves the machine's configuration alone.

**No repository moves before Crew's pin moves.** This is also true for a new major version.

## Steps

1. **Read the release notes.** Read the notes of every release between the pin and the new version. Note changes to skills, commands, file layout and artifacts.
2. **Adopt the version in Crew first, as its own change.** Plan the upgrade as one OpenSpec change in Crew's repository. Do not mix it with other work.
3. **Update the CLI and run the OpenSpec update in Crew.** Update the OpenSpec CLI to the new version. Check it with `openspec --version`. Preview the result with `openspec update --dry-run --json <path>`, which writes nothing and lists the files an update would change. Then run `openspec update` in Crew's repository. It rewrites the OpenSpec instruction files, the skills and commands. `openspec update --force` rewrites them also when the tools look up to date.
4. **Examine the changed skills and commands.** Compare the files before and after. Look at the ones that Crew's workflow uses: explore, propose, apply, verify, archive and update. Note what changed in how they behave.
5. **Change Crew's rules where needed.** Edit the files in `roles/`, `templates/` and the skills of Crew where the new version needs it. Run the build and the tests.
6. **Move the pin.** Put the new version in `openspec-version.txt`. Run `crew check` on Crew's own repository. It must report no version warning.
7. **Update each repository.** For each repository that uses Crew, install the updated kit and run `openspec update` there. Make one commit for each repository. For a repository in overlay mode, run `crew overlay <checkout>` in each checkout instead: it refreshes the store and the skill copies, and there is nothing to commit. Then run `crew check <repository>`. It must be clean before you go to the next repository.

If a step fails, stop. Do not move the pin until steps 1 to 5 are done.

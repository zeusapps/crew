# Adopt a new OpenSpec version

Crew works with one OpenSpec version at a time. The pin is the file `openspec-version.txt` at the root of Crew's repository. It holds only the version. Today it is `1.13.1`.

`crew check <repository>` compares three versions: the installed OpenSpec CLI (`openspec --version`), the pin, and the version that generated each client's OpenSpec skills in the repository. It warns when they differ, and it says which one to update.

**No repository moves before Crew's pin moves.** This is also true for a new major version.

## Steps

1. **Read the release notes.** Read the notes of every release between the pin and the new version. Note changes to skills, commands, file layout and artifacts.
2. **Adopt the version in Crew first, as its own change.** Plan the upgrade as one OpenSpec change in Crew's repository. Do not mix it with other work.
3. **Update the CLI and run the OpenSpec update in Crew.** Update the OpenSpec CLI to the new version. Check it with `openspec --version`. Then run `openspec update` in Crew's repository. It rewrites the OpenSpec instruction files, the skills and commands. `openspec update --force` rewrites them also when the tools look up to date.
4. **Examine the changed skills and commands.** Compare the files before and after. Look at the ones that Crew's workflow uses: explore, propose, apply, verify, archive and update. Note what changed in how they behave.
5. **Change Crew's rules where needed.** Edit the files in `roles/`, `templates/` and the skills of Crew where the new version needs it. Run the build and the tests.
6. **Move the pin.** Put the new version in `openspec-version.txt`. Run `crew check` on Crew's own repository. It must report no version warning.
7. **Update each repository.** For each repository that uses Crew, install the updated kit and run `openspec update` there. Make one commit for each repository. Then run `crew check <repository>`. It must be clean before you go to the next repository.

If a step fails, stop. Do not move the pin until steps 1 to 5 are done.

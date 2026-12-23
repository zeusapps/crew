# Design

## Context

See proposal.md, "Why". The voice rules are in "Local extras" of `roles/pm.md`: one bullet for the voice, one for the names, one that forbids copies. The how-to has a short section "Local extras" with a one-line example of a voice file. The build copies `roles/pm.md` into the Claude Code output style and into the Codex role file, and `docs/how-to.md` into both kits.

## Goals / Non-Goals

**Goals:**

- One rule in the kit, so that every machine with a voice file gets exact images.
- Advice for the person who writes a voice file.

**Non-Goals:**

- A rule for what a voice sounds like. That stays free text of each machine.
- A script check or a test. No script can judge an image.

## Decisions

1. **The rule is a new bullet, "Images", in "Local extras" of `roles/pm.md`.** It follows the "Voice" bullet. It says: when the voice explains a thing with an image or a comparison, every detail of the image is true of the thing, and the cost or the limit of the thing is in the image; with no exact image, explain in plain words; at a gate, one such image may explain a choice that the user must weigh, and the approval question has no image. The alternative was a line in each machine's voice file. That works on one machine only, and a new voice file starts without it.
2. **The rule covers explanations only.** It applies when the PM tells the user what a thing is, how two things differ, or why something happened. Other flourishes of a voice stay free. A wider rule would make the kit decide the voice.
3. **The how-to gets advice, not a template.** "Local extras" of `docs/how-to.md` gets a short list for the writer of a voice file: give the voice a concrete world to take images from, because a list of adjectives gives generic images; say when the voice is silent, for example with bad news; do not repeat the kit's rule for exact images. A template file was the alternative. It would put a voice in the kit, which the capability forbids.
4. **The how-to shows one exact image, written for the kit.** The example is: a cache is a note of a phone number, faster than asking again and wrong when the number changes. It shows a cost inside the image. The developer does not read any file in `~/crew-extras/`, and no text of a machine's voice file goes into the kit.
5. **Both clients get the same text.** Claude Code reads the rule in the PM output style, `plugin/output-styles/pm.md`. Codex reads it in `codex/crew/roles/pm.md`. The build writes both from `roles/pm.md`. There is no difference between the clients.
6. **The roadmap gets one bullet under "Communication"** and one entry in the small changes. The PM writes both.

## Risks / Trade-offs

- [The PM cannot prove that an image is exact] → The rule gives a fallback, plain words, and the user sees each image in the chat. A wrong image is a visible mistake, not a hidden one.
- [An image at a gate can blur what the user approves] → Only one image, only for a choice to weigh, and never in the question. The rule for plain approval questions does not change.
- [One example in the how-to can make every image look like it] → The example is in the how-to, which the PM does not read at the start of a session. The rule in the role file has no example.

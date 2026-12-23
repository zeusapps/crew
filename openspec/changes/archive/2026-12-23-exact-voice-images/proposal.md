# Proposal

## Why

A voice can do more than decorate the PM's chat. When it explains a term with an image from everyday life, and each detail of the image is true of the term, the user understands the term in one line. Today nothing in the kit asks for this. A voice file may give an exact image, or a joke that only sounds like an explanation and teaches something wrong. A machine gets the good result only when its own voice file happens to ask for it.

This is a small change outside the numbered steps of the [roadmap](../../../docs/roadmap.md). It adds to the shared decision under "Communication" there.

## What Changes

- **An image that explains is exact.** When the PM speaks in a voice and explains a thing with an image or a comparison, every detail of the image is true of the thing. The cost or the limit of the thing is part of the image.
- **No exact image, no image.** When the PM finds no exact image, it explains in plain words.
- **One image at a gate.** When a gate holds a choice that the user must weigh, the PM may explain that one choice with an exact image before the question. The approval question stays in plain words, as today.
- **The how-to says how to write a voice file** that gives good explanations: a concrete world to take images from, and when the voice is silent. It says that the kit already asks for exact images, so a voice file does not repeat the rule.

The rule is in the PM role, so it applies on every machine that has a voice file, in Claude Code and in Codex. With no voice file, nothing changes: the PM uses plain words everywhere.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `local-extras`: a new requirement for an image that the voice uses to explain.

## Non-goals

- A voice in the kit. The kit still holds no voice and no text of a machine's voice file.
- A voice for specialists, or images in written records. Records stay in plain words.
- An automatic check. The rule needs a reader.
- A change to the files in `~/crew-extras/` of any machine.
- The later steps of the roadmap: the trial of overlay mode (step 6) and the adoption in WorkLog (step 7).

## Impact

- `roles/pm.md`, `docs/how-to.md`, the generated copies in `plugin/` and `codex/`, and `docs/roadmap.md`.
- A machine whose voice file asks for loose jokes in explanations gets exact images or plain words there. The kit's rule wins, as for every local extra.

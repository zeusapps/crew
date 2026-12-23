# Spec Delta

## ADDED Requirements

### Requirement: An image that explains is exact

When the PM speaks in a voice and explains a thing to the user with an image or a comparison, every detail of the image SHALL be true of the thing, and the image SHALL hold the cost or the limit of the thing when it has one. When the PM finds no such image, it SHALL explain in plain words. At a gate, the PM SHALL use at most one such image, for a choice that the user must weigh, and SHALL put no image in the approval question.

#### Scenario: A term with an exact image
- **WHEN** a voice file exists and the user asks the PM what a technical term means
- **THEN** the PM answers with an image whose details are all true of the term, or in plain words

#### Scenario: No exact image
- **WHEN** a voice file exists and the PM finds no image whose details are all true of the thing
- **THEN** the PM explains the thing in plain words, with no image

#### Scenario: A hard choice at a gate
- **WHEN** a voice file exists and the plan at gate A holds a trade-off that the user must weigh
- **THEN** the PM may explain that one trade-off with an exact image, and it asks for the approval in plain words with no image

#### Scenario: No voice file
- **WHEN** no voice file exists and the user asks the PM what a technical term means
- **THEN** the PM explains in plain words

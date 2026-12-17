---
name: quiz
description: Run a spaced-repetition quiz from learning/cards.md (Leitner boxes). Asks due cards one at a time, grades, reschedules, and adds application questions.
argument-hint: "[count | module e.g. m3]"
disable-model-invocation: true
---

# /quiz: spaced-repetition review

Arguments: `$ARGUMENTS`. A number limits how many cards to ask. A module id such as `m3` filters cards to that module. With no argument, ask every card that is due.

1. Parse `learning/cards.md`. Each card is a `### id` block with `Q:`, `A:`, `module:`, `box:` and `due:`. Select the cards whose `due` is today or earlier, filtered by the arguments. Ask the cards in the lowest boxes first.
   If no cards are due, say so and offer to quiz on cards that are not yet due, or on the current module.
2. Ask **one question at a time**:
   - Show only the `Q`. Never show the `A` before the user answers.
   - Wait for the user's answer.
   - Grade it generously on meaning, not on wording.
   - Then give the reference answer plus one sentence that ties the answer back to code or to a doc page.
3. Update the card:
   - **Correct:** increase `box` by 1, up to a maximum of 5.
   - **Wrong or partial:** set `box: 1`.
   - Set `due` to today plus the interval for the new box: box 1 = 1 day, box 2 = 3 days, box 3 = 7 days, box 4 = 14 days, box 5 = 30 days.
4. After every 3–4 recall cards, ask one **fresh application question** about the same concepts. It should be a scenario, such as "Alice wants to… what goes wrong if…", or a small Daml snippet: "what does this do / why won't this compile?" Don't store it, unless the user gets it wrong. If they do, add it as a new box-1 card.
5. At the end:
   - Print a score and which concepts were weak.
   - Update the `**Last quiz:**` line in the you-are-here block of `learning/PROGRESS.md`.
   - If every card for a module is now in box 3 or higher, mark that module `Quizzed: ☑`.

---
name: explain-review
description: Feynman-style check. Reviews the user's own-words explanation of a module (learning/explain/) against the Canton docs and appends gaps and misconceptions.
argument-hint: "<module e.g. m1>"
disable-model-invocation: true
---

# /explain-review: explain it back

Arguments: `$ARGUMENTS`. This is a module id, such as `m1` or `m3`. If it's empty, use the current module from the PROGRESS.md you-are-here block.

1. Look for `learning/explain/<module>-*.md`.
   - **If it's missing:** create it with the four prompts from `learning/explain/README.md` as headings, and leave them blank. Ask the user to write the answers **from memory, without the docs**, then run `/explain-review` again. Stop here. Don't write the explanation for them.
2. If it exists, read it, then fetch that module's doc pages. Their URLs are in `learning/PROGRESS.md`.
3. Append a section to the file:
   ```
   ## Review (YYYY-MM-DD)
   **Solid:** ...
   **Gaps:** concepts from the module that are missing, each with a doc link
   **Misconceptions:** statements that are wrong or imprecise, with a correction and doc link
   **Go deeper:** one question to think about
   ```
   Be specific and kind. Don't rewrite the user's text.
4. For each misconception, and for the most important gaps, add a box-1 card to `learning/cards.md`, due tomorrow.
5. Mark the module `Explained: ☑` in PROGRESS.md, but only if the write-up covers the module's key ideas with no major misconceptions. Otherwise, tell the user what to revise.

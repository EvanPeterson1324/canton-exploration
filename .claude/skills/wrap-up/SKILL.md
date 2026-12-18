---
name: wrap-up
description: End a learning session. Logs a journal entry, updates PROGRESS.md, writes new spaced-repetition cards and glossary terms, and suggests a commit.
disable-model-invocation: true
---

# /wrap-up: end a learning session

1. **Gather facts.** Look at:
   - this conversation;
   - `git diff --stat` and `git log` since the last journal entry's date;
   - any apps or exercises the user touched.
2. **Ask the user** (one message, short):
   - "What clicked today?"
   - "What's still fuzzy or confusing?"
   - "Anything you want to do first next time?"

   Wait for their answers. Their own words matter for retention, so don't answer for them.
3. **Update `learning/JOURNAL.md`.** Prepend a new `## YYYY-MM-DD: <topic>` entry with **Did / Learned / Stuck on / Next**. Keep it to about 8 lines, and use the user's phrasing where you can.
4. **Update `learning/PROGRESS.md`.**
   - Check the pages the user actually read or worked through. Ask if you're unsure.
   - Add `→ [exercise](...)` and `→ [app](...)` links next to the relevant pages.
   - Rewrite the you-are-here block: module, page and URL, working-in, a *concrete* next action, the last-session date and the last-quiz date.
   - If a capstone has just unlocked, say so.
5. **Write 2–5 new cards** in `learning/cards.md`, in the exact card format, for concepts *covered this session*:
   - Prefer "why" and "what happens if" questions over definitions.
   - Turn anything the user said was fuzzy into a card.
   - New cards start at `box: 1` with `due:` set to tomorrow.
   - Show the user the questions, and adjust them if they ask.
6. **Glossary.** Propose up to 3 new terms for `learning/GLOSSARY.md`. Ask the user to phrase the definitions themselves, or offer a draft for them to edit.
7. **Commit.** Suggest a conventional commit message, for example `docs(learning): wrap up m3 choices session`. Offer to commit. If the user agrees, commit on a feature branch (never directly on `main`), merge it into `main`, push `main`, and delete the branch. Don't open a PR (see the Git section of `CLAUDE.md`).

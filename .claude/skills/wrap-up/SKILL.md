---
name: wrap-up
description: End a learning session. Logs a journal entry, updates PROGRESS.md, writes new spaced-repetition cards and glossary terms, and suggests a commit.
disable-model-invocation: true
---

# /wrap-up: end a learning session

## Closing a break

For both direct /wrap-up and recovery from /study, run `bash scripts/study-state.sh` or use the journal rule in the study skill. With no draft, follow the normal steps below. For `check`, resolve the ambiguity first. For either `resume` or `wrap-up`, apply these changes to the steps below:

- Use the marked entry's date and topic. Recover the session from its notes, related exercise files, existing cards, progress and Git history for that date. Incorporate any later work from that session. Keep today's unrelated work separate.
- Summarize the saved learnings and open question in two lines. Ask for corrections or missing reflections in one short message, using the saved date instead of “today” for a late return. Let the learner accept the summary as-is. Wait for their reply before writing. Never assume an unanswered question was mastered.
- Finalize the draft in place instead of prepending another entry. Preserve its original date, the last quiz and any more recent progress. Carry the unanswered question and next action forward unless the learner changes them.
- Count existing cards for the session toward the target. Compare concepts and IDs before adding cards, preserve existing schedules, and skip duplicates on retries. Schedule any new cards for the day after the original session, even if already due.
- Keep ` (pause)` until all learning updates are saved. Remove it last, verify the script returns `start`, then offer the commit as usual. When called by /study, return to that workflow after completion. Do not run /study recursively.

## Normal steps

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

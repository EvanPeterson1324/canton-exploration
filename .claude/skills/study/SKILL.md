---
name: study
description: Start or resume a learning session. Briefs the user on where they are in the Canton docs curriculum, their next action, and quiz cards due, then offers a warm-up.
disable-model-invocation: true
---

# /study: start a learning session

The goal is to get the user back into flow in under a minute. Be brief.

1. Read these sources. Don't scan the rest of the repo.
   - the `<!-- you-are-here -->` block of `learning/PROGRESS.md`;
   - the most recent entry in `learning/JOURNAL.md`;
   - the output of `git log --oneline -5` and `git status --short`;
   - the cards in `learning/cards.md` whose `due:` is today or earlier. Count them by module.
2. If the "Working in" field names an app or exercise, read its `NOTES.md` or `README.md`, so you know where the user stopped.
3. Print a briefing of at most about 12 lines:
   - **Where you are:** the module and page, with a clickable doc URL.
   - **Last time:** one line from the journal, including any open questions.
   - **Next action:** what PROGRESS.md says. If that's stale (for example, the page is already checked off), say so and suggest the next unchecked page.
   - **Reviews:** N cards due. Note whether the module's explain-back is missing, and whether a capstone has just unlocked.
   - **Uncommitted work**, if `git status` shows any.
4. If any cards are due, offer a quick warm-up ("Warm up with 3 due cards first?"). If the user says yes, follow `.claude/skills/quiz/SKILL.md` for 3 cards.
5. Then ask what they want to focus on. Remind them that tutor mode is on: they can say "just show me" to switch to pair mode.

Don't update any files in this command. `/wrap-up` and `/quiz` do that.

---
name: break
description: Pause a Canton study session and save enough context to resume later, including from a fresh chat.
disable-model-invocation: true
---

# /break

Keep this short. The learner is leaving. Do not quiz, ask for a reflection, close the session or mark a page complete.

1. From the repo root run `bash scripts/study-state.sh`. Use the date in America/New_York throughout. Read the progress block, the open journal entry if any, this conversation and relevant exercise notes. If the script is unavailable, use the journal rule in the study skill.
2. For `start`, prepend a draft above the first session in `learning/JOURNAL.md`. For `resume`, update that draft in place, preserving earlier work and replacing stale next steps. If there is no new work, leave it alone. Never overwrite a previous date's unfinished entry. For `wrap-up` or `check`, preserve the draft and flag the pending session for /study.
3. Use this exact heading suffix as the pending wrap-up marker. Replace placeholders with concrete details. Record only what was covered, distinguishing a learner's own explanation from a topic merely introduced.

   ```markdown
   ## YYYY-MM-DD: Topic (pause)
   - **Did:** Pages, exercises, quiz results and any cards already scheduled.
   - **Learned:** What the learner demonstrated, in their words where possible.
   - **Stuck on:** Uncertainties and unfinished topics.
   - **Next:** Exact first step, with the relevant link, file or example.
   - **Unanswered question:** Preserve the prompt and necessary context without its answer.
   ```

4. Update the existing you-are-here block of `learning/PROGRESS.md` to match. Preserve the last quiz, checklist and review dates. Keep the last session date and the concrete next action on their own field lines. Do not change cards, glossary or exercise files.
5. Verify the script returns `resume YYYY-MM-DD` for today's draft. Follow the repo Git workflow for saving only the checkpoint changes. If only saved locally, say so. Confirm the restart point in one sentence and stop.

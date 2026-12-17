---
name: exercise
description: Create a practice exercise for the current Canton docs page (stubbed Daml + failing tests), or check the user's solution to an existing one.
argument-hint: "[new [topic] | check <exercise-name>]"
disable-model-invocation: true
---

# /exercise: practice with failing tests

Arguments: `$ARGUMENTS`.

## Mode A: create (the default, or `new [topic]`)
1. Find the current page in the you-are-here block of `learning/PROGRESS.md`, or use the topic given.
2. **Fetch the doc page**, and stay within what it teaches. Use the URL in PROGRESS.md, or search `https://docs.canton.network/.well-known/search?q=<query>`. Don't test concepts from later pages.
3. Pick a name: `m<module>-<slug>`, for example `m3-choices-transfer`. Daml package names require every dash-separated part to start with a letter, so don't use numeric parts like `05`.
4. Scaffold it with `make exercise NAME=<name>`. Then replace the placeholder content:
   - `daml/Exercise.daml`: the types and template skeletons the user needs. Mark every part they must write with `error "TODO: <what>"`. If a template must be filled in, give its `with` fields and leave the parts they must write as TODO comments. Make sure the package **compiles** first.
   - `daml/Tests.daml`: 2–4 Daml Script tests that define "done". Include at least one `submitMustFail` or authorization test where relevant.
   - `README.md`: the task in a few sentences, the doc link, the concepts, and 3 progressive hints inside `<details>` blocks.
5. Verify:
   - `make build` succeeds;
   - `make check EX=<name>` **fails** because of the TODOs.

   Then add `→ [exercise](../exercises/<name>)` next to the page in PROGRESS.md.
6. Tell the user the task in one paragraph and how to run the check. **Don't solve it.** Even in pair mode, only give a hint when they ask for one.

## Mode B: check (`check <name>`, or when the user says they're done)
1. Run `make check EX=<name>` and report the real result.
2. If it fails, explain *what* the failure means. Give the next hint level rather than the fix.
3. If it passes, review the code for idiomatic Daml:
   - authorization (signatory and controller choices);
   - consuming versus nonconsuming choices;
   - naming;
   - anything that passes the tests but would be wrong on a real ledger.
4. Ask the user to fill in the "My reflection" section of the exercise's README. Offer 1–2 new cards for anything they struggled with.

Never write or commit a full solution unless the user explicitly asks for the answer. If they do, explain it line by line.

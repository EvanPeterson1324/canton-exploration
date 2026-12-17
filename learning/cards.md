# Quiz cards (spaced repetition)

`/quiz` uses this file. Each card is a block in this exact format:

```
### <short-id>
Q: question
A: answer
module: m3
box: 1
due: YYYY-MM-DD
```

**Leitner rules:**
- A correct answer moves the card up one box, and `due` becomes today plus that box's interval.
- A miss sends the card back to box 1, due tomorrow.
- The intervals are: box 1 = 1 day, box 2 = 3 days, box 3 = 7 days, box 4 = 14 days, box 5 = 30 days.
- A card in box 5 that you answer correctly stays in box 5.

---

### tooling-dpm-test
Q: What does `dpm test` run, and where does it run it?
A: Every top-level `Script ()` value in the package. They run on the in-memory IDE ledger, not on a live Canton node.
module: tooling
box: 1
due: 2026-12-18

### tooling-dar
Q: What does `dpm build` produce, and where does it put it?
A: A `.dar` file (Daml Archive: the compiled package and its dependencies), in `.daml/dist/<name>-<version>.dar`.
module: tooling
box: 1
due: 2026-12-18

### tooling-multi-package
Q: What is `multi-package.yaml` for?
A: It lists every package directory in the repo, so `dpm build --all` builds them all in dependency order and the IDE sees them all.
module: tooling
box: 1
due: 2026-12-18

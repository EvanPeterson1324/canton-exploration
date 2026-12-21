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
due: 2026-12-22

### tooling-dar
Q: What does `dpm build` produce, and where does it put it?
A: A `.dar` file (Daml Archive: the compiled package and its dependencies), in `.daml/dist/<name>-<version>.dar`.
module: tooling
box: 1
due: 2026-12-19

### tooling-multi-package
Q: What is `multi-package.yaml` for?
A: It lists every package directory in the repo, so `dpm build --all` builds them all in dependency order and the IDE sees them all.
module: tooling
box: 1
due: 2026-12-19

### tooling-multi-package-broken
Q: A package listed in `multi-package.yaml` has a broken `daml.yaml`. What happens when you run `dpm build --all`? What if it isn't listed?
A: If it's listed, the whole `--all` build fails, so even healthy packages like `hello-asset` don't build. If it isn't listed, dpm never looks at it: it's silently skipped and the rest build fine.
module: tooling
box: 1
due: 2026-12-19

### tooling-build-order
Q: Package `b` lists `a`'s DAR in its `daml.yaml` dependencies, but `multi-package.yaml` lists `b` before `a`. Which does `dpm build --all` build first, and why?
A: `a`. dpm sorts packages by their `daml.yaml` dependencies, so the list order doesn't matter. `b` can't compile until `a`'s DAR exists.
module: tooling
box: 1
due: 2026-12-19

### tooling-template-vs-package
Q: What's the difference between a Daml template, a package and a DAR?
A: A template is one contract type defined in a `.daml` module. A package is the whole project (`daml.yaml` plus its modules), and it can hold many templates. A DAR is the compiled package.
module: tooling
box: 1
due: 2026-12-19

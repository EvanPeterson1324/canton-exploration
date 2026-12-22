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
due: 2026-12-23

### tooling-multi-package
Q: What is `multi-package.yaml` for?
A: It lists every package directory in the repo, so `dpm build --all` builds them all in dependency order and the IDE sees them all.
module: tooling
box: 2
due: 2026-12-25

### tooling-multi-package-broken
Q: A package listed in `multi-package.yaml` has a broken `daml.yaml`. What happens when you run `dpm build --all`? What if it isn't listed?
A: If it's listed, the whole `--all` build fails, so even healthy packages like `hello-asset` don't build. If it isn't listed, dpm never looks at it: it's silently skipped and the rest build fine.
module: tooling
box: 2
due: 2026-12-25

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

### m1-validator-confirm
Q: Bob submits a transaction from his validator that archives a contract where Alice is a signatory. Does Alice's validator see it? What about Charlie's validator, which hosts only Charlie, who isn't involved?
A: Alice's validator receives the views Alice is part of and validates them (re-runs the logic, checks authorization and that the inputs are still active). Charlie's validator never sees the transaction at all.
module: m1
box: 1
due: 2026-12-22

### m1-visibility-who-decides
Q: Who decides which parties can see a contract: the validator that hosts them, or something else?
A: The Daml contract does, through its signatories and observers. The validator only stores and serves what its hosted parties are entitled to see.
module: m1
box: 1
due: 2026-12-22

### m1-synchronizer-role
Q: What does the synchronizer do in a transaction, and what can't it do?
A: It orders and delivers messages between validators, like a post office. It can't read the contents, it stores no contract data, and it doesn't validate business logic.
module: m1
box: 1
due: 2026-12-22

### tooling-unchanged-skip
Q: You run `dpm build --all` and a package you depend on isn't mentioned in the "Building" lines. Why, and how do you force it to rebuild?
A: Its DAR is already up to date, so dpm skips it ("is unchanged"). Delete that package's `.daml/` folder to force a rebuild.
module: tooling
box: 1
due: 2026-12-22

### tooling-stale-dar
Q: You remove `dep-base` from `multi-package.yaml`, edit its Daml source, and leave its old DAR on disk. After deleting only `dep-user/.daml`, you run `dpm build --all` and it succeeds. Which version of `dep-base` did `dep-user` compile against, and how would you make sure it picks up the edits?
A: It used the old DAR at the path in `dep-user/daml.yaml`. The build could succeed because that file still existed and was compatible. Re-add `dep-base` to `multi-package.yaml` and run `dpm build --all` so DPM can rebuild it before `dep-user`. Alternatively, rebuild `dep-base` separately at the referenced path first.
module: tooling
box: 1
due: 2026-12-25

### m1-shared-host
Q: Validator A hosts Maya and Leo. Validator B hosts Noor and Sam. Maya lends Leo $300. Only Maya and Leo are stakeholders, and there is no other disclosure. Which parties and which validators can read the loan amount?
A: Maya and Leo can both read $300. Validator A sees the loan because it hosts them. Neither Noor nor Sam can see it, and Validator B receives no loan details.
module: m1
box: 1
due: 2026-12-25

### m1-separate-loans
Q: Validator A hosts Alice and Bob. Validator B hosts Charlie and John. Alice lends Charlie $100, then lends Bob $200 in a separate transaction. Only the lender and borrower see each loan as parties. Which amounts can each party and each validator see? Could Charlie work out Alice’s total lending from his view alone?
A: Alice sees both amounts, Bob sees only $200, Charlie sees only $100, and John sees neither. A sees both loans through Alice. B sees only the $100 loan through Charlie. Charlie cannot infer Alice’s total lending from his loan.
module: m1
box: 1
due: 2026-12-25

### m1-auditor-visibility
Q: A hosts Priya, B hosts Omar, and C hosts auditor Jo and unrelated party Kai. Priya and Omar sign a trade contract naming Jo as an observer. Omar also has a separate inventory contract visible only to him. With no other disclosures, which parties and validators see the trade price? Who sees the inventory quantity?
A: Priya, Omar and Jo see the trade price, so A, B and C all receive it. Kai gains no access by sharing C with Jo. Only Omar and his validator B see the inventory quantity. Observing the trade gives Jo no access to the separate inventory contract.
module: m1
box: 1
due: 2026-12-25

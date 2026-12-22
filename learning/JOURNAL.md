# Learning journal

Newest entry first. `/wrap-up` adds an entry at the end of each session. Keep entries short.

## 2026-12-22: M1 visibility and Daml roles (pause)
- **Did:** Three tooling cards and a stale DAR scenario. Compared party and validator visibility, then discussed signatories, observers, controllers and loan proposals.
- **Learned:** Alice can see both loans she made, but Bob and Charlie each see only their own loan. Sharing a validator does not give parties access to each other's contracts. An unchecked requestedAmount in Accept can let the borrower change the terms of the resulting loan.
- **Stuck on:** “I didn't really go through the propagating authorization part.” Does the new contract use earlier signatures implicitly when its lender and borrower fields are assigned?
- **Next:** Start with the original example. Alice is the sole signatory of LoanProposal and Charlie controls Accept. The resulting Loan requires lender and borrower as signatories. Trace the ordinary case first.
- **Unanswered question:** Charlie exercises Accept, but the code sets lender = Alice and borrower = Bob. Bob has not participated. Can the Loan be created? Why?

## 2026-12-21: Validators Q&A and two-package dependency example
- **Did:** Quiz card 1 of 6, then a long Q&A on validators, and steps 1–4 of a two-package dependency example (`apps/dep-base`, `apps/dep-user`).
- **Learned:**
  - "I have a better understanding of the build process, got my clarity on validators and started my first work in 'code' even though it was tooling."
  - `--all` reads every listed `daml.yaml` first, then builds in `data-dependencies` order. One broken `daml.yaml` means nothing builds.
  - A validator hosts parties and stores their contracts. It only sees and checks transactions involving those parties. The contract's signatories and observers decide visibility, not the validator. The synchronizer only orders and delivers messages.
- **Stuck on / questions:** "Still fuzzy on some of the specifics of the Canton network itself." M1 should cover this.
- **Next:** Read the M1 pages (Understanding Canton → Mental Models → Development Stack), do an M1 exercise on them, then quizzes.

## 2026-12-18: Tooling review quiz
- **Did:** Warm-up quiz on 3 tooling cards plus one scenario. Turned off prompt suggestions for this repo (they spoiled the answers). Added an IDE-ledger note to `templates/blank/daml/Main.daml`.
- **Learned:**
  - `dpm test` runs every top-level `Script ()` on an in-memory IDE ledger, not a Canton node.
  - `dpm build` writes the DAR to the hidden `.daml/dist/<name>-<version>.dar`.
  - `multi-package.yaml` lists which packages `--all` builds. The order comes from each package's dependencies, not from the list. One broken listed `daml.yaml` breaks `--all` for every package.
  - A Daml *template* is a contract type inside a package, not a project. This repo's `templates/` folder holds scaffolds, which is a different thing.
- **Stuck on / questions:** "Not much is fully solidified today." Still fuzzy on how dependencies are compiled and in what order. I want to see it through an example exercise.
- **Next:** Quiz first, then reinforce misses with examples (start with a two-package dependency example), then start M1 Understanding Canton.

## 2026-12-17: Repo and toolchain setup
- **Did:**
  - Installed Temurin JDK 17 and dpm (SDK 3.7.7).
  - Scaffolded this repo: `apps/`, `make new/build/test`, and the learning system.
  - `hello-asset` builds, and its test passes.
- **Learned:**
  - `dpm` is the Daml package manager. It replaced the old `daml` assistant.
  - Each app is a Daml package: a `daml.yaml` file plus a `daml/` folder.
  - `dpm build` produces a `.dar` file.
- **Stuck on / questions:**
  - Why does depending on `daml-script` in a package with templates cause a warning? (Answer: it would be uploaded to the ledger with your package. Revisit in M3 Building and Packaging.)
- **Next:** Start M1, [Understanding Canton](https://docs.canton.network/appdev/modules/m1-understanding-canton.md).

# Learning journal

Newest entry first. `/wrap-up` adds an entry at the end of each session. Keep entries short.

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

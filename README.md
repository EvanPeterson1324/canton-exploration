# canton-exploration

My playground for learning Daml and Canton from the [Canton docs](https://docs.canton.network).
It is a collection of small apps and exercises, not one product, plus a system for tracking
and reinforcing what I learn.

## ▶️ Start here (every session)

```bash
cd ~/workstation/node-projects/canton-exploration
make where          # where am I? current page, next action, quiz cards due, last session
claude              # then type: /study
```

| When | Command (in Claude) | What it does |
|------|---------------------|--------------|
| Start or resume | `/study` | Resumes a break, handles a missed wrap-up or starts a fresh session |
| Taking a break | `/break` | Saves your learning notes, open question and next step without ending the session |
| While reading a page | `/exercise` | Creates a practice exercise for that page (failing tests to make pass) |
| Finished an exercise | `/exercise check <name>` | Runs your tests, then reviews your Daml |
| A few times a week | `/quiz` | Spaced-repetition review of cards from past sessions |
| End of a module | `/explain-review m1` | You explain the module in your own words, and Claude finds gaps |
| End of session | `/wrap-up` | Logs the session, updates progress, writes new quiz cards |

Use `/break` when you plan to return later. Run `/study` the same day to continue where you stopped. Another break updates the same journal entry. If you return on a later date, even after several days, `/study` first asks you to confirm or correct the saved notes and completes the missed `/wrap-up`. Dates use America/New_York. Running `/wrap-up` yourself closes the entry immediately after the reflection. Nothing runs in the background.

Claude acts as a **tutor**: it gives hints and asks questions instead of handing over answers.
Say **"just show me"** to switch it to pair-programming mode for the rest of the session.

**Where I am right now:** see the top of [learning/PROGRESS.md](learning/PROGRESS.md) (or run `make where`).

## 📚 Docs map

| | |
|---|---|
| Full curriculum, checked off as I go | [learning/PROGRESS.md](learning/PROGRESS.md) |
| M1 Understanding Canton | https://docs.canton.network/appdev/modules/m1-understanding-canton.md |
| M2 Canton for blockchain devs *(optional)* | https://docs.canton.network/appdev/modules/m2-canton-for-ethereum-devs.md |
| M3 Daml smart contracts | https://docs.canton.network/appdev/modules/m3-dev-environment.md |
| M4 Full-stack apps | https://docs.canton.network/appdev/modules/m4-building-apps-intro.md |
| M5 Testing & deployment | https://docs.canton.network/appdev/modules/m5-testing-strategies.md |
| M6 Smart contract upgrades | https://docs.canton.network/appdev/modules/m6-overview.md |
| M7 Production best practices | https://docs.canton.network/appdev/modules/m7-security.md |
| QuickStart (LocalNet demo app) | https://docs.canton.network/appdev/quickstart/index.md |
| Daml language reference | https://docs.canton.network/appdev/reference/daml-language-reference.md |
| Troubleshooting cheat sheet | https://docs.canton.network/appdev/troubleshooting.md |
| Official glossary | https://docs.canton.network/overview/understand/glossary.md |
| dpm CLI | https://docs.canton.network/sdks-tools/cli-tools/dpm.md |
| Docs index (for search) | https://docs.canton.network/llms.txt · search: `https://docs.canton.network/.well-known/search?q=...` |

## 🗂 My learning files

| File | Purpose |
|------|---------|
| [learning/PROGRESS.md](learning/PROGRESS.md) | "You are here" block, plus the M1–M7 checklist with doc links |
| [learning/JOURNAL.md](learning/JOURNAL.md) | One short entry per session: did, learned, stuck on, next |
| [learning/cards.md](learning/cards.md) | Spaced-repetition quiz cards (Leitner boxes 1–5: 1, 3, 7, 14, 30 days) |
| [learning/GLOSSARY.md](learning/GLOSSARY.md) | Terms in my own words, linked to code that shows them |
| [learning/explain/](learning/explain/) | Explain-it-back write-ups per module, with Claude's review |
| [learning/CAPSTONES.md](learning/CAPSTONES.md) | Open-ended projects that unlock at milestones |

## Setup (one time, already done on this machine)

Requirements: **dpm** (the Daml package manager) and **JDK 17+**.

```bash
brew install --cask temurin@17
curl https://get.digitalasset.com/install/install.sh | sh
# in ~/.zshrc:
export JAVA_HOME="$(/usr/libexec/java_home -v 17)"
export PATH="$HOME/.dpm/bin:$PATH"

make doctor   # verify
```

Optional: VS Code (`make studio` opens it with the Daml extension), and Docker for LocalNet.

## Commands

```bash
make where                                                   # progress snapshot
make new NAME=token-basics                                   # blank app from templates/blank
make new NAME=intro-choices TEMPLATE=daml-intro-choices      # app from a docs example (dpm template)
make exercise NAME=m3-choices-transfer                       # blank exercise (usually via /exercise)

make test APP=token-basics    # run one app's Daml Script tests
make check EX=m3-choices-transfer   # run one exercise's tests
make build APP=token-basics   # build its DAR into apps/token-basics/.daml/dist/
make test                     # test every app (exercises excluded)
make build                    # dpm build --all (apps + exercises)
make list                     # list apps and exercises
make help                     # all targets
```

## Layout

```
apps/<name>/            one Daml package per idea or capstone
  daml.yaml             package config (name, sdk-version, dependencies)
  daml/                 .daml source and Daml Script tests
  NOTES.md              what I learned: goal, concepts, gotchas
exercises/<name>/       practice: stubbed Daml + failing tests + hints
learning/               progress, journal, quiz cards, glossary, explain-backs, capstones
templates/              what `make new` / `make exercise` copy
scripts/                new-app, new-exercise, status, doctor, for-each-app
.claude/skills/         /study, /break, /wrap-up, /quiz, /exercise, /explain-review
multi-package.yaml      lists every package, so `dpm build --all` and the IDE see them all
```

## Conventions

- Package names (apps and exercises) are lowercase kebab-case, and **every dash-separated part must
  start with a letter**. That's a Daml rule. `m3-choices` and `capstone1-iou` are valid; `m3-05-choices` isn't.
- Write tests as top-level `Script ()` values. `dpm test` runs them on the in-memory IDE ledger.
- Blank apps keep tests in the same package as the templates. Because of that, they depend on
  `daml-script`, and the `-Wno-template-interface-depends-on-daml-script` build option hides
  the compiler's warning about it. On a real ledger this setup would upload `daml-script`
  along with your package. When an app is headed for a real ledger, split it into two
  packages: a `contracts` package and a `tests` package that depends on `contracts`.
- Record what you learn in the app's `NOTES.md`.
- When one app builds on another, add the other app's DAR to `dependencies` in `daml.yaml`,
  for example `../other-app/.daml/dist/other-app-0.0.1.dar`.
- Deleting an app or exercise: remove its folder and its line in `multi-package.yaml`.
- Git: use conventional commits, with the app as the scope where it fits (`feat(capstone1-iou): ...`,
  `docs(learning): ...`). Work on feature branches.

## Running against a ledger

- `make sandbox` runs `dpm sandbox`, a single-participant in-memory Canton. Use it for fast iteration.
- For multi-validator flows with wallets and Canton Coin, use LocalNet from
  [cn-quickstart](https://github.com/digital-asset/cn-quickstart). See the
  [LocalNet docs](https://docs.canton.network/sdks-tools/development-tools/localnet.md).
- `.env.example` has the LocalNet ports. Copy it to `.env`, which git ignores.

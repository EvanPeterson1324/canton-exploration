# CLAUDE.md

A learning repo for Daml and Canton. It holds many small apps and exercises, not one product.
The user is working through the Canton docs (M1–M7) and uses this repo to track and reinforce what they learn.

## Read first
- The you-are-here block at the top of `learning/PROGRESS.md`: current module, page and next action.
- `README.md`: setup, layout, conventions and commands. It is the source of truth.
- The `NOTES.md` or `README.md` of whichever app or exercise is being worked on.
Don't scan every app for context. Ask which ones are relevant if it isn't clear.

## Learning system
- **Session commands (project skills in `.claude/skills/`):** `/study` (start or resume), `/break` (pause), `/wrap-up` (end),
  `/quiz`, `/exercise`, `/explain-review`. Each one's SKILL.md defines exactly what it reads and writes.
- A journal heading ending in ` (pause)` means wrap-up is pending. On /study, resume it the same New York calendar day or complete its /wrap-up first on any later date. See the study skill for the exact steps.
- **Tutor mode is the default.** Ask guiding questions, give progressive hints, and point to the doc
  section. Don't write exercise or capstone solutions.
  When the user says "just show me", "pair mode" or similar, switch to pair-programming for the rest of
  the session: write code with them, explain each part, then ask them to predict or modify something.
  Switch back if they ask.
- **Keep `learning/PROGRESS.md` accurate.** When the user finishes a page or exercise, update the checkboxes
  and the you-are-here block, or remind them to run `/wrap-up`. Keep the block between the
  `<!-- you-are-here:start/end -->` markers, one `**Field:** value` per line, because
  `scripts/status.sh` parses it.
- **Cards** (`learning/cards.md`) use a fixed format: `### id`, `Q:`, `A:`, `module:`, `box:`, `due: YYYY-MM-DD`.
  Leitner intervals: box 1 = 1 day, box 2 = 3 days, box 3 = 7 days, box 4 = 14 days, box 5 = 30 days.
  A correct answer moves a card up one box, and a miss sends it back to box 1. Only add cards for concepts
  the user has actually covered.
- **Never commit exercise or capstone solutions you wrote.** The user's own solutions are fine.
- Encourage active recall. Before explaining a concept the user has studied, ask them what they think first.

## Repo layout
- `apps/<name>/` holds one Daml package per idea or capstone: `daml.yaml`, `daml/*.daml` and `NOTES.md`.
- `exercises/<name>/` holds practice packages: stubs that compile (`error "TODO..."`), `Tests.daml` and a README with hints.
- `learning/` holds PROGRESS, JOURNAL, cards, GLOSSARY, CAPSTONES and the `explain/` write-ups.
- `templates/blank/` and `templates/exercise/` are copied by `scripts/new-app.sh [--exercise]`. Their placeholders
  are `__APP_NAME__`, `__SDK_LINE__` and `__DATE__`.
- `multi-package.yaml` must list every package. A folder with a broken `daml.yaml` breaks
  `dpm build --all` for *every* package.

## Commands
```bash
make where                                      # progress snapshot (scripts/status.sh)
make new NAME=<name> [TEMPLATE=<dpm-template>]  # scaffold an app
make exercise NAME=<mN-slug>  ·  make check EX=<name>
make test [APP=<name>]                          # Daml Script tests (apps only when no APP)
make build [APP=<name>]                         # DARs (all packages when no APP)
make sandbox                                    # dpm sandbox (local Canton)
```
- Toolchain: `dpm` (SDK 3.7.7 at setup time) and Temurin JDK 17. Use `dpm`, not the legacy `daml` assistant.
- In non-interactive shells, `~/.zshrc` may not be loaded. If so, prefix commands with
  `export JAVA_HOME="$(/usr/libexec/java_home -v 17)" PATH="$HOME/.dpm/bin:$PATH";`
- After a change, run the relevant test or check, and report the real result.

## Daml conventions here
- **Package names:** every dash-separated part must start with a letter. `m3-choices` is valid; `m3-05-choices`
  fails to build. `new-app.sh` enforces this.
- Tests are top-level `Script ()` values in the same package as the templates.
  `-Wno-template-interface-depends-on-daml-script` suppresses the compiler warning about that.
- One module per `.daml` file. The module name matches the file path.
- Docs: https://docs.canton.network. Search: `https://docs.canton.network/.well-known/search?q=<query>`.
  Check the docs rather than relying on memory. Daml and dpm change often, and the Daml 2.x docs are outdated.

## Git
- Use conventional commits: `feat(<app>): ...` for apps, `docs(learning): ...` for progress and journal updates.
- Commit on a feature branch, never directly on `main`. No PRs: Claude merges the branch into `main` itself
  (squashed into one commit if there are several, otherwise a fast-forward), pushes `main`, and deletes the branch
  locally and on origin. This overrides the global "open a PR" rule for this repo.

# CLAUDE.md

A learning repo for Daml and Canton. It holds many small, independent apps, not one product.
The user is learning from the Canton docs and adds an app for each new concept or idea.

## Read first
- `README.md`: setup, layout, conventions and commands. It is the source of truth.
- The `NOTES.md` of whichever app is being worked on.
Don't scan every app for context. Ask which apps are relevant if it isn't clear.

## Repo layout
- `apps/<name>/` holds one Daml package per idea: `daml.yaml`, `daml/*.daml` and `NOTES.md`.
- `templates/blank/` is what `make new` copies. Its placeholders are `__APP_NAME__`, `__SDK_LINE__` and `__DATE__`.
- `scripts/new-app.sh` scaffolds an app and registers it. `scripts/doctor.sh` checks the toolchain.
  `scripts/for-each-app.sh` runs a command in every app.
- `multi-package.yaml` must list every app. Otherwise `dpm build --all` and the IDE miss it, and
  an app folder with a broken `daml.yaml` breaks the build for *all* apps.

## Commands
```bash
make doctor                                         # dpm + JDK 17 present?
make new NAME=<name> [TEMPLATE=<dpm-template>]      # scaffold an app
make test APP=<name>    /  make test                # Daml Script tests (one app / all)
make build APP=<name>   /  make build               # build DAR(s)
make sandbox                                        # dpm sandbox (local Canton)
```
- Toolchain: `dpm` (SDK 3.7.7 at setup time) and Temurin JDK 17. Use `dpm`, not the legacy `daml` assistant.
- New apps pin `sdk-version` to the active dpm SDK.
- In non-interactive shells, `~/.zshrc` may not be loaded. If so, prefix commands with
  `export JAVA_HOME="$(/usr/libexec/java_home -v 17)" PATH="$HOME/.dpm/bin:$PATH";`

## Daml conventions here
- Tests are top-level `Script ()` values in the same package as the templates.
  `-Wno-template-interface-depends-on-daml-script` suppresses the compiler warning about that.
  Split tests into their own package only when an app targets a real ledger.
- One module per `.daml` file. The module name matches the file path.
- To depend on another app, list its built DAR path in `dependencies`.

## How to help
- The user is learning. Explain the Daml and Canton concepts behind any change: signatories, observers,
  controllers, choices, authorization and privacy. Prefer guiding over dumping large finished solutions.
- When adding or changing an app, update its `NOTES.md` with the concepts and gotchas.
- After a change, run `make test APP=<name>` and report the real result.
- Docs: https://docs.canton.network (index: https://docs.canton.network/llms.txt).
  Search: `https://docs.canton.network/.well-known/search?q=<query>`. Check the docs rather than
  relying on memory. Daml and dpm change often.

## Git
- Use conventional commits, for example `feat(token-transfer): add propose/accept flow`, with the app name as the scope.
- Work on feature branches and open PRs. Squash the commits when merging.

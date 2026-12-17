# canton-exploration

A playground for learning Daml and Canton. It is a collection of small, independent
apps, not one product. Each app lives in `apps/<name>/` as its own Daml package.

## Setup

Requirements: **dpm** (the Daml package manager) and **JDK 17+**.

```bash
# JDK 17 (Eclipse Temurin)
brew install --cask temurin@17

# dpm, then put it on your PATH (add the export to ~/.zshrc)
curl https://get.digitalasset.com/install/install.sh | sh
export PATH="$HOME/.dpm/bin:$PATH"

make doctor   # verify
```

Optional: VS Code (`make studio` opens it with the Daml extension), and Docker for LocalNet.

## Daily workflow

```bash
make new NAME=token-basics                                   # blank app from templates/blank
make new NAME=intro-choices TEMPLATE=daml-intro-choices      # app from a docs example (dpm template)

make test APP=token-basics    # run that app's Daml Script tests
make build APP=token-basics   # build its DAR into apps/token-basics/.daml/dist/
make test                     # test every app
make build                    # dpm build --all
make list                     # list apps
make help                     # all targets
```

## Layout

```
apps/<name>/            one Daml package per idea
  daml.yaml             package config (name, sdk-version, dependencies)
  daml/                 .daml source and Daml Script tests
  NOTES.md              what I learned: goal, concepts, gotchas
templates/blank/        what `make new` copies
scripts/                new-app, doctor, for-each-app helpers
multi-package.yaml      lists every app, so `dpm build --all` and the IDE see them all
```

## Conventions

- App names are lowercase kebab-case. Name them after the idea, such as `token-transfer` or
  `propose-accept`. When you follow a docs module, you can use its name instead, such as `m3-contract-templates`.
- Write tests as top-level `Script ()` values. `dpm test` runs them on the in-memory IDE ledger.
- Blank apps keep tests in the same package as the templates. Because of that, they depend on
  `daml-script`, and the `-Wno-template-interface-depends-on-daml-script` build option hides
  the compiler's warning about it. On a real ledger this setup would upload `daml-script`
  along with your package. When an app is headed for a real ledger, split it into two
  packages: a `contracts` package and a `tests` package that depends on `contracts`.
- Record what you learn in the app's `NOTES.md`.
- When one app builds on another, add the other app's DAR to `dependencies` in `daml.yaml`,
  for example `../other-app/.daml/dist/other-app-0.0.1.dar`. `dpm build --all` builds them in order.
- Deleting an app: remove `apps/<name>` and its line in `multi-package.yaml`.

## Running against a ledger

- `make sandbox` runs `dpm sandbox`, a single-participant in-memory Canton. Use it for fast iteration.
- For multi-validator flows with wallets and Canton Coin, use LocalNet from
  [cn-quickstart](https://github.com/digital-asset/cn-quickstart). See the
  [LocalNet docs](https://docs.canton.network/sdks-tools/development-tools/localnet.md).

## References

- Docs: https://docs.canton.network (index: https://docs.canton.network/llms.txt)
- Dev setup module: https://docs.canton.network/appdev/modules/m3-contract-templates.md
- dpm CLI: https://docs.canton.network/sdks-tools/cli-tools/dpm.md

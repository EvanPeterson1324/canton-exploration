# dep-user

**Started:** 2026-12-21
**Doc page / source:** https://docs.canton.network/appdev/modules/m3-building-packaging#how-to-depend-on-daml-packages

## Goal
See how one package depends on another, and what order `dpm build --all` builds them in.

## Steps (done through 4; stopped 2026-12-21)
1. [x] `make new NAME=dep-base` and `make new NAME=dep-user`
2. [x] Add dep-base's DAR to dep-user's `daml.yaml`. Hints: the DAR doesn't exist until dep-base is built, so write the path
   to where it *will* be (`.daml/dist/<name>-<version>.dar`, relative to apps/dep-user). Use `data-dependencies:`, not `dependencies:`.
3. [x] `multi-package.yaml` lists dep-user first. Predict which builds first, then run `dpm build --all` and read the output.
4. [x] Put a typo in dep-base/daml.yaml and run `--all` again. Do dep-user and hello-asset still build?
5. [ ] Optional: use dep-base's `Asset` template from a script in dep-user.

## Key concepts
- dpm build --all looks at all the daml.yaml files and checks for correctness. Only then does it try to compile the packages in the multi-package.yaml file. The order depends on what dependencies are listed in the data-dependencies of each app's daml.yaml.
- If one listed daml.yaml is broken, it doesn't build anything, because it errors out and exits before the builds start.

## Gotchas / surprises
- `--all` skips packages whose DAR is up to date ("is unchanged"), so to see the real build order, delete `.daml/` first.
- Declaring a dependency without importing from it gives an `unused-dependency` warning that names the dep by its package ID (a hash).
- Both packages have `module Main`, so importing dep-base from dep-user needs a module rename or `module-prefixes` (step 5, M3).

## Commands
```bash
make test APP=dep-user
make build APP=dep-user
```

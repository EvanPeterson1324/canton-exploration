# dep-user

**Started:** 2026-12-21
**Doc page / source:** https://docs.canton.network/appdev/modules/m3-building-packaging#how-to-depend-on-daml-packages

## Goal
See how one package depends on another, and what order `dpm build --all` builds them in.

## Steps (stopped at 2)
1. [x] `make new NAME=dep-base` and `make new NAME=dep-user`
2. [ ] Add dep-base's DAR to dep-user's `daml.yaml`. Hints: the DAR doesn't exist until dep-base is built, so write the path
   to where it *will* be (`.daml/dist/<name>-<version>.dar`, relative to apps/dep-user). Use `data-dependencies:`, not `dependencies:`.
3. [ ] `multi-package.yaml` lists dep-user first. Predict which builds first, then run `dpm build --all` and read the output.
4. [ ] Put a typo in dep-base/daml.yaml and run `--all` again. Do dep-user and hello-asset still build?
5. [ ] Optional: use dep-base's `Asset` template from a script in dep-user.

## Key concepts
-

## Gotchas / surprises
-

## Commands
```bash
make test APP=dep-user
make build APP=dep-user
```

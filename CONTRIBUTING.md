# Contributing

## Device reports

The most valuable contribution. Include:

- iPhone model, RAM, iOS version
- Settings used (resolution, draw distance, shadows)
- Where it breaks (menu, loading, in-world, after N minutes)
- Console log if you can capture one

## Patches

- One concern per PR, with a note on what device you tested on
- Match the existing shell style: `set -euo pipefail`, quoted expansions, `shellcheck` clean
- Don't commit game files or build output
- New user-facing strings go in the docs, not inline in scripts

## Builds

`./scripts/build.sh --game "/path/to/GTA V" --config Debug` must pass before a PR is
opened. Attach the tail of the log if it doesn't.

## Docs

Fixes to INSTALL/FAQ/MODS are always welcome — those files answer more issues than
any code change.

## Scope

Story mode, iPhone, Apple silicon build hosts. iPad and Mac targets, GTA Online and
Windows-mod compatibility are out of scope for now.

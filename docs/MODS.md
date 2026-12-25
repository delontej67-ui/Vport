# Mods

VPort loads mods from the app's `Documents/mods` folder, in filename order, once at
startup. Reach it through the Files app (*On My iPhone → VPort → mods*).

## What works

- `.asi` script mods built against the WebAssembly runtime
- Handling files (`handling.meta` overrides)
- Texture replacements for existing asset paths
- Simple `.ini` tweaks in `mods/config/`

## What does not

- Mods with native `.dll` payloads (no Windows binaries on iOS)
- ENB / ReShade presets — Metal pipeline, different shader model
- Anything that needs a ScriptHook build compiled for a different runtime
- Mods over ~2 GB total; they load into RAM with the game

## Load order

Ascending filename. Prefix with numbers: `010_first.asi`, `020_second.asi`. A mod that
crashes on load is logged to `Documents/mods/last-load.txt` — read that before
reordering blindly.

## Installing

1. Files app → VPort → mods
2. Drop the mod's files, keeping its internal folder structure
3. Force-quit and relaunch VPort

## Removing

Delete the files, relaunch. Nothing is cached outside the folder.

## Reporting a mod that breaks

Open an issue with the mod name, version, source link, and `last-load.txt`.

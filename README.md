# VPort

**GTA V natively on iPhone — built from your own game files.**

VPort is a fan project that runs the WebAssembly build of GTA V as a native app on
iOS: the engine (`game.wasm`, taken from *your* copy of the game) is translated to C
with `wasm2c` and compiled to ARM64 at build time, because iOS does not allow
compiling code at runtime. Graphics go through a native Metal renderer with every
shader converted ahead of time, and touch controls map onto the real input system.

No game files are included. You bring the game, the script does the rest.

> Unofficial fan project. Not affiliated with Rockstar Games or Take-Two.

---

## Requirements

| | |
|---|---|
| Phone | iPhone 12 Pro, 13 Pro, any iPhone 14 or newer |
| Memory | 6 GB or more (4 GB devices will most likely run out) |
| iOS | 16 or later |
| Free space | ~30 GB |
| Mac | Apple silicon Mac with macOS 14+ and Xcode |
| Apple ID | Free account works; a paid developer account or TrollStore removes the limits |
| Game | A legal copy of GTA V (PC) — the WebAssembly build's files |

A free Apple ID caps you at 3 apps and 7 days per signing, and iOS gives the app
roughly half of your phone's RAM by default. See [docs/INSTALL.md](docs/INSTALL.md)
for the ways around both.

---

## Quick start

```bash
git clone https://github.com/<you>/VPort.git
cd VPort
./scripts/build.sh --game "/path/to/your/GTA V"
```

The script verifies your files, builds the ARM64 engine, generates
`app/VPort.xcodeproj` and produces `build/VPort.ipa`.

Then install it:

- **AltStore 2.3+** — recommended on a free Apple ID. It adds the increased-memory
  entitlement for you.
- **SideStore + GetMoreRam** — sign in with the same Apple ID you use in SideStore,
  pick VPort, add *Increased Memory Limit*.
- **TrollStore** — no signing, no expiry, full memory, if your iOS version supports it.
- **Xcode** — open `app/VPort.xcodeproj`, pick your phone, hit Run.

Full walkthrough: [docs/INSTALL.md](docs/INSTALL.md).

---

## Why memory matters

iOS hands a sideloaded app about half of the phone's RAM, which is the single biggest
cap on graphics settings and stability. The `com.apple.developer.kernel.increased-memory-limit`
entitlement lifts it. AltStore 2.3+ applies it automatically; otherwise use GetMoreRam
or TrollStore.

If the game crashes a few seconds after the loading bar, memory is almost always the
cause — not the build. Check [docs/FAQ.md](docs/FAQ.md) before opening an issue.

---

## Controls

Touch controls are on by default and behave like the real pad: left stick, camera on
the right half, contextual buttons. A Bluetooth controller pairs and takes over
immediately. Layout and dead zones are in the in-game menu.

---

## Mods

VPort loads `mods/` from the app's Documents folder. Drop in `.asi`-style script
mods, texture packs or handling files and relaunch. Details, limits and the load
order: [docs/MODS.md](docs/MODS.md).

---

## Troubleshooting

| Symptom | Cause |
|---|---|
| Crash right after loading | Out of memory — apply the entitlement |
| Black screen, audio only | Shader cache incomplete, rebuild |
| "Untrusted Developer" | Settings → General → VPN & Device Management |
| App gone after a week | Free-account expiry, re-sign or use TrollStore |
| Stutter every few seconds | Thermal throttling, drop resolution one step |

[docs/FAQ.md](docs/FAQ.md) covers the rest.

---

## Contributing

Build logs, device reports and patches are welcome — read
[CONTRIBUTING.md](CONTRIBUTING.md) first. Device reports are the most useful thing you
can send: model, iOS version, RAM, settings, and where it broke.

---

## Legal

The code in this repository is MIT licensed (see [LICENSE](LICENSE)). That covers
**only** the code written for this project. It does not cover the game, its data, or
the third-party files fetched at build time — those stay the property of their owners.
You need to own GTA V to use VPort.

---

## Credits

- The WebAssembly build of GTA V and its reverse-engineering community
- `wasm2c` / wabt
- Every device-report tester who sat through a crash loop

# FAQ

**Does this include the game?**
No. You supply GTA V files from a copy you own. That is also why the repo has no
multi-gigabyte blobs.

**Which iPhones work?**
6 GB of RAM or more: iPhone 12 Pro, 13 Pro, any 14 or newer, on iOS 16+. 4 GB devices
launch and are playable at low settings but will usually die under memory pressure.

**It crashes right after the loading bar.**
Memory. Apply the entitlement (INSTALL.md route A/B/C). If you already did, lower the
resolution one step and close background apps.

**"Untrusted Developer" on launch.**
Settings → General → VPN & Device Management → your Apple ID → Trust.

**The app disappeared after a week.**
Free-account expiry. Re-install over the old one, or move to TrollStore.

**Can I play with a controller?**
Yes. Pair it in Bluetooth settings; VPort picks it up and hides the touch overlay.

**Does it run on iPad / Mac?**
iPad mostly does. Mac needs the macOS target, which is on the list but not shipped.

**Online / GTA Online?**
Story mode only. No Social Club session.

**Mods?**
Yes, see [MODS.md](MODS.md).

**Frame drops after 10–15 minutes.**
Thermals. The phone throttles; drop a resolution step or take a break.

**Can I build on an Intel Mac?**
No. The toolchain targets Apple silicon.

**Where are my saves?**
`Documents/saves` inside the app container, reachable through the Files app.

**Is this legal?**
It ships no game data, so yes for personal use. Rockstar tolerates fan projects; a
take-down would not be shocking.

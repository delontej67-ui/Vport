#!/usr/bin/env bash
# One-shot: create the repo on GitHub and push. Needs `gh` authenticated.
set -euo pipefail

REPO="${1:-VPort}"
VIS="${2:-public}"

command -v gh >/dev/null || { echo "install gh: brew install gh" >&2; exit 1; }
[[ -d .git ]] || git init -b main
git add -A
git commit -m "VPort: initial import" || true

gh repo create "$REPO" --"$VIS" --source=. --remote=origin --push \
  --description "GTA V natively on iPhone: build it yourself from your own game files. Fan project, no game files included."

gh repo edit --add-topic gta5,ios,iphone,wasm,wasm2c,metal,native-port,sideload
echo "done: $(gh repo view --json url -q .url)"

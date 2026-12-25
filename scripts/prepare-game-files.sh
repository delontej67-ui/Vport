#!/usr/bin/env bash
# Validates that a folder is a usable GTA V install for VPort.
set -euo pipefail

DIR="${1:?usage: prepare-game-files.sh <game dir> [--verify]}"
VERIFY="${2:-}"

[[ -d "$DIR" ]] || { echo "not a directory: $DIR" >&2; exit 1; }

fail=0
need_file() {
  if [[ -f "$DIR/$1" ]]; then
    printf '  ok   %-28s %s\n' "$1" "$(du -h "$DIR/$1" | cut -f1)"
  else
    printf '  MISS %s\n' "$1"; fail=1
  fi
}

echo "Checking core files"
need_file game.wasm
need_file x64a.rpf
need_file common.rpf

echo "Checking asset folders"
for d in x64 patches update; do
  [[ -d "$DIR/$d" ]] && printf '  ok   %s/\n' "$d" || { printf '  MISS %s/\n' "$d"; fail=1; }
done

if [[ "$VERIFY" == "--verify" ]]; then
  echo "Hashing game.wasm"
  shasum -a 256 "$DIR/game.wasm" | tee "$DIR/../game.wasm.sha256" >/dev/null
fi

free_gb=$(( $(df -g "$DIR" | awk 'NR==2 {print $4}') ))
echo "Free space on target volume: ${free_gb} GB"
[[ $free_gb -ge 12 ]] || echo "  warning: under 12 GB free, the build may run out of room"

[[ $fail -eq 0 ]] || { echo "missing files above — is this the root of your GTA V install?" >&2; exit 1; }
echo "Game files look complete."

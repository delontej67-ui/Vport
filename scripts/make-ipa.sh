#!/usr/bin/env bash
# Wraps a built .app into an .ipa payload. Signing happens in the installer.
set -euo pipefail

APP="${1:?usage: make-ipa.sh <path to .app> <out.ipa>}"
OUT="${2:?}"

[[ -d "$APP" ]] || { echo "no app bundle at $APP" >&2; exit 1; }
STAGE="$(mktemp -d)"
mkdir -p "$STAGE/Payload"
cp -R "$APP" "$STAGE/Payload/"
( cd "$STAGE" && /usr/bin/zip -qry "$OUT" Payload )
rm -rf "$STAGE"
echo "wrote $OUT ($(du -h "$OUT" | cut -f1))"

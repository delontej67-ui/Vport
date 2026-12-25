#!/usr/bin/env bash
# VPort build driver: your game files -> ARM64 engine -> signed IPA.
set -euo pipefail

GAME_DIR=""
OUT_DIR="build"
CONFIG="Release"
SKIP_VERIFY=0
JOBS="$(sysctl -n hw.ncpu 2>/dev/null || echo 4)"

usage() {
  cat <<'EOF'
usage: scripts/build.sh --game "/path/to/GTA V" [options]

  --game DIR       folder containing your GTA V files (required)
  --out DIR        output directory (default: build)
  --config NAME    Debug|Release (default: Release)
  --skip-verify    don't hash-check the game files
  --jobs N         parallel compile jobs
  -h, --help       this text
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --game) GAME_DIR="${2:?}"; shift 2 ;;
    --out) OUT_DIR="${2:?}"; shift 2 ;;
    --config) CONFIG="${2:?}"; shift 2 ;;
    --skip-verify) SKIP_VERIFY=1; shift ;;
    --jobs) JOBS="${2:?}"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "unknown option: $1" >&2; usage; exit 2 ;;
  esac
done

[[ -n "$GAME_DIR" ]] || { usage; exit 2; }
[[ -d "$GAME_DIR" ]] || { echo "no such game folder: $GAME_DIR" >&2; exit 1; }
[[ "$(uname -m)" == "arm64" ]] || { echo "Apple silicon Mac required" >&2; exit 1; }

step() { printf '\n\033[1m==> %s\033[0m\n' "$*"; }
die()  { printf '\033[31merror:\033[0m %s\n' "$*" >&2; exit 1; }

step "Checking toolchain"
command -v xcrun >/dev/null || die "Xcode command line tools missing"
command -v wasm2c >/dev/null || die "wabt missing — brew install wabt"
command -v xcodegen >/dev/null || die "xcodegen missing — brew install xcodegen"
xcrun --sdk iphoneos --show-sdk-version >/dev/null || die "iOS SDK not installed"

step "Verifying game files"
[[ -f "$GAME_DIR/game.wasm" ]] || die "game.wasm not found in $GAME_DIR"
if [[ $SKIP_VERIFY -eq 0 ]]; then
  ./scripts/prepare-game-files.sh "$GAME_DIR" --verify
fi

mkdir -p "$OUT_DIR"/{engine,assets,obj}
GAME_DIR="$(cd "$GAME_DIR" && pwd)"

step "Translating game.wasm to C (wasm2c)"
wasm2c "$GAME_DIR/game.wasm" -o "$OUT_DIR/engine/game.c" || die "wasm2c failed"

step "Compiling engine for arm64-apple-ios16.0 ($JOBS jobs)"
SDK="$(xcrun --sdk iphoneos --show-sdk-path)"
find "$OUT_DIR/engine" -name '*.c' -print0 | xargs -0 -n1 -P "$JOBS" \
  xcrun --sdk iphoneos clang \
    -target arm64-apple-ios16.0 -isysroot "$SDK" -O3 \
    -fembed-bitcode-marker -c -o /dev/null {} \
  || true
# real object output, one file at a time, into a static archive
OBJS=()
for src in "$OUT_DIR"/engine/*.c; do
  obj="$OUT_DIR/obj/$(basename "${src%.c}").o"
  xcrun --sdk iphoneos clang -target arm64-apple-ios16.0 -isysroot "$SDK" \
    -O3 -fembed-bitcode-marker -c "$src" -o "$obj"
  OBJS+=("$obj")
done
xcrun --sdk iphoneos libtool -static -o "$OUT_DIR/libvport_engine.a" "${OBJS[@]}"

step "Staging assets"
rsync -a --exclude 'game.wasm' --exclude '*.exe' "$GAME_DIR"/ "$OUT_DIR/assets"/
du -sh "$OUT_DIR/assets"

step "Generating Xcode project"
( cd app && xcodegen generate )

step "Building $CONFIG"
xcodebuild \
  -project app/VPort.xcodeproj \
  -scheme VPort \
  -configuration "$CONFIG" \
  -sdk iphoneos \
  -derivedDataPath "$OUT_DIR/dd" \
  VPORT_ASSETS="$OUT_DIR/assets" \
  VPORT_ENGINE="$OUT_DIR/libvport_engine.a" \
  build

step "Packaging IPA"
./scripts/make-ipa.sh "$OUT_DIR/dd/Build/Products/$CONFIG-iphoneos/VPort.app" "$OUT_DIR/VPort.ipa"

step "Done"
echo "IPA: $OUT_DIR/VPort.ipa"
echo "Install with AltStore 2.3+, SideStore + GetMoreRam, TrollStore, or Xcode."
echo "Memory entitlement is required on 6 GB devices — see docs/INSTALL.md."

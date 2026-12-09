#!/bin/sh
# install.sh — install toise (toise-server, toise-probe) from GitHub releases.
#
# Usage:
#   curl -fsSL https://toise.dev/install.sh | sh
#   curl -fsSL https://toise.dev/install.sh | sh -s -- [--version <tag>] [--dir <path>]
#
# What it does: resolves the release tag (latest unless --version given),
# downloads the archive for this platform, verifies its sha256, and copies
# the two binaries into the install directory. Nothing else.
set -eu

main() {
  REPO="toise-dev/toise"
  VERSION="${TOISE_VERSION:-}"
  DIR="${TOISE_INSTALL_DIR:-$HOME/.local/bin}"

  while [ $# -gt 0 ]; do
    case "$1" in
      --version|--dir)
        [ $# -ge 2 ] || die "$1 requires a value"
        if [ "$1" = --version ]; then VERSION=$2; else DIR=$2; fi
        shift 2 ;;
      --help|-h)
        printf '%s\n' "Usage: install.sh [--version <tag>] [--dir <path>]"
        exit 0 ;;
      *) die "unknown option: $1 (try --help)" ;;
    esac
  done

  need curl; need tar

  OS=$(uname -s)
  ARCH=$(uname -m)
  case "$OS" in
    Darwin) OS=darwin ;;
    Linux)  OS=linux ;;
    *) unsupported ;;
  esac
  case "$ARCH" in
    x86_64|amd64) ARCH=amd64 ;;
    arm64|aarch64) ARCH=arm64 ;;
    *) unsupported ;;
  esac

  if [ -z "$VERSION" ]; then
    URL=$(curl -fsSLI -o /dev/null -w '%{url_effective}' \
      "https://github.com/$REPO/releases/latest") ||
      die "could not resolve latest release"
    VERSION=${URL##*/}
    case "$VERSION" in
      v*) ;;
      *) die "latest release tag '$VERSION' does not start with 'v'" ;;
    esac
  fi

  if command -v sha256sum >/dev/null 2>&1; then
    SHA_CMD="sha256sum"
  elif command -v shasum >/dev/null 2>&1; then
    SHA_CMD="shasum -a 256"
  else
    die "need sha256sum or shasum to verify the download; refusing to install unverified"
  fi

  TMP=$(mktemp -d)
  trap 'rm -rf "$TMP"' EXIT
  trap 'rm -rf "$TMP"; trap - EXIT; exit 1' HUP INT TERM

  ASSET="toise_${VERSION}_${OS}_${ARCH}"
  BASE="https://github.com/$REPO/releases/download/$VERSION"

  say "downloading $ASSET.tar.gz"
  curl -fsSL -o "$TMP/$ASSET.tar.gz" "$BASE/$ASSET.tar.gz" ||
    die "download failed: $BASE/$ASSET.tar.gz"
  curl -fsSL -o "$TMP/$ASSET.tar.gz.sha256" "$BASE/$ASSET.tar.gz.sha256" ||
    die "download failed: $BASE/$ASSET.tar.gz.sha256"

  EXPECTED=$(cut -d' ' -f1 "$TMP/$ASSET.tar.gz.sha256")
  ACTUAL=$($SHA_CMD "$TMP/$ASSET.tar.gz" | cut -d' ' -f1)
  [ -n "$EXPECTED" ] && [ "$EXPECTED" = "$ACTUAL" ] ||
    die "sha256 mismatch (expected $EXPECTED, got $ACTUAL)"

  tar -xzf "$TMP/$ASSET.tar.gz" -C "$TMP"

  mkdir -p "$DIR" 2>/dev/null ||
    die "cannot create $DIR; rerun as: curl -fsSL https://toise.dev/install.sh | sudo sh -s -- --dir /usr/local/bin"
  [ -w "$DIR" ] ||
    die "$DIR is not writable; rerun as: curl -fsSL https://toise.dev/install.sh | sudo sh -s -- --dir /usr/local/bin"

  # copy then rename: replaces a binary that is running without touching it
  for BIN in toise-server toise-probe; do
    if ! { cp "$TMP/$ASSET/$BIN" "$DIR/.$BIN.new" && chmod 755 "$DIR/.$BIN.new" &&
      mv -f "$DIR/.$BIN.new" "$DIR/$BIN"; }; then
      die "cannot install $BIN into $DIR"
    fi
  done

  say "installed $VERSION"
  say "$DIR/toise-server"
  say "$DIR/toise-probe"
  case ":$PATH:" in
    *":$DIR:"*) ;;
    *) say "note: $DIR is not in your PATH; add it with: export PATH=\"$DIR:\$PATH\"" ;;
  esac

  printf '%s\n' \
    "toise-install: next steps:" \
    "    toise-server --data-dir ./toise-data &" \
    "    toise-probe --producer agent-a" \
    "Debug UI: http://127.0.0.1:8080/   MCP: http://127.0.0.1:8080/mcp"
}

say() { printf 'toise-install: %s\n' "$*"; }
die() { printf 'toise-install: error: %s\n' "$*" >&2; exit 1; }
need() { command -v "$1" >/dev/null 2>&1 || die "required command not found: $1"; }
unsupported() {
  die "unsupported platform ($OS $ARCH); supported: darwin_amd64, darwin_arm64, linux_amd64, linux_arm64. See https://toise.dev/docs/latest/installation/ for alternatives (Docker image)."
}

main "$@"
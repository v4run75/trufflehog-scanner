#!/usr/bin/env bash
# install.sh — download the correct trufflehog binary for this platform
set -euo pipefail

VERSION="3.94.3"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$SCRIPT_DIR/bin"
mkdir -p "$BIN_DIR"

OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)
case "$ARCH" in
  x86_64)  ARCH="amd64" ;;
  aarch64) ARCH="arm64" ;;
  armv7l)  ARCH="armv6" ;;
  *)       echo "Unsupported arch: $ARCH"; exit 1 ;;
esac

URL="https://github.com/trufflesecurity/trufflehog/releases/download/v${VERSION}/trufflehog_${VERSION}_${OS}_${ARCH}.tar.gz"
echo "Downloading trufflehog v${VERSION} (${OS}/${ARCH})..."
curl -sL "$URL" | tar xz -C "$BIN_DIR" trufflehog
chmod +x "$BIN_DIR/trufflehog"
echo "Installed: $BIN_DIR/trufflehog"
"$BIN_DIR/trufflehog" --version

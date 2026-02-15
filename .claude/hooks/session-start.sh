#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

SWIFTLINT_VERSION="0.63.2"
SWIFTLINT_DIR="/usr/local/swiftlint"
SWIFTLINT_BIN="${SWIFTLINT_DIR}/swiftlint-static"

# Install SwiftLint if not already installed
if [ -x "$SWIFTLINT_BIN" ] && "$SWIFTLINT_BIN" version >/dev/null 2>&1; then
  echo "SwiftLint already installed"
else
  echo "Installing SwiftLint ${SWIFTLINT_VERSION}..."

  ARCH=$(uname -m)
  if [ "$ARCH" = "x86_64" ]; then
    ZIP_NAME="swiftlint_linux_amd64.zip"
  elif [ "$ARCH" = "aarch64" ] || [ "$ARCH" = "arm64" ]; then
    ZIP_NAME="swiftlint_linux_arm64.zip"
  else
    echo "Unsupported architecture: $ARCH"
    exit 0
  fi

  DOWNLOAD_URL="https://github.com/realm/SwiftLint/releases/download/${SWIFTLINT_VERSION}/${ZIP_NAME}"
  TMP_ZIP="/tmp/swiftlint.zip"

  curl -sL "$DOWNLOAD_URL" -o "$TMP_ZIP"
  mkdir -p "$SWIFTLINT_DIR"
  unzip -o "$TMP_ZIP" -d "$SWIFTLINT_DIR" >/dev/null
  chmod +x "$SWIFTLINT_BIN"
  rm -f "$TMP_ZIP"

  echo "SwiftLint ${SWIFTLINT_VERSION} installed"
fi

# Make swiftlint available on PATH via symlink
if [ ! -L /usr/local/bin/swiftlint ]; then
  ln -sf "$SWIFTLINT_BIN" /usr/local/bin/swiftlint
fi

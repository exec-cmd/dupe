#!/bin/sh
set -eu

REPO="exec-cmd/dupe"
DEFAULT_INSTALL_DIR="${DUPE_INSTALL_DIR:-$HOME/.local/bin}"
VERSION="${DUPE_VERSION:-latest}"

OS_RAW=$(uname -s)
ARCH_RAW=$(uname -m)

case "$OS_RAW" in
  Linux) os="linux" ;;
  Darwin) os="darwin" ;;
  *)
    echo "error: unsupported OS '$OS_RAW'" >&2
    exit 1
    ;;
esac

case "$ARCH_RAW" in
  x86_64 | amd64) arch="amd64" ;;
  aarch64 | arm64) arch="arm64" ;;
  *)
    echo "error: unsupported architecture '$ARCH_RAW'" >&2
    exit 1
    ;;
esac

ASSET="dupe-${os}-${arch}"
case "$ASSET" in
  dupe-linux-amd64 | dupe-linux-arm64 | dupe-darwin-amd64 | dupe-darwin-arm64) ;;
  *)
    echo "error: no prebuilt binary for ${os}/${arch}" >&2
    echo "Install from source with Go:" >&2
    echo "  go install github.com/${REPO}/cmd/dupe@latest" >&2
    exit 1
    ;;
esac

INSTALL_DIR="$DEFAULT_INSTALL_DIR"
if [ -r /dev/tty ]; then
  printf "Install directory [%s]: " "$DEFAULT_INSTALL_DIR"
  if IFS= read -r custom_dir </dev/tty; then
    if [ -n "$custom_dir" ]; then
      case "$custom_dir" in
        "~"*) INSTALL_DIR="${HOME}${custom_dir#"~"}" ;;
        *) INSTALL_DIR="$custom_dir" ;;
      esac
    fi
  fi
fi

if [ "$VERSION" = "latest" ]; then
  URL="https://github.com/${REPO}/releases/latest/download/${ASSET}"
else
  URL="https://github.com/${REPO}/releases/download/${VERSION}/${ASSET}"
fi

TMP_FILE=$(mktemp)
trap 'rm -f "$TMP_FILE"' EXIT INT TERM

echo "Downloading ${URL}..."
if command -v curl >/dev/null 2>&1; then
  if ! curl -fsSL "$URL" -o "$TMP_FILE"; then
    echo "error: download failed. You can also install via Go:" >&2
    echo "  go install github.com/${REPO}/cmd/dupe@latest" >&2
    exit 1
  fi
elif command -v wget >/dev/null 2>&1; then
  if ! wget -qO "$TMP_FILE" "$URL"; then
    echo "error: download failed. You can also install via Go:" >&2
    echo "  go install github.com/${REPO}/cmd/dupe@latest" >&2
    exit 1
  fi
else
  echo "error: curl or wget is required" >&2
  exit 1
fi

mkdir -p "$INSTALL_DIR"
DEST="${INSTALL_DIR}/dupe"
chmod +x "$TMP_FILE"
mv "$TMP_FILE" "$DEST"

echo "Installed dupe to ${DEST}"
case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *)
    echo "Add ${INSTALL_DIR} to your PATH:"
    echo "  export PATH=\"${INSTALL_DIR}:\$PATH\""
    ;;
esac

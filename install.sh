#!/usr/bin/env bash
set -euo pipefail

VERSION="${OPCODEDEV_VERSION:-v0.1.0}"
REPO="taikoris/opcodedev-cli"
TARBALL_URL="https://github.com/${REPO}/releases/download/${VERSION}/opcodedev-cli-${VERSION}.tar.gz"
INSTALL_DIR="${HOME}/.local/share/opcodedev-cli"
BIN_DIR="${HOME}/.local/bin"

if ! command -v node >/dev/null 2>&1; then
  echo "Error: Node.js >= 22.0.0 is required." >&2
  exit 1
fi

NODE_MAJOR="$(node -p "process.versions.node.split('.')[0]")"
if [ "${NODE_MAJOR}" -lt 22 ]; then
  echo "Error: Found Node.js v$(node -v); Node.js >= 22.0.0 is required." >&2
  exit 1
fi

TMP_ARCHIVE="$(mktemp /tmp/opcodedev-cli.XXXXXX.tar.gz)"
trap 'rm -f "${TMP_ARCHIVE}"' EXIT

echo "Downloading OpcodeDev CLI (${VERSION})..."
curl -fsSL "${TARBALL_URL}" -o "${TMP_ARCHIVE}"

rm -rf "${INSTALL_DIR}"
mkdir -p "${INSTALL_DIR}" "${BIN_DIR}"
tar -xzf "${TMP_ARCHIVE}" -C "${INSTALL_DIR}"
chmod +x "${INSTALL_DIR}/dist/bin.js"

ln -sf "${INSTALL_DIR}/dist/bin.js" "${BIN_DIR}/opcodedev"
ln -sf "${INSTALL_DIR}/dist/bin.js" "${BIN_DIR}/opcodedev-cli"

echo "Installed opcodedev and opcodedev-cli to ${BIN_DIR}"
if [[ ":${PATH}:" != *":${BIN_DIR}:"* ]]; then
  echo "Add ${BIN_DIR} to your PATH: export PATH=\"${BIN_DIR}:\$PATH\""
fi
echo "Run 'opcodedev --help' or 'opcodedev' to get started."

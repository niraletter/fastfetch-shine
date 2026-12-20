#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
CONFIG_DIR="${HOME}/.config/fastfetch-shine"
FF_DIR="${HOME}/.config/fastfetch"
RELEASE_BASE="https://github.com/niraletter/fastfetch-shine/releases/latest/download"

mkdir -p "$BIN_DIR" "$CONFIG_DIR"

export PATH="${HOME}/.blood/bin:${PATH}"

if command -v blood >/dev/null 2>&1 && command -v clang >/dev/null 2>&1; then
  echo "Building fastfetch-shine with Blood..."
  (
    cd "$REPO_DIR"
    blood build --release --opt z --lto full -o "${BIN_DIR}/fastfetch-shine"
  )
  if command -v strip >/dev/null 2>&1; then
    strip --strip-all "${BIN_DIR}/fastfetch-shine" 2>/dev/null || true
  fi
  chmod 755 "${BIN_DIR}/fastfetch-shine"
  echo "Installed built binary: ${BIN_DIR}/fastfetch-shine"
else
  case "$(uname -sm)" in
    "Linux x86_64")  ASSET="fastfetch-shine-linux-x86_64-musl" ;;
    "Linux aarch64") ASSET="fastfetch-shine-linux-aarch64-musl" ;;
    *)
      echo "Error: no prebuilt binary for $(uname -sm). Install Blood (https://github.com/anomalyco/blood) and Clang 16+ to build from source." >&2
      exit 1
      ;;
  esac
  echo "Blood/Clang not found; downloading prebuilt ${ASSET}..."
  curl -fsSL "${RELEASE_BASE}/${ASSET}" -o "${BIN_DIR}/fastfetch-shine"
  chmod 755 "${BIN_DIR}/fastfetch-shine"
  echo "Installed prebuilt binary: ${BIN_DIR}/fastfetch-shine"
fi

if [[ ! -f "${CONFIG_DIR}/config.json" ]]; then
  cp "${REPO_DIR}/examples/config.json" "${CONFIG_DIR}/config.json"
  echo "Created config: ${CONFIG_DIR}/config.json"
else
  echo "Kept existing config: ${CONFIG_DIR}/config.json"
fi

if [[ "${1:-}" == "--with-example-layout" ]]; then
  mkdir -p "${FF_DIR}/themes"
  if [[ -f "${FF_DIR}/config.jsonc" ]]; then
    cp "${FF_DIR}/config.jsonc" "${FF_DIR}/config.jsonc.bak"
    echo "Backed up existing fastfetch config to ${FF_DIR}/config.jsonc.bak"
  fi
  if [[ -f "${FF_DIR}/logo.txt" ]]; then
    cp "${FF_DIR}/logo.txt" "${FF_DIR}/logo.txt.bak"
    echo "Backed up existing logo to ${FF_DIR}/logo.txt.bak"
  fi
  cp "${REPO_DIR}/examples/fastfetch.jsonc" "${FF_DIR}/config.jsonc"
  cp "${REPO_DIR}/examples/logo.txt" "${FF_DIR}/logo.txt"
  cp "${REPO_DIR}/examples/noctalia.jsonc" "${FF_DIR}/themes/noctalia.jsonc"
  echo "Installed example fastfetch layout, logo, and theme in ${FF_DIR}"
fi

echo ""
echo "Done! Try running:"
echo "  fastfetch-shine          # single sweep"
echo "  fastfetch-shine --loop   # continuous loop (press any key to exit)"
echo ""
echo "Edit ${CONFIG_DIR}/config.json to tweak speed, fps, logo text, pause, or colors."

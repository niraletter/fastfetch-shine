#!/usr/bin/env bash
set -euo pipefail

BIN_FILE="${HOME}/.local/bin/fastfetch-shine"
CONFIG_DIR="${HOME}/.config/fastfetch-shine"
FF_DIR="${HOME}/.config/fastfetch"

if [[ -f "$BIN_FILE" ]]; then
  rm -f "$BIN_FILE"
  echo "Removed: ${BIN_FILE}"
else
  echo "Not found: ${BIN_FILE}"
fi

if [[ "${1:-}" == "--all" || "${1:-}" == "--remove-config" ]]; then
  if [[ -d "$CONFIG_DIR" ]]; then
    rm -rf "$CONFIG_DIR"
    echo "Removed: ${CONFIG_DIR}"
  fi
  for f in config.jsonc logo.txt; do
    if [[ -f "${FF_DIR}/${f}.bak" ]]; then
      mv "${FF_DIR}/${f}.bak" "${FF_DIR}/${f}"
      echo "Restored backup: ${FF_DIR}/${f}"
    fi
  done
else
  echo "Kept config: ${CONFIG_DIR} (pass --all to remove it and restore .bak backups)"
fi

echo ""
echo "If you added a fastfetch wrapper to your shell config, remove it from:"
echo "  ~/.config/fish/config.fish, ~/.bashrc, or ~/.zshrc"

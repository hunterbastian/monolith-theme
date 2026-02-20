#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 /absolute/path/to/your-obsidian-vault"
  exit 1
fi

VAULT_PATH="$1"
THEME_NAME="Summit Mono"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
TARGET_DIR="$VAULT_PATH/.obsidian/themes/$THEME_NAME"

if [[ ! -d "$VAULT_PATH" ]]; then
  echo "Vault path not found: $VAULT_PATH"
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp "$REPO_ROOT/theme.css" "$TARGET_DIR/theme.css"
cp "$REPO_ROOT/manifest.json" "$TARGET_DIR/manifest.json"

echo "Installed '$THEME_NAME' to:"
echo "  $TARGET_DIR"

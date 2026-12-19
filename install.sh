#!/usr/bin/env bash
# Install this OpenCode config into ~/.config/opencode (backing up what exists).
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="${HOME}/.config/opencode"
STAMP="$(date +%Y%m%d-%H%M%S)"

mkdir -p "$DEST/agent" "$DEST/secrets"
chmod 700 "$DEST/secrets"

backup() {
  if [ -e "$DEST/$1" ]; then
    cp -a "$DEST/$1" "$DEST/$1.bak.$STAMP"
    echo "backed up $1 -> $1.bak.$STAMP"
  fi
}

for f in opencode.jsonc opencode-fallback.jsonc package.json package-lock.json; do
  backup "$f"
  cp "$SRC/$f" "$DEST/$f"
done

cp "$SRC/agent/"*.md "$DEST/agent/"

if [ ! -f "$DEST/secrets/github_token" ]; then
  echo "NOTE: add your GitHub PAT at $DEST/secrets/github_token (see secrets/README.md)"
fi

echo "Installing plugin dependencies..."
( cd "$DEST" && npm install --no-audit --no-fund )
echo "Done. Restart OpenCode."

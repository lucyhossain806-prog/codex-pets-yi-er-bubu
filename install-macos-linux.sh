#!/usr/bin/env bash
set -euo pipefail

TARGET="${HOME}/.codex/pets"
mkdir -p "$TARGET"

if [ -d "$(dirname "$0")/yi-er" ]; then
  cp -R "$(dirname "$0")/yi-er" "$TARGET/"
fi

if [ -d "$(dirname "$0")/bubu" ]; then
  cp -R "$(dirname "$0")/bubu" "$TARGET/"
fi

echo "Installed pets to $TARGET"
echo "Restart Codex if the new pets do not appear immediately."

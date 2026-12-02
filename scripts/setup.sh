#!/usr/bin/env bash
# Install Node (if missing) and the Onshape importer app dependencies, then run its tests.
# Usage: bash scripts/setup.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP="$ROOT/app/onshape/desktop"

need_node() {
  command -v node >/dev/null 2>&1 || return 0
  local major
  major="$(node -p 'process.versions.node.split(".")[0]')"
  [ "$major" -lt 20 ]
}

if need_node; then
  echo "Node.js >= 20 is required; installing Node 22 with nvm..."
  export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
  if [ ! -s "$NVM_DIR/nvm.sh" ]; then
    curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
  fi
  # shellcheck source=/dev/null
  . "$NVM_DIR/nvm.sh"
  nvm install 22
  nvm use 22
fi

echo "node: $(node --version)"
echo "npm:  $(npm --version)"

cd "$APP"
[ -f package-lock.json ] || { echo "package-lock.json missing in $APP" >&2; exit 1; }
npm ci
npm test
echo "Done: importer app dependencies installed and tests passed."

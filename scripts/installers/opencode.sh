#!/usr/bin/env bash
set -Eeuo pipefail

if ! command -v npm >/dev/null 2>&1; then
  echo "npm is required; enable INSTALL_NODE in configs/tools.conf." >&2
  exit 1
fi

# OpenCode 1.x and 2.x use different npm packages.
# Remove the legacy global package to avoid conflicting opencode binaries.
if npm list -g opencode-ai --depth=0 --parseable 2>/dev/null | grep -q '/opencode-ai$'; then
  echo "=== Removing legacy OpenCode 1.x ==="
  npm uninstall -g opencode-ai
fi

echo "=== Installing latest OpenCode 2.x ==="
npm install -g @opencode/cli@latest

hash -r
opencode --version

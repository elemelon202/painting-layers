#!/bin/bash
# SessionStart hook for painting-layers.
# Installs the html-validate linter so web sessions can lint index.html.
# Runs only in Claude Code on the web (remote) sessions.
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}"

# Idempotent: npm install is safe to re-run and benefits from container caching.
npm install

echo "session-start hook: dependencies installed (run 'npm run lint' to check index.html)."

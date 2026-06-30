#!/bin/bash
set -euo pipefail

# Only run in remote Claude Code on the web environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install dependencies if a package manager manifest is present
if [ -f "$CLAUDE_PROJECT_DIR/package.json" ]; then
  cd "$CLAUDE_PROJECT_DIR"
  npm install
elif [ -f "$CLAUDE_PROJECT_DIR/pyproject.toml" ]; then
  cd "$CLAUDE_PROJECT_DIR"
  pip install -e ".[dev]" --quiet 2>/dev/null || pip install -e "." --quiet
elif [ -f "$CLAUDE_PROJECT_DIR/requirements.txt" ]; then
  pip install -r "$CLAUDE_PROJECT_DIR/requirements.txt" --quiet
elif [ -f "$CLAUDE_PROJECT_DIR/Cargo.toml" ]; then
  cd "$CLAUDE_PROJECT_DIR"
  cargo fetch
elif [ -f "$CLAUDE_PROJECT_DIR/go.mod" ]; then
  cd "$CLAUDE_PROJECT_DIR"
  go mod download
elif [ -f "$CLAUDE_PROJECT_DIR/Gemfile" ]; then
  cd "$CLAUDE_PROJECT_DIR"
  bundle install
fi

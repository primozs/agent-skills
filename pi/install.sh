#!/usr/bin/env bash
# Set up global agent-skills symlinks for pi.
# Run once per machine. Idempotent.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
AGENTS_HOME="${AGENTS_HOME:-$HOME/.agents}"
PI_EXT_DIR="${PI_EXT_DIR:-$HOME/.pi/agent/extensions}"

mkdir -p "$AGENTS_HOME" "$PI_EXT_DIR"

link_dir() {
  local name="$1"
  local src="$REPO_ROOT/$name"
  local dest="$AGENTS_HOME/$name"
  if [[ -L "$dest" ]]; then
    echo "symlink already exists: $dest"
  elif [[ -e "$dest" ]]; then
    echo "error: $dest exists and is not a symlink" >&2
    exit 1
  else
    ln -sfn "$src" "$dest"
    echo "linked $dest -> $src"
  fi
}

link_dir skills
link_dir references
link_dir agents

EXT_LINK="$PI_EXT_DIR/agent-skills-commands.ts"
if [[ -L "$EXT_LINK" ]]; then
  echo "extension symlink already exists: $EXT_LINK"
else
  ln -sfn "$REPO_ROOT/pi/agent-skills-commands.ts" "$EXT_LINK"
  echo "linked $EXT_LINK -> $REPO_ROOT/pi/agent-skills-commands.ts"
fi

echo ""
echo "Done. Global symlinks installed under ~/.agents/ and ~/.pi/agent/extensions/"
echo ""
echo "Per-repo setup: copy pi/AGENTS.md.example into your project's AGENTS.md"
echo "(or append the relevant sections)."
echo ""
echo "Commands: /as-spec /as-plan /as-constraints /as-build /as-test /as-review /as-code-simplify /as-ship /as-webperf"
echo "Prompt bodies come from repo commands/*.toml (main)."

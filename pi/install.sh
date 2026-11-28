#!/usr/bin/env bash
# Install agent-skills into ~/.agents and register the Pi /as-* extension.
# Safe to re-run: refreshes links for this repo; leaves unrelated entries alone.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
AGENTS_HOME="${AGENTS_HOME:-$HOME/.agents}"
PI_EXT_DIR="${PI_EXT_DIR:-$HOME/.pi/agent/extensions}"

mkdir -p "$AGENTS_HOME" "$PI_EXT_DIR"

# Symlink each child of $src into $dest (real directory).
# If $dest is currently a directory symlink, replace it with a real dir of
# per-entry links so other tools can add siblings (e.g. omarchy skills).
sync_children() {
  local src="$1"
  local dest="$2"

  if [[ ! -d "$src" ]]; then
    echo "error: missing source $src" >&2
    exit 1
  fi

  if [[ -L "$dest" ]]; then
    echo "replacing directory symlink $dest with per-entry links"
    rm "$dest"
  fi

  if [[ -e "$dest" && ! -d "$dest" ]]; then
    echo "error: $dest exists and is not a directory" >&2
    exit 1
  fi

  mkdir -p "$dest"

  local path base
  for path in "$src"/*; do
    [[ -e "$path" ]] || continue
    base="$(basename "$path")"
    ln -sfn "$path" "$dest/$base"
    echo "linked $dest/$base -> $path"
  done
}

sync_children "$REPO_ROOT/skills" "$AGENTS_HOME/skills"
sync_children "$REPO_ROOT/references" "$AGENTS_HOME/references"
sync_children "$REPO_ROOT/agents" "$AGENTS_HOME/agents"

EXT_LINK="$PI_EXT_DIR/agent-skills-commands.ts"
ln -sfn "$REPO_ROOT/pi/agent-skills-commands.ts" "$EXT_LINK"
echo "linked $EXT_LINK -> $REPO_ROOT/pi/agent-skills-commands.ts"

echo ""
echo "Done. Workflows: $AGENTS_HOME/skills — personas: $AGENTS_HOME/agents"
echo "Extension: $EXT_LINK"
echo ""
echo "Per-repo setup: copy pi/AGENTS.md.example into your project's AGENTS.md"
echo "(or append the relevant sections)."
echo ""
echo "Commands: /as-spec /as-plan /as-constraints /as-build /as-test /as-review /as-code-simplify /as-ship /as-webperf /as-a11y"
echo "Prompt bodies come from repo commands/*.toml (main)."

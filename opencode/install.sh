#!/usr/bin/env bash
# Symlink .opencode/commands/as-*.md into ~/.config/opencode/commands/
# Safe to re-run. Project-local discovery already works via .opencode/commands/
# when you run OpenCode inside this repo.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SOURCE="$REPO_ROOT/.opencode/commands"
TARGET="${OPENCODE_COMMANDS_DIR:-$HOME/.config/opencode/commands}"

commands=(
  as-spec
  as-plan
  as-constraints
  as-build
  as-test
  as-review
  as-code-simplify
  as-ship
  as-webperf
  as-a11y
)

mkdir -p "$TARGET"

for cmd in "${commands[@]}"; do
  src="$SOURCE/$cmd.md"
  if [[ ! -f "$src" ]]; then
    echo "error: missing $src" >&2
    exit 1
  fi
  ln -sfn "$src" "$TARGET/$cmd.md"
  echo "linked $TARGET/$cmd.md -> $src"
done

echo ""
echo "Done. ${#commands[@]} commands installed under $TARGET"
echo "In OpenCode TUI: /as-spec /as-plan /as-constraints /as-build /as-test"
echo "                 /as-review /as-code-simplify /as-ship /as-webperf /as-a11y"
echo ""
echo "Skills: ensure workflows are discoverable (.opencode/skills, .agents/skills,"
echo "or ~/.agents/skills via ./pi/install.sh)."

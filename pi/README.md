# Pi setup

Registers `/as-*` lifecycle commands in [pi](https://github.com/badlogic/pi-mono)
by loading prompt bodies from this repo's `commands/*.toml` (same sources as
main / Antigravity).

## One-time machine setup

```bash
./pi/install.sh
```

Creates **per-entry** symlinks (re-run refreshes them; unrelated siblings are kept):

- `~/.agents/skills/<name>` → `repo/skills/<name>`
- `~/.agents/references/<file>` → `repo/references/<file>`
- `~/.agents/agents/<file>` → `repo/agents/<file>`
- `~/.pi/agent/extensions/agent-skills-commands.ts` → `repo/pi/agent-skills-commands.ts`

If `~/.agents/skills` (or `references` / `agents`) is currently a single
directory symlink, install replaces it with a real directory of per-entry links
so other skills (e.g. system packs) can sit alongside.

## Per-repo setup

Copy or merge `pi/AGENTS.md.example` into the project's `AGENTS.md`.

## Commands

| Command | TOML source |
|---------|-------------|
| `/as-spec` | `commands/spec.toml` |
| `/as-plan` | `commands/planning.toml` |
| `/as-constraints` | `commands/constraints.toml` |
| `/as-build` | `commands/build.toml` |
| `/as-test` | `commands/test.toml` |
| `/as-review` | `commands/review.toml` |
| `/as-code-simplify` | `commands/code-simplify.toml` |
| `/as-ship` | `commands/ship.toml` |
| `/as-webperf` | `commands/webperf.toml` |
| `/as-a11y` | `commands/a11y.toml` |

Arguments after the command are appended under `## User arguments`.

## Comparison to Cursor

| | Cursor | Pi |
|---|--------|-----|
| Command package | `cursor/command-skills/as-*/SKILL.md` | `pi/agent-skills-commands.ts` |
| Prompt source | rewritten from `.claude/commands/` | live read of `commands/*.toml` |
| Workflows | read from `~/.agents/skills/` | same `~/.agents/skills/` |
| Install | `cursor/install.sh` → `as-*` only in `~/.cursor/skills/` | `pi/install.sh` → `~/.pi/…` + `~/.agents/` |

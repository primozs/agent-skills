# OpenCode setup (`as-*` commands)

Lifecycle slash commands for [OpenCode](https://opencode.ai) as
`/as-spec`, `/as-plan`, … — same naming as Cursor and Pi on this branch.

Prompt bodies live in [`.opencode/commands/`](../.opencode/commands/) and
mirror main's [`.claude/commands/`](../.claude/commands/), with `$ARGUMENTS`
and OpenCode-friendly persona paths.

## Install (global)

```bash
./opencode/install.sh
```

Symlinks `.opencode/commands/as-*.md` → `~/.config/opencode/commands/`
(or `$OPENCODE_COMMANDS_DIR`). Re-run to refresh.

## Project-local

When you run OpenCode inside this repo, `.opencode/commands/` is discovered
automatically — no install required for this checkout.

Skills are already linked via `.opencode/skills` → `../skills`. For other
projects, install skills with `npx skills` or `./pi/install.sh`
(`~/.agents/skills/`).

## Commands

| Command | Source |
|---------|--------|
| `/as-spec` | `.claude/commands/spec.md` |
| `/as-plan` | `.claude/commands/plan.md` |
| `/as-constraints` | `.claude/commands/constraints.md` |
| `/as-build` | `.claude/commands/build.md` |
| `/as-test` | `.claude/commands/test.md` |
| `/as-review` | `.claude/commands/review.md` |
| `/as-code-simplify` | `.claude/commands/code-simplify.md` |
| `/as-ship` | `.claude/commands/ship.md` |
| `/as-webperf` | `.claude/commands/webperf.md` |
| `/as-a11y` | `.claude/commands/a11y.md` |

Arguments after the slash replace `$ARGUMENTS` in the template.

## Comparison

| | Cursor | Pi | OpenCode |
|---|--------|-----|----------|
| Package | `cursor/command-skills/as-*/SKILL.md` | `pi/agent-skills-commands.ts` | `.opencode/commands/as-*.md` |
| Install | `cursor/install.sh` | `pi/install.sh` | `opencode/install.sh` |
| Workflows | `~/.agents/skills/` | `~/.agents/skills/` | `.opencode/skills` / `.agents/skills` / `~/.agents/skills` |

See [docs/opencode-setup.md](../docs/opencode-setup.md) for the full agent-driven + command-driven guide.

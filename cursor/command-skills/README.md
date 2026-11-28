# Cursor command skills (`as-*`)

Thin, user-invoked wrappers for Cursor Agent chat (`/as-spec`, `/as-plan`, …).
Bodies mirror main's `.claude/commands/`.

**Layout:** only these `as-*` folders live under `~/.cursor/skills/`. Workflow
skills stay in `~/.agents/skills/` (see `pi/install.sh`). Each `as-*` skill
reads the matching workflow from there.

Each skill sets `disable-model-invocation: true` so it only runs when you type
the slash command (or @-mention the skill).

## Install

```bash
./cursor/install.sh
```

Symlinks `cursor/command-skills/as-*` → `~/.cursor/skills/` (or
`$CURSOR_SKILLS_DIR`). Does not install workflow skills.

Workflow skills (once per machine):

```bash
./pi/install.sh
# or otherwise populate ~/.agents/skills/ from this repo's skills/
```

## Mapping

| Slash | Source (main) | Loads from `~/.agents/skills/` |
|-------|---------------|--------------------------------|
| `/as-spec` | `.claude/commands/spec.md` | `spec-driven-development` |
| `/as-plan` | `.claude/commands/plan.md` | `planning-and-task-breakdown` |
| `/as-constraints` | `.claude/commands/constraints.md` | `constraint-driven-development` |
| `/as-build` | `.claude/commands/build.md` | `incremental-implementation`, `test-driven-development` |
| `/as-test` | `.claude/commands/test.md` | `test-driven-development` |
| `/as-review` | `.claude/commands/review.md` | `code-review-and-quality` |
| `/as-code-simplify` | `.claude/commands/code-simplify.md` | `code-simplification` |
| `/as-ship` | `.claude/commands/ship.md` | personas + `shipping-and-launch` |
| `/as-webperf` | `.claude/commands/webperf.md` | `web-performance-auditor` persona |
| `/as-a11y` | `.claude/commands/a11y.md` | `accessibility-engineering` + `accessibility-auditor` persona |

Text after the slash is **$ARGUMENTS**.

## Source layout

```
cursor/
  install.sh
  command-skills/
    README.md
    as-spec/SKILL.md
    as-plan/SKILL.md
    …
```

# Cursor command skills (`as-*`)

Thin, user-invoked wrappers around the workflow skills in `skills/`. They mirror
main's `.claude/commands/` for Cursor Agent chat (`/as-spec`, `/as-plan`, …).

Each skill sets `disable-model-invocation: true` so it only runs when you type
the slash command (or @-mention the skill) — not via silent intent routing.

## Install

**Prerequisite:** sync workflow skills first:

```bash
mkdir -p ~/.cursor/skills
rsync -a /path/to/agent-skills/skills/ ~/.cursor/skills/
```

Then symlink command skills (from repo root):

```bash
./cursor/install.sh
```

Override the target with `CURSOR_SKILLS_DIR` if needed. For a project-local
install, symlink each `cursor/command-skills/as-*` folder into `.cursor/skills/`.

## Mapping

| Slash | Source (main) | Underlying skill(s) |
|-------|---------------|---------------------|
| `/as-spec` | `.claude/commands/spec.md` | `spec-driven-development` |
| `/as-plan` | `.claude/commands/plan.md` | `planning-and-task-breakdown` |
| `/as-constraints` | `.claude/commands/constraints.md` | `constraint-driven-development` |
| `/as-build` | `.claude/commands/build.md` | `incremental-implementation`, `test-driven-development` |
| `/as-test` | `.claude/commands/test.md` | `test-driven-development` |
| `/as-review` | `.claude/commands/review.md` | `code-review-and-quality` |
| `/as-code-simplify` | `.claude/commands/code-simplify.md` | `code-simplification` |
| `/as-ship` | `.claude/commands/ship.md` | personas + `shipping-and-launch` |
| `/as-webperf` | `.claude/commands/webperf.md` | `web-performance-auditor` persona |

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

Bodies are generated from current main `.claude/commands/`, with Cursor-specific
paths (`.cursor/skills/…`) and Task-tool fan-out for `/as-ship` and `/as-webperf`.

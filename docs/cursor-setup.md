# Using agent-skills with Cursor

How to wire [agent-skills](../README.md) into **Cursor** using current, supported project context — not legacy monolith files or Kaizen-specific layouts.

**Recommended layout (this branch):** workflow skills live in `~/.agents/skills/` (shared with Pi). Cursor only installs the thin `/as-*` command skills under `~/.cursor/skills/`. An [alternate](#alternate-project-local-skills-in-cursorskills) keeps full workflows inside the project’s `.cursor/skills/` instead.

---

## What Cursor supports today

Cursor combines **rules** (short policies) and **skills** (full workflows):

| Layer | Path | Role |
|-------|------|------|
| **Project rules** | `.cursor/rules/*.mdc` | Always-on or file-scoped instructions (`alwaysApply`, `globs`) |
| **User skills** | `~/.cursor/skills/` | Here: **only** `as-*` command skills (see below) |
| **Shared workflows** | `~/.agents/skills/` | Full agent-skills processes; `/as-*` reads these |
| **User rules** | Cursor Settings → Rules | Account-wide policies |

Docs: [Rules](https://cursor.com/docs/rules) · [Skills](https://cursor.com/docs/skills).

### Rules vs skills

- **Rules** — concise, stable (“use conventional commits”, “type-annotate public Python APIs”). Prefer one concern per file; avoid large pasted guides.
- **Skills** — step-by-step processes from this repo (`test-driven-development`, `code-review-and-quality`, etc.). **Do not** copy entire `SKILL.md` bodies into rules.

### Legacy (avoid for new setups)

| Legacy | Prefer |
|--------|--------|
| Root `.cursorrules` | `.cursor/rules/*.mdc` |
| Copying `SKILL.md` → `.cursor/rules/` | Point at `~/.agents/skills/<name>/SKILL.md` (or project skills in the alternate setup) |
| “Load 10 skills as always-on rules” | 1–2 thin `alwaysApply` rules + skills on demand |

---

## Recommended project layout

```text
~/.agents/skills/          # Workflows (pi/install.sh) — shared with Pi
~/.agents/agents/          # Personas for /as-ship, /as-webperf, /as-a11y
~/.cursor/skills/          # as-spec, as-plan, … only (cursor/install.sh)
                           # plus any unrelated personal skills

your-project/
├── .cursor/
│   └── rules/
│       └── agent-skills.mdc   # Optional routing hint
└── …
```

---

## Setup (any repository)

### 1. Install shared workflows + Cursor `as-*`

```bash
/path/to/agent-skills/pi/install.sh      # ~/.agents/skills, agents, references
/path/to/agent-skills/cursor/install.sh  # as-* → ~/.cursor/skills/
```

Do **not** rsync the full `skills/` tree into `~/.cursor/skills/` when using this split — `/as-*` loads workflows from `~/.agents/skills/`.

### 2. Add minimal project rules (optional but useful)

Create `.cursor/rules/agent-skills.mdc` (or copy [`cursor/agent-skills.mdc.example`](../cursor/agent-skills.mdc.example)):

```markdown
---
description: Use agent-skills workflows from ~/.agents/skills
alwaysApply: true
---

Before non-trivial technical work:

1. Prefer an explicit `/as-*` command when doing a lifecycle hop.
2. Otherwise read and follow `~/.agents/skills/<name>/SKILL.md`.
3. Prefer skills over guessing; user does not need to say "read skill" each time.
```

Add **separate** `.mdc` files for repo-specific standards (style, language, stack), keeping each file focused.

**Rule file format:**

```markdown
---
description: Shown in Cursor rule UI
alwaysApply: false
globs: "**/*.{ts,tsx}"
---

# Your rule content
```

| Field | Use |
|-------|-----|
| `alwaysApply: true` | Every chat in this project |
| `globs` | When matching files are in context |
| `alwaysApply: false` + no globs | Agent-request / manual rule (Cursor UI) |

### 3. Verify

1. **Settings → Rules** — project `.mdc` files listed.
2. `ls ~/.cursor/skills/as-*` — ten command skills linked.
3. `ls ~/.agents/skills/spec-driven-development` — workflows present.
4. In Agent chat, run `/as-spec` or `/as-review` and confirm the skill body is followed.

---

## How agents should use skills

1. **Discover** — `/as-*` for lifecycle hops, or `using-agent-skills` for phase → skill name.
2. **Read** — full process in `~/.agents/skills/<name>/SKILL.md`.
3. **Deep dive** — `~/.agents/references/*.md` or a skill’s own `reference.md` when linked.
4. **Combine** — e.g. `incremental-implementation` + `api-and-interface-design` for an API slice.

Explicit user phrases (“follow TDD”, “use code-review-and-quality”) still help if the agent drifts.

### Phase → skill (quick map)

| You are… | Skill |
|----------|--------|
| Clarifying requirements | `interview-me`, `idea-refine`, `spec-driven-development` |
| Planning tasks | `planning-and-task-breakdown` |
| Implementing | `incremental-implementation`, `frontend-ui-engineering`, `api-and-interface-design` |
| Testing | `test-driven-development`, `browser-testing-with-devtools` |
| Debugging | `debugging-and-error-recovery` |
| Reviewing | `code-review-and-quality`, `code-simplification` |
| Security / performance | `security-and-hardening`, `performance-optimization` |
| Git / CI / ship | `git-workflow-and-versioning`, `ci-cd-and-automation`, `shipping-and-launch` |

Full tree: `skills/using-agent-skills/SKILL.md` in the repo.

---

## Command skills (`as-*`)

Cursor has no native slash commands like Claude Code's `/spec`. This repo ships
**command skills** — thin wrappers rewritten from main's `.claude/commands/`.
Each `/as-*` skill reads the matching workflow from `~/.agents/skills/<name>/SKILL.md`.

| Slash | Loads from `~/.agents/skills/` | Claude equivalent |
|-------|-------------------------------|-------------------|
| `/as-spec` | `spec-driven-development` | `/spec` |
| `/as-plan` | `planning-and-task-breakdown` | `/plan` |
| `/as-constraints` | `constraint-driven-development` | `/constraints` |
| `/as-build` | `incremental-implementation`, `test-driven-development` | `/build` |
| `/as-test` | `test-driven-development` | `/test` |
| `/as-review` | `code-review-and-quality` | `/review` |
| `/as-code-simplify` | `code-simplification` | `/code-simplify` |
| `/as-ship` | personas + `shipping-and-launch` | `/ship` |
| `/as-webperf` | `web-performance-auditor` persona | `/webperf` |
| `/as-a11y` | `accessibility-engineering` + `accessibility-auditor` persona | `/a11y` |

Text after the slash is **$ARGUMENTS** — e.g. `/as-spec add user auth` or `/as-build auto`.

Source: [`cursor/command-skills/`](../cursor/command-skills/). Each skill sets `disable-model-invocation: true`. Override the Cursor install target with `CURSOR_SKILLS_DIR` if needed.

---

## Alternate: project-local skills in `.cursor/skills/`

If you prefer Cursor’s stock model (workflows discovered as project/user skills without `~/.agents`), sync the tree instead of using the split:

```bash
mkdir -p .cursor/skills
rsync -a /path/to/agent-skills/skills/ .cursor/skills/
```

Then either skip `/as-*`, or adapt the wrappers to read `.cursor/skills/<name>/SKILL.md`. This guide’s default remains the split install above.

---

## What not to do

| Avoid | Do instead |
|-------|------------|
| Paste all skills into one rule | Point at `~/.agents/skills/` (or project skills in the alternate setup) |
| Rsync full `skills/` into `~/.cursor/skills/` *and* use split `/as-*` | Pick one layout |
| Many `alwaysApply: true` rules | One routing rule + focused globs rules |
| Rely on `.cursorrules` only | Migrate to `.mdc` + skills |
| Expect personas to auto-load | `/as-ship` / `/as-webperf` / `/as-a11y` read `~/.agents/agents/` |

---

## Context tips

- Keep **always-on** rules small (routing + 1–2 non-negotiables).
- Let **skills** carry long checklists and rationalization tables.
- Add phase-specific **globs** rules only when needed (e.g. `**/*.py`, `**/components/**`).
- Nudge by skill name if verification steps are skipped.

---

## Personas (`agents/`)

Persona markdown under `agent-skills/agents/` (also linked at `~/.agents/agents/`) is **not** auto-loaded by Cursor. `/as-ship`, `/as-webperf`, and `/as-a11y` read those files explicitly. You can also paste a persona into chat or distill a short `.mdc` checklist.

---

## Troubleshooting

| Symptom | Check |
|---------|--------|
| `/as-*` missing | Ran `cursor/install.sh`? Symlink under `~/.cursor/skills/as-*`? |
| Workflow not found | Ran `pi/install.sh`? `~/.agents/skills/<name>/SKILL.md` exists? |
| Rules ignored | Extension `.mdc`? Correct `alwaysApply` / `globs`? |
| Stale workflow | Re-run `pi/install.sh` to refresh `~/.agents` links |
| Duplicate instructions | Remove skill content from rules; keep one source |
| Wrong skill picked | Narrow `description` in custom skills; nudge in chat |
| "An unexpected error occurred on our servers" right after attaching a skill with `/`, and every later message in that chat fails too | Known Cursor-side issue, tracked in [#494](https://github.com/addyosmani/agent-skills/issues/494): Cursor pulls the attached `SKILL.md` into the request and the failure happens on its side, not in the skill. Start a new chat and reference the skill by name in plain text ("Use the test-driven-development skill to …") instead of attaching it. |

---

## Checklist (new project)

- [ ] `pi/install.sh` → workflows in `~/.agents/skills/`
- [ ] `cursor/install.sh` → `/as-*` only under `~/.cursor/skills/`
- [ ] Optional: `.cursor/rules/agent-skills.mdc` with routing hint
- [ ] Add repo-specific rules as separate small `.mdc` files
- [ ] Skip giant `.cursorrules` unless required by legacy tooling

---

## See also

- [getting-started.md](getting-started.md)
- [../README.md](../README.md) — Cursor quick blurb
- Upstream: [github.com/addyosmani/agent-skills](https://github.com/addyosmani/agent-skills)

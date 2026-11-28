---
name: as-a11y
description: >-
  Runs an accessibility audit via the accessibility-auditor persona. Use when the user invokes /as-a11y or asks for a WCAG/a11y audit.
disable-model-invocation: true
---

# as-a11y

## User input

Text after `/as-a11y` is **$ARGUMENTS** — URL, component, artifact paths, or pasted axe/pa11y JSON.

## Workflow

1. Read and follow `~/.agents/skills/accessibility-engineering/SKILL.md`.
2. Run the accessibility audit workflow below.

`/as-a11y` runs a dedicated accessibility audit. It checks keyboard navigation, screen reader support, color contrast, form labeling, and structural WCAG 2.2 AA compliance.

## Determine the mode

**Deep mode** — activate when any of these is available:
- An axe-core or pa11y JSON report file (generate a combined report using the audit-script path instructions in the loaded `accessibility-engineering` skill)
- A live URL — the agent can instruct the user to run the audit script above
- Chrome DevTools MCP (for live DOM inspection, contrast checking, and rendering analysis)

**Quick mode** — default when no tool output is available. Scan source code for structural anti-patterns (missing labels, div-as-button, no alt text, skipped heading levels).

## Run the audit

Launch a Task subagent with `subagent_type: generalPurpose`. Include the full persona from `~/.agents/agents/accessibility-auditor.md` (or a project `agents/accessibility-auditor.md` override). Pass it explicitly:

- The files, components, or diff under review
- Any artifact paths (axe-core JSON, pa11y JSON, audit script output)
- The target URL or component when known
- A note on which mode you expect (Quick or Deep), so the agent surfaces missing inputs if Deep was intended

If the Task tool is unavailable, adopt the `accessibility-auditor` persona directly in this session and run the audit.

The subagent returns a WCAG scorecard, a ranked list of findings by severity, positive observations, and remediation guidance with code examples.

## Output

Return the full audit report to the user. No synthesis or merge step is needed — this is a single-persona command.

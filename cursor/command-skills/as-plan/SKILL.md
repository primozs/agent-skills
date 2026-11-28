---
name: as-plan
description: >-
  Breaks a spec into an ordered, dependency-aware task plan. Use when the user invokes /as-plan or asks to plan implementation tasks.
disable-model-invocation: true
---

# as-plan

## User input

Text after `/as-plan` is **$ARGUMENTS** — optional focus (module, area) or plan constraints.

## Workflow

1. Read and follow `~/.agents/skills/planning-and-task-breakdown/SKILL.md`.
2. Apply the kickoff steps below.

Read the existing spec (SPEC.md or equivalent) and the relevant codebase sections. Then:

1. Enter plan mode — read only, no code changes
2. Identify the dependency graph between components
3. Slice work vertically (one complete path per task, not horizontal layers)
4. Write tasks with acceptance criteria and verification steps
5. Add checkpoints between phases
6. Present the plan for human review

Save the plan to tasks/plan.md and the task list to tasks/todo.md. If the project's agent rules or the user designate an issue tracker, create one tracker item per task and keep the plan's Task List section as an ordered index of tracker item IDs or links.

If tasks/plan.md or tasks/todo.md already exists with unchecked tasks for different work, stop and ask before writing — never silently overwrite an incomplete plan.

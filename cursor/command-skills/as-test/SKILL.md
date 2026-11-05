---
name: as-test
description: >-
  Drives work with tests — red-green-refactor for bugs and behavior changes. Use when the user invokes /as-test or asks to fix a bug with TDD.
disable-model-invocation: true
---

# as-test

## User input

Text after `/as-test` is **$ARGUMENTS** — the bug, behavior, or area to cover with tests.

## Workflow

1. Read and follow `~/.agents/skills/test-driven-development/SKILL.md`.
2. Apply the kickoff steps below.

For new features:
1. Write tests that describe the expected behavior (they should FAIL)
2. Implement the code to make them pass
3. Refactor while keeping tests green

For bug fixes (Prove-It pattern):
1. Write a test that reproduces the bug (must FAIL)
2. Confirm the test fails
3. Implement the fix
4. Confirm the test passes
5. Run the full test suite for regressions

For browser-related issues, also read and follow `~/.agents/skills/browser-testing-with-devtools/SKILL.md` to verify with Chrome DevTools MCP.

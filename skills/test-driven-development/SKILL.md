---
name: test-driven-development
description: "Enforce strict RED-GREEN-REFACTOR test-driven development when implementing any feature or bugfix. Use before writing implementation code: write a failing test first, watch it fail, write minimal code to pass, watch it pass, and refactor."
---

# test-driven-development

Enforce disciplined RED-GREEN-REFACTOR test-driven development for every feature and bugfix.

## When to Use

  - Implementing any new feature, behavior change, or bugfix.
  - Always invoke BEFORE writing production implementation code.

## Steps

1.  **RED - Write a failing test**: Write the smallest test that specifies the desired behavior or reproduces the bug.
2.  **Verify failure**: Run the test and confirm it fails for the expected reason (not a syntax or setup error).
3.  **GREEN - Write minimal code**: Write only the minimal production code required to make the failing test pass.
4.  **Verify pass**: Run the test suite and confirm the new test and all existing tests pass.
5.  **REFACTOR**: Clean up duplication or structure while keeping all tests green, then commit.

## Gotchas

  - If production code was written before a failing test, delete the untested code and start from RED.
  - Do not write speculative code or extra features not covered by a failing test.

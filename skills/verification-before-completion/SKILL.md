---
name: verification-before-completion
description: "Verify that work is actually complete and passing with fresh evidence before claiming success. Use before declaring any task, bugfix, or feature done, ensuring every claim is backed by freshly run commands and observed outputs."
---

# verification-before-completion

Require fresh, concrete evidence before claiming a task, fix, or build is complete.

## When to Use

  - Immediately before stating that a bug is fixed, a feature is complete, or tests pass.
  - Whenever you are tempted to say "this should work now" without running a verification command.

## Steps

1.  **Identify verification criteria**: Determine the exact command(s) that prove the change works (tests, build, typecheck, linter, or reproduction script).
2.  **Run fresh checks**: Execute the verification commands AFTER your final edit.
3.  **Inspect full output**: Read the actual exit code and output, not just a partial snippet.
4.  **Report with evidence**: State what you ran and the exact observed result (e.g., "42 passed, 0 failed").

## Gotchas

  - Never rely on an earlier test run from before your last edit.
  - Never claim something is fixed if a test was skipped or failed.

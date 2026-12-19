---
name: finishing-a-development-branch
description: "Complete and integrate a finished development branch after all tasks and tests pass. Use when implementation is complete, all tests pass, and you need to verify readiness, present integration options (merge, PR, or keep), and clean up the worktree."
---

# finishing-a-development-branch

Verify that a development branch is ready for integration, present clear next-step options, and clean up temporary worktrees.

## When to Use

  - All planned implementation tasks are complete and code review is finished.
  - Ready to merge, open a pull request, or archive a development branch.

## Steps

1.  **Verify full test suite**: Run all tests and linters on the branch and confirm zero failures.
2.  **Check git status**: Ensure there are no untracked temporary files or uncommitted changes.
3.  **Present integration options**: Ask the user how they want to proceed:
      - Merge locally into the base branch.
      - Push and create a pull request.
      - Keep the branch as-is for later.
      - Discard the branch.
4.  **Execute chosen option**: Perform the merge, push/PR creation, or cleanup.
5.  **Clean up worktree**: If working in a Git worktree, remove it cleanly once the branch is integrated or no longer needed.

## Gotchas

  - Never merge or open a PR with failing tests or unaddressed review blockers.
  - Confirm with the user before deleting a branch or discarding uncommitted work.

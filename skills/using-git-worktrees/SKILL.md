---
name: using-git-worktrees
description: "Create an isolated workspace on a new branch before starting feature work or executing implementation plans. Use when starting feature work that needs isolation from the current workspace, running project setup, and verifying a clean test baseline."
---

# using-git-worktrees

Set up an isolated Git worktree and branch so feature work stays cleanly separated from your main workspace.

## When to Use

  - At the start of feature implementation or plan execution.
  - When you need to work on a new branch without disturbing uncommitted changes in the main checkout.

## Steps

1.  **Choose branch and path**: Pick a descriptive branch name and a clean worktree directory path outside or ignored by the main repo.
2.  **Create the worktree**: Run `git worktree add <path> -b <branch-name>` (or use your harness's native worktree tool).
3.  **Run project setup**: Install dependencies or copy required local config files into the new worktree.
4.  **Verify clean baseline**: Run the project's test suite to confirm all existing tests pass before making any changes.

## Gotchas

  - Always verify the worktree directory is gitignored if placed inside the repository.
  - Do not start implementing until the baseline test suite passes.

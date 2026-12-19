---
name: subagent-driven-development
description: "Execute implementation plans by dispatching a fresh subagent per task with a review after each task. Use when executing implementation plans with independent or sequential tasks in the current session where maximum thoroughness and clean per-task context are desired."
---

# subagent-driven-development

Execute an implementation plan by dispatching a fresh subagent for each task, followed by a focused review after every task and a final whole-branch review.

## When to Use

  - Executing a multi-task implementation plan when subagent tools are available and high rigor is needed.
  - Preventing context rot on long-running implementation sessions.

## Steps

1.  **Prepare the workspace**: Ensure you are on an isolated branch or worktree with a passing test baseline.
2.  **Dispatch per-task implementer**: For each task in the plan, spawn a fresh subagent with only the task description, relevant file paths, and project conventions.
3.  **Review each task**: After the implementer finishes, dispatch a fresh reviewer subagent to verify the diff against the task requirements and check for bugs.
4.  **Fix before moving on**: Address any critical or important review findings before dispatching the next task.
5.  **Whole-branch review**: After all tasks pass, run the full test suite and perform one final whole-branch review.

## Gotchas

  - Give each subagent precisely scoped context rather than dumping the entire conversation history.
  - Do not proceed to the next task if the current task has unresolved critical review issues.

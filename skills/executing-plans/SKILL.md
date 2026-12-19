---
name: executing-plans
description: "Execute an implementation plan inline in the current session as the implementer. Use when your human partner chooses inline execution, when no subagent tool is available, or when working through a written plan step by step in a single context with a final whole-branch review."
---

# executing-plans

Execute a written implementation plan sequentially in the current session, keeping tests green and finishing with a full branch review.

## When to Use

  - Executing an approved implementation plan inline in the current session.
  - When subagent dispatch is unavailable or unnecessary for the size of the plan.

## Steps

1.  **Load the plan**: Read the entire implementation plan and verify the starting workspace and test baseline are clean.
2.  **Execute task by task**: Follow the plan in order. For each task, apply test-driven development (write failing test, implement minimal code, verify green, commit).
3.  **Track progress**: Mark each task complete as you go and note any deviations or discoveries.
4.  **Handle blockers**: If a task assumption is wrong, pause and clarify with the user rather than silently diverging from the plan.
5.  **Final review**: Once all tasks are complete, run the full test suite and trigger a whole-branch code review before finishing the branch.

## Gotchas

  - Do not skip verification steps between tasks.
  - Avoid making unrelated refactors outside the plan scope.

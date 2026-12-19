---
name: writing-plans
description: "Create detailed, bite-sized implementation plans from an approved design. Use when you have an approved design or spec and need to break the work into sequential tasks with exact file paths, code changes, and verification steps before writing code."
---

# writing-plans

Break an approved design into a concrete, step-by-step implementation plan that any developer or agent can execute without guessing.

## When to Use

  - Immediately after a design or spec has been approved (e.g., after brainstorming).
  - Before starting implementation on a multi-file feature, refactor, or architecture change.

## Steps

1.  **Review the approved design**: Confirm scope, constraints, and acceptance criteria.
2.  **Decompose into bite-sized tasks**: Break the work into small, focused tasks (each taking a few minutes to implement and verify).
3.  **Specify exact details per task**: For each task, include exact file paths, the specific behavior or code change, and the exact test or command to verify it.
4.  **Order by dependency**: Sequence tasks so each builds cleanly on the previous one and keeps tests green.
5.  **Save and review the plan**: Write the plan to a markdown file and confirm with the user whether to execute inline (`executing-plans`) or via subagents (`subagent-driven-development`).

## Gotchas

  - Avoid vague tasks like "implement backend logic". Every task must name concrete files and a runnable verification step.
  - Do not start writing production code before the plan is complete and approved.

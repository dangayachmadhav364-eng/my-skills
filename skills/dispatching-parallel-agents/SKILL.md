---
name: dispatching-parallel-agents
description: "Coordinate concurrent subagent workflows when facing 2 or more independent tasks without shared state or sequential dependencies. Use when multiple independent investigations, file edits, or test suites can safely run in parallel."
---

# dispatching-parallel-agents

Dispatch multiple independent subagents concurrently to speed up work that has no shared mutable state or sequential dependencies.

## When to Use

  - Facing 2 or more independent tasks (e.g., investigating separate bugs, reviewing separate modules, or implementing disjoint components).
  - Tasks do not edit the same files or depend on each other's outputs.

## Steps

1.  **Verify independence**: Confirm the tasks have no overlapping file writes, shared database state, or ordering dependencies.
2.  **Define clear boundaries**: Write a self-contained prompt for each subagent specifying its exact scope, target files, and expected output format.
3.  **Dispatch in parallel**: Launch all independent subagents in a single turn.
4.  **Synthesize and verify**: Collect all results, check for any unexpected conflicts, and run a unified verification pass (such as the full test suite).

## Gotchas

  - Never run parallel agents that modify the same files or compete for the same test ports/databases.
  - Always verify the combined result after all parallel agents finish.

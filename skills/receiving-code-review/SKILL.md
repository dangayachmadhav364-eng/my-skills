---
name: receiving-code-review
description: "Handle code review feedback with technical rigor and verification before implementing suggestions. Use when receiving code review comments, especially if feedback seems unclear, incomplete, or technically questionable, rather than blindly agreeing or implementing."
---

# receiving-code-review

Evaluate and respond to code review feedback with technical rigor rather than performative agreement or blind implementation.

## When to Use

  - Whenever you receive code review feedback from a human or another agent.
  - Before applying suggested changes, especially when a suggestion seems unclear or contradicts existing constraints.

## Steps

1.  **Read and understand each comment**: Verify the exact lines and behavior the reviewer is referencing.
2.  **Verify technically**: Check the codebase, tests, and specs to confirm whether the reviewer's concern is valid.
3.  **Clarify ambiguity**: If a comment is unclear, ask a concrete clarifying question before editing code.
4.  **Implement valid fixes with tests**: Apply confirmed fixes, add or update tests to cover the issue, and verify the test suite passes.
5.  **Push back constructively when needed**: If a suggestion would break requirements or introduce a bug, explain why with evidence and propose an alternative.

## Gotchas

  - Never blindly apply a reviewer's suggestion without verifying it against the actual code and tests.
  - Avoid empty phrases like "Great catch!" when a comment needs technical clarification or pushback.

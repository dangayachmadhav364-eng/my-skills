---
name: requesting-code-review
description: "Dispatch a code review when completing tasks, implementing major features, or before merging to verify work meets requirements. Use to catch issues early, review against the plan, and categorize findings by severity."
---

# requesting-code-review

Request a focused, objective code review against the plan and requirements before merging or moving to the next milestone.

## When to Use

  - Completing a major feature, milestone, or whole branch before merging.
  - When stuck and needing a fresh perspective, or after fixing a complex bug.

## Steps

1.  **Prepare concise context**: Provide a brief description of what was built, the plan or requirements, and the exact commit range (`BASE_SHA..HEAD_SHA`). Do not dump raw session history.
2.  **Run the review**: Have a reviewer (or fresh reviewer subagent) evaluate correctness, edge cases, security, and adherence to requirements.
3.  **Act on feedback by severity**:
      - Fix **Critical** issues immediately.
      - Fix **Important** issues before proceeding.
      - Note **Minor** issues for later.
      - Push back with clear technical reasoning if a finding is incorrect.

## Gotchas

  - Never skip review just because a change "looks simple".
  - Never proceed with unresolved Critical or Important issues.

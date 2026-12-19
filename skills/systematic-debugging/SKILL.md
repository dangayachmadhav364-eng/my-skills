---
name: systematic-debugging
description: "Enforce a rigorous, hypothesis-driven debugging protocol before writing fixes. Mandates reproducing deterministically, isolating the root cause, verifying hypotheses via minimal inspection commands, and supplying regression tests. Use when troubleshooting complex bugs, test failures, or unexpected system errors."
---

# Systematic Debugging Protocol

Never guess or scatter trial-and-error code fixes. Enforce a scientific, hypothesis-driven debugging loop.

## When to Use

  - Troubleshooting complex bugs, failing test suites, production errors, or unexpected system behavior.
  - Whenever a quick patch fails or the root cause of an issue is unclear.

## Debugging Steps

1.  **Reproduce & Isolate**:
      - Establish a deterministic reproduction script, failing test case, or exact error trace. Never attempt a fix without a reliable reproduction.
2.  **Formulate Hypotheses**:
      - List the top 2-3 most probable root causes ranked by likelihood based on recent changes, error signatures, and system state.
3.  **Verify with Minimal Probes**:
      - Design the minimal log, test, or inspection command needed to confirm or falsify each hypothesis before touching application logic.
4.  **Targeted Fix & Regression Test**:
      - Implement the precise fix addressing the root cause, and write a dedicated regression test to prevent recurrence.

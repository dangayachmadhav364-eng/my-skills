---
name: propose-security-hardening
description: "Develop evidence-backed structural security hardening proposals from vulnerability disclosures, audit findings, or source code. Use when addressing systemic security weaknesses, comparing architectural mitigations beyond tactical patches, evaluating trust boundaries, or planning proportionate security improvements."
---

# propose-security-hardening

Identify structural changes that address demonstrated security problems, compare meaningful alternatives, and recommend a proportionate next step backed by concrete evidence.

## When to Use

  - Turning vulnerability findings, security disclosures, or code review issues into systemic hardening proposals.
  - Evaluating whether a security issue needs an architectural change or just a local tactical fix.
  - Comparing security tradeoffs across trust boundaries, privilege isolation, or control ownership.

## Steps

1.  **Ground in evidence.** Treat source code, disclosures, and reports as evidence. Confirm the affected revision or scope when available, and clearly separate observed behavior, inference, and proposed behavior.
2.  **Diagnose structural causes.** Look for shared violated invariants, dispersed control ownership, excessive authority, weak isolation, or areas requiring repeated tactical patches.
3.  **Avoid over-engineering.** If independent findings are best solved by local fixes, say so directly rather than manufacturing an architectural project.
4.  **Compare concrete options.** For each worthwhile structural opportunity:
      - Map which findings each option eliminates or mitigates, and which tactical fixes remain necessary.
      - Compare tradeoffs (complexity, operational cost, blast radius, migration risk) using a concise table or before-and-after boundary diagram.
      - Explain the mechanism behind expected costs and how to validate uncertainty instead of inventing measurements.
5.  **Recommend a proportionate next step.** State the recommended option under known constraints, cite exact evidence/source locations, and specify what new evidence or priority would change the recommendation.

## Gotchas

  - A proposal does not prove a vulnerability is fixed; clearly state verification criteria for any recommended change.
  - Keep before-and-after comparisons at the same abstraction level so boundary shifts are obvious.
  - Scale depth to the prompt: give a concise recommendation for a focused question, or a full multi-opportunity plan when requested.

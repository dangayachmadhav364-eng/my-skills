---
name: retro
description: "Run a post-session engineering retrospective to improve the coding agent's environment, steering files, automated checks, and workflow. Use after a difficult or long session to diagnose repeated friction, rank root causes by severity, and propose concrete guardrails."
---

# retro

Review a completed work session to identify systemic friction in the workflow, codebase, or agent instructions, and propose concrete environment improvements ranked by severity.

## When to Use

  - After a session where the agent made repeated mistakes, misunderstood project conventions, or got stuck in loops.
  - After shipping a milestone, to capture lessons into steering files (`AGENTS.md`, `GLOSSARY.md`, linters, or tests).

## Steps

1.  **Review the friction points.** Scan the session for wasted cycles, misunderstandings, broken assumptions, missing feedback loops, or manual workarounds.
2.  **Categorize root causes:**
      - **Missing automated checks**: Bugs that a typecheck, linter, or unit test should have caught immediately.
      - **Navigation or naming friction**: Ambiguous terms, undocumented conventions, or scattered files.
      - **Steering/instruction gaps**: Rules that belong in `AGENTS.md`, `GLOSSARY.md`, or a skill.
      - **Tooling or workflow bottlenecks**: Slow feedback loops or missing scripts.
3.  **Rank findings by severity.** Order from highest recurring cost to lowest.
4.  **Propose concrete fixes.** For each finding, give:
      - **What happened** (brief evidence from the session)
      - **Root cause**
      - **Exact fix** (the specific rule, lint check, script, or doc snippet to add)

## Gotchas

  - Focus on systemic fixes that prevent the class of problem from recurring, not one-off scolding.
  - Keep proposed steering-file additions short; bloated instruction files degrade agent adherence.

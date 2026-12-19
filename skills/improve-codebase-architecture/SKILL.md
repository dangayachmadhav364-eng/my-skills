---
name: improve-codebase-architecture
description: "Survey a codebase or system design for deepening opportunities based on John Ousterhout's A Philosophy of Software Design. Use when fighting software entropy, identifying shallow modules, leaky abstractions, or tangled seams, or planning targeted refactoring to simplify interfaces."
---

# improve-codebase-architecture

Survey a codebase or design to find high-leverage "deepening opportunities" where complex functionality can be hidden behind simpler, cleaner module interfaces.

## When to Use

  - A codebase feels harder to change than it should, or AI-generated edits have introduced sprawl and shallow wrapper layers.
  - Reviewing a repository or architecture to find the best refactoring candidates before adding new features.
  - Evaluating module boundaries, seams, and coupling.

## Core Principle

Prefer **deep modules** (lots of functionality behind a simple, narrow interface) over **shallow modules** (complex interfaces or pass-through wrappers that add cognitive load without hiding complexity).

## Steps

1.  **Survey the structure.** Map the main modules, boundaries, and data flows.
2.  **Hunt for architectural friction:**
      - **Shallow modules and pass-throughs**: Wrappers that just forward arguments without simplifying the caller's job.
      - **Information leakage**: Multiple modules sharing knowledge of the same internal format, schema, or implementation detail.
      - **Temporal decomposition**: Code split by execution order rather than by information/responsibility, forcing callers to coordinate steps.
      - **Tangled seams**: Hard-to-test boundaries where business logic is fused directly with I/O, framework glue, or UI state.
3.  **Rank candidates by leverage.** Present 3 to 5 concrete deepening opportunities ordered by impact vs. refactoring risk.
4.  **Detail each candidate.** For each opportunity, show:
      - **Current friction** (exact files/modules and why it hurts)
      - **Proposed deeper interface** (what the caller sees after)
      - **Complexity hidden** (what moves inside the module)
      - **Migration risk** (low/medium/high and safe boundary tests)
5.  **Let the user pick one.** Grill through the chosen candidate before touching code.

## Gotchas

  - Treat this as a targeted survey, not a full rewrite; recommend small, high-leverage boundary improvements.
  - Do not split a cohesive module into smaller files just to reduce line count if it increases cross-file coupling.

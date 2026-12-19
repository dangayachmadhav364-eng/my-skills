---
name: to-tickets
description: "Break any plan, spec, or conversation into vertical tracer-bullet tickets with explicit blocking dependencies. Use when converting a feature spec or rough plan into small, independently shippable work slices instead of horizontal layer-by-layer tasks."
---

# to-tickets

Convert a plan, spec, or discussion into a dependency-ordered set of small, vertical **tracer-bullet** tickets that each deliver verifiable end-to-end value.

## When to Use

  - Turning a design doc, spec, or brainstorming session into actionable implementation tickets.
  - Breaking a large feature into parallelizable work items with clear blocking relationships.
  - Replacing horizontal tasks ("build all DB tables", "build all APIs", "build all UI") with vertical slices.

## Steps

1.  **Identify the thinnest tracer bullet first.** Define Ticket 1 as the smallest end-to-end slice that exercises the full path (data -> logic -> interface) and proves the architecture works.
2.  **Slice vertically, not horizontally.** Every subsequent ticket should add a concrete, testable user-facing or system capability rather than an isolated layer that cannot be verified on its own.
3.  **Declare explicit blocking edges.** For each ticket, list `Blocked by:` (exact ticket IDs) so the ready frontier and parallelizable work are immediately obvious.
4.  **Keep each ticket self-contained.** Include:
      - **Title and ID**
      - **Goal / User-visible outcome**
      - **Scope & Seams touched**
      - **Acceptance criteria** (verifiable checks or tests)
      - **Blocked by / Unblocks**
5.  **Validate the graph.** Confirm there are no circular dependencies, no mega-tickets hiding multiple decisions, and that the first ticket can start immediately.

## Gotchas

  - Reject tickets whose only acceptance criterion is "code written"; every ticket needs an observable behavior or test.
  - If a ticket requires an unresolved design decision, split out the decision first instead of burying it inside an implementation ticket.

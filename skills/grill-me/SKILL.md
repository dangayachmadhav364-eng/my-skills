---
name: grill-me
description: "Run a focused, relentless interview to stress-test a plan, design, feature, or decision before building. Use when the user asks to be grilled, wants to expose blind spots in an idea, or needs every branch of a decision tree resolved one question at a time until a shared understanding is reached."
---

# grill-me

Interview the user relentlessly about a plan, design, or decision until every major branch of the decision tree is resolved and both sides share an exact understanding.

## When to Use

  - The user says "grill me" or wants their plan, architecture, or idea stress-tested before starting work.
  - A requirement feels clear on the surface but hides edge cases, tradeoffs, or unspoken assumptions.
  - Before writing a spec, kicking off a project, or making a high-stakes decision (code or non-code).

## Steps

1.  **Map the decision tree mentally.** Identify the core goal, hidden assumptions, edge cases, constraints, and failure modes.
2.  **Ask one sharp question at a time.** Walk down each branch of the decision tree sequentially. Resolve dependencies between decisions before moving to the next branch.
3.  **Give your recommended answer.** For every question, briefly state what you recommend and why, so the user can either confirm quickly or push back with their real constraint.
4.  **Explore first when possible.** If a question can be answered by reading provided files, code, or context, check it yourself instead of asking the user.
5.  **Challenge vague answers.** If an answer hides a tradeoff ("make it fast and flexible"), expose the tension and force a concrete priority.
6.  **Close with a crisp summary.** Once no open branches remain, summarize the locked-in decisions, explicit non-goals, and next step.

## Gotchas

  - Never dump a wall of 10 questions at once; one focused question per turn keeps thinking sharp.
  - Do not start implementing or drafting the final deliverable until the grilling session is complete.

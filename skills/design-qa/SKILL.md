---
name: design-qa
description: "Audit a rendered UI implementation against its source design (mockup, screenshot, Figma frame, or visual spec) before handoff. Use when checking visual fidelity, spotting design drift across typography, spacing, colors, images, and copy, or producing a structured repair checklist and fidelity ledger."
---

# design-qa

Perform a rigorous, evidence-backed visual fidelity comparison between a source design and its rendered implementation before final handoff.

## When to Use

  - Comparing a built webpage, component, or app screen against a mockup, screenshot, or visual concept.
  - Running a pre-handoff visual QA pass to eliminate design drift.
  - Auditing whether an implementation matches an approved visual spec across desktop and mobile viewports.

Do not use this skill for open-ended UX critique or product discovery; use a design critique workflow for that.

## Steps

1.  **Match the comparison state.** Confirm both the source design and implementation represent the same viewport, theme, route, auth state, and interaction state. Call out any state mismatch first to avoid false precision.
2.  **Inspect at two zoom levels.**
      - **Full-view pass**: Judge overall composition, hierarchy, layout rhythm, density, first-viewport balance, and responsive structure.
      - **Focused-region pass**: Zoom into dense areas where small drift breaks polish (nav bars, buttons, cards, tables, form inputs, icons, chart labels, and mobile line breaks).
3.  **Audit all five required fidelity surfaces:**
      - **Typography and fonts**: Font family, personality, scale, weight, line-height, and wrapping across headings, body, labels, controls, and tables.
      - **Spacing and layout rhythm**: Margins, padding, container alignment, borders, radii, and visual balance.
      - **Colors and tokens**: Background blending, gradients, contrast, borders, and semantic state colors.
      - **Images and icons**: Asset loading, cropping/framing, icon metaphor, stroke/fill consistency, optical weight, and alignment.
      - **Copy and content**: Run an above-the-fold copy diff; flag unapproved additions, renamed CTAs, reordered items, or prompt text leaking into the UI.
4.  **Verify real behavior.** Flag inert controls, placeholder interactions, missing null/empty/loading states, or mock shortcomings that need a design decision.
5.  **Produce a fidelity ledger.** Record each finding in a concise table with: **Mismatch**, **Source Evidence**, **Render Evidence**, and **Fix Needed (or Intentional Deviation)**.

## Gotchas

  - Distinguish genuine design drift from intentional product or code constraints; if a deviation might be intentional, flag it as a question rather than assuming error.
  - Build, lint, or dependency troubleshooting does not count as design QA.
  - Do not pass QA from a zoomed-out overview alone when typography, icons, or dense controls are unreadable.

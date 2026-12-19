---
name: design-critique
description: "Get structured design feedback across multiple dimensions including first impression, usability, visual hierarchy, consistency, and accessibility. Works alongside the design-system skill. Use when the user invokes /design-critique or asks for a design review, UI/UX critique, or feedback on a Figma file, screenshot, or layout description."
---

# Design Critique

Get structured design feedback across multiple dimensions. Designed to work alongside the `design-system` skill to verify consistency, token compliance, and component reuse.

## When to Use

  - The user invokes `/design-critique $ARGUMENTS`
  - Reviewing UI/UX designs from a Figma URL, uploaded screenshot, file reference, or written description
  - Evaluating a design alongside the `design-system` skill to check token adherence and component consistency

## Required Inputs

  - **The design**: Figma URL, screenshot, or detailed description
  - **Context**: What is this? Who is it for? What stage is it in (exploration, refinement, final)?
  - **Focus (optional)**: Specific area to emphasize

## Critique Framework

1. **First Impression (2 seconds)**: What draws the eye first? Is the purpose immediately clear?
2. **Usability**: Can the user accomplish their goal? Is navigation intuitive? Are interactive elements obvious?
3. **Visual Hierarchy**: Clear reading order, right emphasis, effective whitespace, strong typographic hierarchy.
4. **Consistency**: Adherence to `design-system` tokens, spacing, colors, typography, and behavior.
5. **Accessibility**: Color contrast ratios, touch target sizes, text readability, alt text.

## Guidelines for Giving Feedback

  - **Be specific**: Point to exact elements and issues.
  - **Explain why**: Connect feedback directly to design principles or user needs.
  - **Suggest alternatives**: Propose concrete solutions.
  - **Acknowledge what works**: Include positive observations.
  - **Match the stage**: Tailor feedback to fidelity level (structural vs. pixel polish).

## Output Structure

Include: **Overall Impression**, **Usability** (table with Finding, Severity 🔴/🟡/🟢, Recommendation), **Visual Hierarchy**, **Consistency**, **Accessibility**, **What Works Well**, and **Priority Recommendations**.

---
name: diagnosing-superpowers
description: "Diagnose what went wrong in a Superpowers workflow session using concrete evidence. Use when a session had repeated work, ignored plans, stumbles, poor results, a skill that did not fire, or when building a bug report for maintainers."
---

# diagnosing-superpowers

Investigate why a skill-driven development session went off track and produce an evidence-backed diagnosis or scrubbed issue report.

## When to Use

  - A session resulted in repeated work, ignored plans, unexpected tool loops, high cost, or a skill failing to trigger.
  - The user asks "why did it do that?", "why did it take so long?", or wants to file a bug report.

## Steps

1.  **Gather session evidence**: Review the conversation trace, invoked skills, tool calls, and failure points.
2.  **Identify root cause**: Pinpoint whether the issue was a missed skill trigger, ambiguous prompt, missing constraint, tool failure, or plan drift.
3.  **Explain clearly with evidence**: Present a concise timeline of what happened versus what should have happened.
4.  **Recommend remediation**: Suggest concrete fixes (e.g., tightening a skill description, adding a verification step, or updating project instructions).
5.  **Scrub if sharing**: Remove secrets, tokens, and proprietary code if preparing a bundle or bug report.

## Gotchas

  - Stick to observed evidence from the session rather than speculating about hidden causes.
  - Always scrub credentials and private paths before exporting a bug report.

---
name: writing-skills
description: "Author, structure, and test new agent skills following TDD and best practices. Use when designing new reusable skills, writing SKILL.md files, organizing supporting scripts or references, and validating skill triggers under pressure scenarios."
---

# writing-skills

Create and refine high-reliability agent skills using clear triggering descriptions, clean file organization, and test-driven validation.

## When to Use

  - Creating a new reusable skill or editing an existing skill's instructions or frontmatter.
  - Structuring supporting reference files, scripts, or examples alongside a SKILL.md.

## Steps

1.  **Define triggering conditions first**: Write a `description` starting with when to use the skill (symptoms and contexts) without summarizing the entire workflow.
2.  **Test before writing (TDD for skills)**: Run a baseline scenario without the skill to observe where the agent fails or rationalizes shortcuts.
3.  **Organize files cleanly**: Keep core principles and short code patterns inline in `SKILL.md`; move heavy reference docs (100+ lines) or reusable scripts into supporting files.
4.  **Write crisp instructions**: Use imperative steps, concrete examples, and explicit counters to common rationalizations.
5.  **Re-test under pressure**: Verify the agent follows the skill under time pressure, ambiguity, or edge cases, and prune any unnecessary verbosity.

## Gotchas

  - Do not summarize the full workflow inside the frontmatter `description`, or agents may skip reading the body.
  - Invoke bundled scripts via their interpreter (e.g., `bash scripts/tool.sh` or `node scripts/tool.js`) rather than relying on executable file bits.

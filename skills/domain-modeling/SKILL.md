---
name: domain-modeling
description: "Build and sharpen a project's ubiquitous language (GLOSSARY.md) and Architecture Decision Records (ADRs). Use when defining domain terms, eliminating naming ambiguity across code and docs, creating or updating a project glossary, or documenting why key architectural decisions were made."
---

# domain-modeling

Establish a concise, shared ubiquitous language (`GLOSSARY.md`) and lightweight Architecture Decision Records (`ADRs`) so humans and agents use exact, consistent terms across code, docs, and prompts.

## When to Use

  - Starting a new project or untangling a codebase where the same concept has multiple names.
  - Creating or updating a `GLOSSARY.md` to reduce verbosity and token waste across sessions.
  - Capturing hard-to-explain design choices in ADRs so future sessions do not accidentally undo them.

## Steps

1.  **Extract candidate terms.** Identify recurring concepts, entities, states, and workflows from the conversation, codebase, or docs.
2.  **Collapse synonyms and flag ambiguities.** If two words refer to the same thing (for example, "ticket" vs. "issue" vs. "task"), pick one canonical term and explicitly list terms to avoid.
3.  **Define relationships.** State how core entities relate to each other in one crisp sentence each (cardinality, ownership, lifecycle).
4.  **Write or update `GLOSSARY.md`.** Organize into three tight sections:
      - **Language**: Canonical term, one-line definition, and `Avoid:` synonyms.
      - **Relationships**: Explicit entity links.
      - **Resolved Ambiguities**: Past naming conflicts and how they were settled.
5.  **Record key decisions as ADRs.** For non-obvious architectural choices, write a short ADR with: **Context**, **Decision**, **Consequences**, and **Alternatives Rejected**.

## Gotchas

  - Keep definitions terse; a glossary that reads like a textbook will not be followed.
  - Always update the glossary when a concept splits or renames rather than letting stale terms linger.

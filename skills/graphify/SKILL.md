---
name: graphify
description: "Run an Abstract Syntax Tree (AST) analysis pass over a codebase to map structural relationships, identify core modules or \"god nodes,\" and generate a queryable local wiki (`graphify-out/`). Use when exploring unfamiliar codebases, large repositories, or complex documentation trees."
---

# Graphify (AST & Codebase Mapping)

Analyze codebases and document trees via Abstract Syntax Tree (AST) parsing to map structural dependencies and create a queryable local wiki (`graphify-out/`).

## When to Use

  - Onboarding onto an unfamiliar code repository.
  - Mapping complex multi-package architectures, dependency trees, and structural "god nodes".
  - Generating a structured local wiki to accelerate codebase navigation and architectural understanding.

## Core Workflow

1.  **AST Parsing & Extraction**: Scan the target repository to map files, classes, functions, modules, and cross-references.
2.  **Identify Core Hubs ("God Nodes")**: Highlight the most heavily depended-upon components, central modules, and critical entry points.
3.  **Generate Wiki Output**: Output a structured, queryable knowledge base inside `graphify-out/` summarizing relationships, data flows, and module hierarchies for rapid reference.

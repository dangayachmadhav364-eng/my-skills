---
name: second-brain-vault-architect
description: Manage, audit, expand, de-entangle, and synchronize the Second Brain Obsidian engineering vault. Use when the user asks to analyze, create, edit, audit, fix graph hairballs, or sync markdown notes, course hubs, unit hubs, 80-problem numerical workbooks, or spaced repetition flashcards in the Obsidian wiki vault, or when executing the TLH protocol (update tlh).
---

# Second Brain Vault Architect

Maintain, expand, and de-entangle the Second Brain engineering knowledge vault in strict compliance with the Dandelion Constellation Architecture, active Semesters 1–4 GGSIPU B.Tech Energy Engineering syllabus, zero-tag taxonomy, and automated semantic verification suite.

## When to Use

  - Auditing or repairing broken wikilinks, hollow stubs, orphan notes, or high in-degree hairball nodes in the Obsidian `wiki/` vault
  - Diagnosing and fixing Obsidian Graph View entanglement, spider-hub bloat, or cross-folder hairball bridges
  - Authoring or expanding canonical course topic notes, Subject Hubs, Unit Hubs, solved numerical problem workbooks, or active-recall flashcard decks across active semesters (`01_Semester_1` through `03_Semester_4` and `Viva Prep`)
  - Executing one-way promotion syncs from the primary local vault to the Google Drive fallback/mobile vault
  - Executing the session-closing TLH protocol (`update tlh`)

## Steps

1.  Verify Connected Folder access and load active vault rules:
    
      - Call `obsidian_get_rules` via `client:execute_mcp` on the vault root before creating or modifying notes.
      - If local file operations on a target path (such as `~/Library/CloudStorage/...`) return `Operation not permitted`, ask the user to attach that directory via the Connected Folders UI or provide a 1-click shell script rather than retrying blocked shell commands.

2.  Execute local device operations sequentially to prevent channel timeouts:
    
      - Always set `waitForPreviousTools: true` when chaining multiple `client:` tool calls in a single turn so concurrent requests do not collide on the local device session.
      - Use `client:write_to_file` rather than `obsidian_create_note` when writing large markdown files (over 10 KB, such as 140-problem workbooks or full flashcard decks) to avoid 25-second MCP client timeouts.

3.  Enforce the Dandelion Constellation Architectural Laws and Semester 5-8 External Hibernation on all content:
    
      - **Law 1 (Unbroken Linear Pathways):** Ensure Subject Hubs link to all 4 Unit Hubs, Unit Hubs include `### 🧭 Unit Pathway` and `▶️ Start Unit: [[Topic 1]]`, and every topic note includes `### 🧭 Learning Pathway` directly above its `**Previous:** [[...]]` and `**Next:** [[...]]` wikilinks.
      - **Law 2 (Strict 1:1 Parent Isolation):** Point `**Parent:**` exclusively to the exact Unit Hub (`[[<CODE> Unit <1..4> <Title>]]`) and format `**Subject:** <Course Title>` as plain text so Subject Hubs never exceed `in_degree > 35`. Never point `**Parent:**` to generic thematic hubs or root indexes.
      - **Law 3 (Zero Cross-Course Collisions):** Give overlapping concepts across different courses distinct, course-specific note titles so separate course constellations never merge into a central hairball.
      - **Law 4 (Graph Topology & Hairball De-Entanglement):** Keep Subject Hub outgoing links strictly capped (`out_degree <= 10`) and Unit Hub topic counts capped (`<= 16` topics/unit, `in_degree <= 25`). Convert any cross-course inline body `[[wikilinks]]` inside topic notes to plain text.
      - **Law 5 (Strict Zero-Tags Rule):** Include zero `#tags` in the markdown body and zero `tags:` fields in YAML frontmatter.
      - **Law 6 (Academic Masterclass Depth):** Write canonical topic notes at 800 to 1,500+ words with flush-left (`$$...$$`) LaTeX derivations, single-backslash LaTeX commands, Mermaid diagrams, boxed numerical exam exemplars, executable Python `matplotlib` simulations with rendered `.svg` plots, and industrial design context.
      - **Law 7 (Semesters 5 to 8 External Hibernation & Hard Freeze):** Keep **Semesters 5, 6, 7, and 8 (`04_Semester_5`, `05_Semester_6`, `06_Semester_7`, `07_Semester_8`)** outside `wiki/` in `~/Second-Brain/hibernation_sem5_to_8/` with all development completely frozen unless the user explicitly instructs you to unfreeze and restore them.

4.  Run pre-commit semantic verification:
    
      - Execute `/usr/bin/python3 scripts/audit_semantic_vault.py` (v3.1) across all active courses (`30` courses / `120` Unit Hubs in Semesters 1–4) after any vault modification.
      - Confirm 0 journey traversal errors, 0 parent isolation violations, 0 cross-course collisions, 0 tag violations, 0 hollow stubs (`<100B`), 0 broken outbound wikilinks, 0 unlinked orphans, and 0 high in-degree warnings before reporting completion or syncing.

5.  Enforce Local-Primary vs. Drive-Fallback One-Way Promotion & `.obsidian` Sync in `update tlh`:
    
      - Always treat the local vault (`~/Second-Brain/wiki/`) as the primary working environment and the Google Drive vault (`drive main/`) as a protected fallback and mobile mirror.
      - Never sync unverified local changes to Google Drive; always run `audit_semantic_vault.py` as a mandatory pre-sync gate and save a fallback snapshot before promoting `Local -> Drive` via `scripts/sync_to_drive.sh`.
      - When executing `update tlh` or running `scripts/sync_to_drive.sh`, output the current local timestamp, append a detailed session summary to `00_System/log.md`, update `00_System/handoff.md`, and synchronize the `.obsidian/` configuration files (including `graph.json`) across the local and Google Drive vaults so mobile and desktop stay in lockstep.

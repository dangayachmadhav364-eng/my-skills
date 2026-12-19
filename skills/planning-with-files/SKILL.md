---
name: planning-with-files
description: "Establish a crash-proof, persistent file-based planning and state-tracking loop using Markdown files. Use when managing complex, multi-step projects, long-running engineering tasks, or deep research efforts across sessions so that context and progress survive session resets or compactions."
---

# Planning with Files (Persistent Workflow State)

Maintain a crash-proof workspace state by anchoring all project plans, task queues, and architectural notes in persistent Markdown files (`plan.md`, `todo.md`, `progress.md`) rather than ephemeral chat memory.

## When to Use

  - Starting a complex, multi-hour, or multi-day engineering or research project.
  - Working on tasks that span multiple sessions or risk exceeding the context window.
  - Anytime you need to ensure project state survives session compaction, resets, or `/clear` commands.

## Core Protocol

1.  **Initialize the Plan (`plan.md` / `todo.md`)**:
      - Before writing code or executing multi-step research, create or update a structured Markdown file tracking objectives, architecture notes, and a granular checklist of pending, in-progress, and completed tasks.
2.  **Atomic Task Progression**:
      - Work through tasks one by one. Update the markdown file immediately after completing or changing a task so the file represents the absolute ground truth of the project.
3.  **Resuming After Context Resets**:
      - If a session is reset or compacted, inspect the workspace plan files first to instantly restore full project context without re-reading the entire past chat history.

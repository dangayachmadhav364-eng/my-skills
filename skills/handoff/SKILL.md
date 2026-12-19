---
name: handoff
description: "Create a crisp, self-contained session handoff document capturing current state, decisions made, open threads, and exact next steps. Use when ending a long chat or coding session, switching contexts, or preparing a prompt so a fresh session can resume immediately without losing context."
---

# handoff

Synthesize the current session into a compact, high-signal handoff document so a future session (human or AI) can resume immediately with zero guesswork.

## When to Use

  - Wrapping up a long conversation or coding session before context gets crowded.
  - Switching devices, agents, or branches mid-task.
  - Creating a clean checkpoint prompt to paste into a new chat.

## Output Structure

Write the handoff in this exact order, keeping every bullet concrete:

1.  **Goal**: One sentence stating what we are trying to accomplish.
2.  **Current State**: What is done, verified, and working right now (cite exact files, commands, or outputs).
3.  **Decisions Locked In**: Key choices made during this session and brief reasoning so the next session does not re-litigate them.
4.  **Open Threads & Blockers**: Unresolved questions, failing checks, or edge cases still pending.
5.  **Exact Next Step**: The single most concrete first action or command to run when resuming.

## Gotchas

  - Omit chronological play-by-play ("first we tried X, then Y failed"); only record dead ends if the next session is likely to repeat them.
  - Use exact filenames, symbol names, URLs, and error strings rather than vague references like "the config file".

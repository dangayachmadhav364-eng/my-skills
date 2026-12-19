---
name: game-studio
description: "Plan architecture, select stacks, and design workflows for browser-based 2D and 3D games. Use when building web games, choosing between Phaser, Three.js, React Three Fiber, or raw WebGL, designing core game loops and DOM HUDs, planning sprite or GLB/glTF asset pipelines, or structuring browser playtest loops."
---

# game-studio

Provide a coherent architecture, stack selection, UI boundary, asset pipeline, and playtest plan for browser-based games.

## When to Use

  - Starting a browser game prototype when the stack or architecture is not yet locked.
  - Choosing between 2D (Phaser/Canvas) and 3D (vanilla Three.js, React Three Fiber, or raw WebGL).
  - Designing the core game loop, player verbs, progression, HUD layer, and asset workflow together.

## Stack Selection Rules

Classify the game before designing or coding:

  - **2D Default (Phaser / HTML5 Canvas)**: Sprites, tilemaps, top-down, side-view, grid tactics, and action platformers. Default here unless 3D or shader-heavy rendering is explicitly requested.
  - **3D + Plain TypeScript / Vite (Vanilla Three.js)**: Imperative render-loop control, engine-like architecture, and non-React apps.
  - **3D + React (React Three Fiber)**: React-hosted surfaces, declarative scene composition, shared React state, and UI-heavy 3D apps or configurators.
  - **Raw WebGL**: Only when a custom renderer or shader-first surface is explicitly required.

## Core Workflow

1.  **Lock the game fantasy and player verbs.** Define the core loop, win/failure states, progression, and target session length before writing code.
2.  **Separate playfield from UI chrome.** Keep the game simulation in Canvas/WebGL and build menus, scoreboards, and overlays as a clean DOM HUD layer. For 3D starters, default to a low-chrome HUD that preserves the playfield and keeps secondary panels collapsed.
3.  **Establish clear code boundaries.** Separate simulation state/ticks, rendering, input handling, audio, and UI so the stack and module boundaries stay obvious.
4.  **Define the asset pipeline early:**
      - **2D**: Consistent sprite dimensions, atlas/sheet normalization, and animation frame timing.
      - **3D**: Ship in GLB or glTF 2.0 with texture compression, reasonable polygon budgets, and LOD where needed to control load times.
5.  **Run a playtest loop before finishing.** Verify controls, frame pacing, collision/hitboxes, restart/reset flow, audio mute toggle, and viewport resize behavior.

## Gotchas

  - Do not mix simulation physics tightly with React render cycles; keep fixed-timestep updates decoupled from UI state.
  - Always include an explicit restart path and keyboard/pointer responsiveness check in the playtest loop.

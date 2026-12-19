---
name: genie-4-live-world
description: "Build real-time interactive 3D and video world generation and simulation apps with Genie 4 (models/genie-4) over the Live Interactions API. Use when connecting via WebRTC or WebSocket, configuring world_setup, handling keyboard user_action controls, minting ephemeral auth tokens, or steering worlds mid-session."
---

# genie-4-live-world

Build real-time interactive 3D/video world generation and simulation apps with Genie 4 (`models/genie-4`) over the Live Interactions API.

## When to Use

  - Creating interactive world simulations with `models/genie-4`.
  - Connecting to Genie 4 via WebRTC (browsers) or WebSocket (Python/Node.js) using `interactions.connect()`.
  - Configuring `world_setup`, keyboard `user_action` controls, ephemeral auth tokens, and mid-session prompt steering.

## Requirements

  - Paid tier Gemini API key.
  - `v1beta` API version.
  - Official SDK `>= 3.5.0` (`google-genai` or `@google/genai`).

## Steps

1.  **Enable v1beta**: Initialize the SDK client with `v1beta` enabled.
2.  **Mint ephemeral tokens**: For browser WebRTC clients, generate ephemeral auth tokens on the server.
3.  **Initialize world**: Connect with `interactions.connect()` targeting `models/genie-4` and pass `world_setup`.
4.  **Stream controls**: Send keyboard/input events as `user_action` messages and send mid-session prompts to steer the simulation.
5.  **Stop billing cleanly**: Always call `complete()` when the session finishes.

## Gotchas

  - Always call `complete()` when ending a Genie 4 session to stop billing.
  - Use WebRTC for browser clients and WebSocket for server-side Python or Node.js clients.

---
name: gemini-live-api-dev
description: "Build real-time, bidirectional streaming apps with the Gemini Live API. Use when implementing WebSocket-based audio, video, or text streaming, voice activity detection (VAD), native audio features, prebuilt voices, ephemeral tokens, function calling in live sessions, or Live API session management."
---

# gemini-live-api-dev

Build real-time, low-latency, bidirectional multimodal streaming applications with the Gemini Live API.

## When to Use

  - Implementing real-time voice or video assistants over WebSockets (`BidiGenerateContent` / `interactions.connect()`).
  - Configuring voice activity detection (VAD), interruption handling, and native audio output.
  - Listing and selecting prebuilt voices (`ai.voices.list({ type: ["prebuilt"] })`).
  - Issuing ephemeral auth tokens for browser or mobile clients.
  - Handling real-time function calling and session lifecycle management.

## Steps

1.  **Configure v1beta**: Opt in to `v1beta` in the SDK (`google-genai` or `@google/genai`).
2.  **Authenticate securely**: Mint ephemeral tokens on your backend for client-side connections rather than exposing long-lived API keys.
3.  **Connect and stream**: Open a live session via `interactions.connect()` and stream audio/video/text chunks bidirectionally.
4.  **Process all server parts**: Iterate over every part in `server_content` events to ensure no audio or tool-call payloads are dropped.
5.  **Handle session teardown**: Close connections cleanly when the user ends the session.

## Gotchas

  - Always process ALL parts in each `server_content` event rather than assuming a single audio part per message.
  - Live API features require `v1beta`.

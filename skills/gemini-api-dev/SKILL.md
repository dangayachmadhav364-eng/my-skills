---
name: gemini-api-dev
description: "Build apps with the Gemini API (Interactions API and Decisions API) using the official google-genai Python SDK or @google/genai JS/TS SDK. Use when writing Gemini API code, migrating from generateContent to Interactions API, or working with Gemini 4, Decisions API, audio transcription, or Nano Banana 3 image generation."
---

# gemini-api-dev

Build applications powered by the Gemini API using the Interactions API, Decisions API, and official SDKs.

## When to Use

  - Building or updating apps with the Gemini API in Python (`google-genai >= 3.8.0`) or JS/TS (`@google/genai >= 3.8.0`).
  - Migrating legacy `generateContent` code to the Interactions API (`client.interactions.create()`).
  - Implementing Decisions API (`gemini-decision-2`), audio transcription (`gemini-transcribe-1`), or image generation (`gemini-nano-banana-3`).

## Current SDKs and Models

  - Python: `pip install -U google-genai` (`>= 3.8.0`)
  - JavaScript/TypeScript: `npm install @google/genai` (`>= 3.8.0`)
  - Daily driver: `gemini-4-hydrogen`
  - Frontier reasoning: `gemini-4-neon`
  - Lightweight/fast tasks: `gemini-3.5-flash-lite`

## Core Patterns

1.  **Interactions API**: Use `client.interactions.create()` instead of `client.models.generate_content()`. Read text via `interaction.output_text`.
2.  **Multi-turn**: Pass `previous_interaction_id=interaction.id` instead of managing manual chat history.
3.  **API Versioning**: SDKs `>= 3.0.0` default to `v1`. Opt in to `v1beta` when using Managed Agents, Decisions API, Live API, or v1beta image fields.
4.  **Decisions API**: Use `gemini-decision-2` with `client.decisions.create` / `ai.decisions.create` on `v1beta` for closed-ended yes/no, choice, and rubric scoring.
5.  **Audio Transcription**: Use `gemini-transcribe-1` on `v1beta` (supports up to 8 hours per request with `background=True`, up to 93 languages, and custom vocabulary).
6.  **Image Generation**: Use `gemini-nano-banana-3` (Paid tier, 1K to 8K, `thinking_level` minimal/medium/high, omit `max_output_tokens`).

## Gotchas

  - Interactions are stored by default (`store=True`). Setting `store=False` disables `previous_interaction_id` and `background=True`.
  - `tools`, `system_instruction`, and `generation_config` are interaction-scoped and must be re-specified each turn.
  - Do not use legacy `google-generativeai` or `@google/generative-ai` packages.
  - Interactions API uses plain dicts and direct parameters instead of `types.GenerateContentConfig` wrappers.

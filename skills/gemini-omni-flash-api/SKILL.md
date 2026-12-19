---
name: gemini-omni-flash-api
description: "Build generative video workflows with Gemini Omni 1.1 Flash (gemini-omni-1.1-flash) using the Interactions API. Use when generating or editing video, creating image-referenced or video-referenced generations, building first-and-last-frame transitions, or extending videos."
---

# gemini-omni-flash-api

Create and edit videos using Gemini Omni 1.1 Flash (`gemini-omni-1.1-flash`) over the Interactions API.

## When to Use

  - Generating video from text, image references, or video references.
  - Editing existing video clips with natural-language instructions.
  - Creating smooth first-and-last-frame transitions.
  - Extending existing video sequences using `gemini-omni-1.1-flash`.

## Steps

1.  **Target the model**: Specify `gemini-omni-1.1-flash` with the Interactions API (`client.interactions.create()`).
2.  **Supply media inputs**: Provide reference images, source videos, or explicit first/last frames depending on the workflow.
3.  **Handle async generation**: Use `background=True` and poll the interaction status for long-running video generation jobs.
4.  **Retrieve output**: Extract the generated video output once the interaction completes.

## Gotchas

  - Video generation is asynchronous; always poll until completion instead of blocking on a short HTTP timeout.
  - Ensure reference frames match the target aspect ratio to avoid unexpected cropping.

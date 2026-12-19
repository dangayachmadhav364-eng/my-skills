---
name: gemini-api-cli
description: "Call the Gemini API from the shell using the gemini-api CLI. Use when running Gemini models or managed agents from the terminal, generating text or media (image, tts, music, video), analyzing files or YouTube videos, transcribing audio, running Deep Research, or scripting with --jq and --body flags."
---

# gemini-api-cli

Call the Gemini API directly from the command line using the `gemini-api` CLI tool.

## When to Use

  - Running Gemini models or managed agents from shell scripts or terminal workflows.
  - Generating media (`image`, `tts`, `music`, `video`) from the CLI.
  - Uploading and analyzing files, YouTube videos, or audio transcriptions.
  - Running Deep Research or Antigravity sandboxes from the shell.
  - Scripting structured API calls with `--jq` and `--body`.

## Core Commands

  - `agent`: Manage and run models or managed agents (`run`, `status`, `cancel`, `delete-interaction`, `create`, `list`, `get`, `delete`).
  - `files`: Upload and manage files (`upload`, `list`, `get`, `delete`).
  - Media generation: Use subcommands for `image`, `tts`, `music`, and `video`.
  - Scripting: Combine `--body` for raw JSON payloads and `--jq` for filtering responses in shell pipelines.

## Gotchas

  - Ensure `GEMINI_API_KEY` is exported in the shell environment before invoking commands.
  - Use `--jq` to extract fields cleanly when chaining commands in bash scripts.

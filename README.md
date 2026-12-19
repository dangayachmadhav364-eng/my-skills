# Agent Skills Library

A complete, self-contained library of **52 agent skills** — every skill includes its full `SKILL.md` file inside `skills/<skill-name>/SKILL.md`, organized by workflow domain, with credits to upstream authors where known.

## Repository Structure

- `skills/<skill-name>/SKILL.md` — Full Markdown skill definitions for all 52 skills.
- `README.md` — Categorized directory with direct links to every `SKILL.md` and upstream credits.
- `skills-manifest.json` — Machine-readable inventory of all 52 skills.

---

## Skills Catalog

### Planning, Workflow & Architecture (12)

| Skill | Description | File | Credits |
| :--- | :--- | :--- | :--- |
| `brainstorming` | Requirements discovery, approach comparison, and design approval before building. | [`SKILL.md`](skills/brainstorming/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `grill-me` | Focused interview to stress-test a plan, design, feature, or decision before building. | [`SKILL.md`](skills/grill-me/SKILL.md) | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `domain-modeling` | Build and sharpen ubiquitous language (GLOSSARY.md) and Architecture Decision Records (ADRs). | [`SKILL.md`](skills/domain-modeling/SKILL.md) | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `improve-codebase-architecture` | Survey a codebase or system design for shallow modules, leaky abstractions, and deepening opportunities. | [`SKILL.md`](skills/improve-codebase-architecture/SKILL.md) | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `to-tickets` | Break any plan, spec, or conversation into vertical tracer-bullet tickets with explicit blocking dependencies. | [`SKILL.md`](skills/to-tickets/SKILL.md) | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `writing-plans` | Create detailed, bite-sized implementation plans from an approved design. | [`SKILL.md`](skills/writing-plans/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `executing-plans` | Execute an implementation plan inline in the current session step by step. | [`SKILL.md`](skills/executing-plans/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `subagent-driven-development` | Execute implementation plans by dispatching a fresh subagent per task with a review after each task. | [`SKILL.md`](skills/subagent-driven-development/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `dispatching-parallel-agents` | Coordinate concurrent subagent workflows for 2 or more independent tasks without shared state. | [`SKILL.md`](skills/dispatching-parallel-agents/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `planning-with-files` | Establish a crash-proof, persistent file-based planning and state-tracking loop using Markdown files. | [`SKILL.md`](skills/planning-with-files/SKILL.md) |  |
| `handoff` | Create a crisp, self-contained session handoff document capturing current state, decisions, and next steps. | [`SKILL.md`](skills/handoff/SKILL.md) | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `retro` | Run a post-session engineering retrospective to diagnose repeated friction and propose concrete guardrails. | [`SKILL.md`](skills/retro/SKILL.md) | [mattpocock/skills](https://github.com/mattpocock/skills) |

### Software Engineering, Testing & Security (14)

| Skill | Description | File | Credits |
| :--- | :--- | :--- | :--- |
| `engineering` | Comprehensive software engineering workflow suite covering architecture, code review, debugging, deployments, incidents, standups, tech debt, and testing. | [`SKILL.md`](skills/engineering/SKILL.md) |  |
| `senior-backend` | Comprehensive backend development skill for Node.js, Express, Go, Python, Postgres, GraphQL, REST APIs, security, and performance. | [`SKILL.md`](skills/senior-backend/SKILL.md) |  |
| `test-driven-development` | Enforce strict RED-GREEN-REFACTOR test-driven development when implementing any feature or bugfix. | [`SKILL.md`](skills/test-driven-development/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `systematic-debugging` | Enforce a rigorous, hypothesis-driven debugging protocol with deterministic reproduction and regression tests. | [`SKILL.md`](skills/systematic-debugging/SKILL.md) |  |
| `verification-before-completion` | Verify that work is actually complete and passing with fresh evidence before claiming success. | [`SKILL.md`](skills/verification-before-completion/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `code-reviewer` | Diff-scoped code review hunting for real bugs, security issues, data loss, concurrency issues, and missing tests. | [`SKILL.md`](skills/code-reviewer/SKILL.md) |  |
| `requesting-code-review` | Dispatch a code review when completing tasks, implementing major features, or before merging. | [`SKILL.md`](skills/requesting-code-review/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `receiving-code-review` | Handle code review feedback with technical rigor and verification before implementing suggestions. | [`SKILL.md`](skills/receiving-code-review/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `using-git-worktrees` | Create an isolated workspace on a new branch before starting feature work or executing implementation plans. | [`SKILL.md`](skills/using-git-worktrees/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `finishing-a-development-branch` | Verify readiness, present integration options (merge, PR, or keep), and clean up the worktree. | [`SKILL.md`](skills/finishing-a-development-branch/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `webapp-testing` | Toolkit for interacting with and testing local web applications using Playwright. | [`SKILL.md`](skills/webapp-testing/SKILL.md) |  |
| `graphify` | Run an AST analysis pass over a codebase to map structural relationships, identify god nodes, and generate a local wiki. | [`SKILL.md`](skills/graphify/SKILL.md) |  |
| `propose-security-hardening` | Develop evidence-backed structural security hardening proposals from vulnerability disclosures, audits, or source code. | [`SKILL.md`](skills/propose-security-hardening/SKILL.md) | [openai/plugins](https://github.com/openai/plugins) |
| `check-skills` | Perform a read-only pre-install security review of agent skill files, bundles, or collections before installation. | [`SKILL.md`](skills/check-skills/SKILL.md) | [openai/plugins](https://github.com/openai/plugins) |

### Gemini & AI Development (6)

| Skill | Description | File | Credits |
| :--- | :--- | :--- | :--- |
| `gemini-api-dev` | Build apps with the Gemini API (Interactions API and Decisions API) using the official Python or JS/TS SDKs. | [`SKILL.md`](skills/gemini-api-dev/SKILL.md) | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `gemini-api-cli` | Call the Gemini API from the shell for text, media generation, transcription, and Deep Research. | [`SKILL.md`](skills/gemini-api-cli/SKILL.md) | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `gemini-embeddings-rag` | Build RAG pipelines with Gemini embeddings, vector stores, File Search stores, and grounded citations. | [`SKILL.md`](skills/gemini-embeddings-rag/SKILL.md) | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `gemini-live-api-dev` | Build real-time, bidirectional audio, video, and text streaming apps with the Gemini Live API. | [`SKILL.md`](skills/gemini-live-api-dev/SKILL.md) | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `gemini-omni-flash-api` | Build generative video workflows with Gemini Omni 1.1 Flash using the Interactions API. | [`SKILL.md`](skills/gemini-omni-flash-api/SKILL.md) | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `genie-4-live-world` | Build real-time interactive 3D and video world generation and simulation apps with Genie 4. | [`SKILL.md`](skills/genie-4-live-world/SKILL.md) | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |

### UI/UX, Design, Media, Data Viz & Games (9)

| Skill | Description | File | Credits |
| :--- | :--- | :--- | :--- |
| `image-generation` | Model-agnostic skill for generating and iteratively editing high-quality images, UI/product mockups, social media assets, and photorealistic scenes. | [`SKILL.md`](skills/image-generation/SKILL.md) | [ahmedraza28/image-generation-skill](https://github.com/ahmedraza28/image-generation-skill), [openai/skills](https://github.com/openai/skills), [jezweb/claude-skills](https://github.com/jezweb/claude-skills) |
| `ui-ux-pro-max` | UI/UX design intelligence covering 50 styles, 21 palettes, 50 font pairings, 20 charts, and 9 frontend stacks. | [`SKILL.md`](skills/ui-ux-pro-max/SKILL.md) |  |
| `gemini-frontend-design` | Design and build polished websites and web apps covering layout, color, typography, custom imagery, and motion. | [`SKILL.md`](skills/gemini-frontend-design/SKILL.md) | [google-gemini/demolab](https://github.com/google-gemini/demolab) |
| `design-system` | Audit design systems for consistency, document UI components, and design new patterns and tokens. | [`SKILL.md`](skills/design-system/SKILL.md) |  |
| `design-critique` | Structured design feedback across first impression, usability, visual hierarchy, consistency, and accessibility. | [`SKILL.md`](skills/design-critique/SKILL.md) |  |
| `design-qa` | Audit a rendered UI implementation against its source design (mockup, screenshot, Figma frame) before handoff. | [`SKILL.md`](skills/design-qa/SKILL.md) | [openai/plugins](https://github.com/openai/plugins) |
| `data-visualization` | Plan, design, critique, and build clear web data visualizations, charts, dashboards, maps, and visual stories. | [`SKILL.md`](skills/data-visualization/SKILL.md) | [openai/plugins](https://github.com/openai/plugins) |
| `statistical-and-uncertainty-visualization` | Design statistically honest and uncertainty-aware charts for distributions, intervals, sample sizes, and variance. | [`SKILL.md`](skills/statistical-and-uncertainty-visualization/SKILL.md) | [openai/plugins](https://github.com/openai/plugins) |
| `game-studio` | Plan architecture, select stacks (Phaser, Three.js, R3F, WebGL), and design workflows for browser 2D and 3D games. | [`SKILL.md`](skills/game-studio/SKILL.md) | [openai/plugins](https://github.com/openai/plugins) |

### Documents, Research, Learning & Vault (8)

| Skill | Description | File | Credits |
| :--- | :--- | :--- | :--- |
| `second-brain-vault-architect` | Manage, audit, expand, de-entangle, and synchronize the Second Brain Obsidian engineering vault. | [`SKILL.md`](skills/second-brain-vault-architect/SKILL.md) |  |
| `learn` | Adaptive tutoring and learning mode using one-step-at-a-time scaffolding, worked examples, and active recall. | [`SKILL.md`](skills/learn/SKILL.md) |  |
| `deep-research` | Multi-source research and synthesis into comprehensive narrative reports. | [`SKILL.md`](skills/deep-research/SKILL.md) |  |
| `bright-data` | Bright Data web infrastructure suite covering web scraping, SERPs, proxies, structured data feeds, and web intelligence. | [`SKILL.md`](skills/bright-data/SKILL.md) |  |
| `docx` | Create, read, edit, and manipulate Word (.docx) documents with formatting, tracked changes, and XML workflows. | [`SKILL.md`](skills/docx/SKILL.md) |  |
| `pdf-viewer` | Interactively view, annotate, fill forms, stamp approvals, and sign PDFs in a live viewer. | [`SKILL.md`](skills/pdf-viewer/SKILL.md) |  |
| `generate-fresh-ideas` | Generate 5 derivative content ideas from any source material through fixed creative lenses. | [`SKILL.md`](skills/generate-fresh-ideas/SKILL.md) |  |
| `get-more-perspectives` | Get 3–5 distinct viewpoints before committing to a decision. | [`SKILL.md`](skills/get-more-perspectives/SKILL.md) |  |

### Skills Meta-Workflows (3)

| Skill | Description | File | Credits |
| :--- | :--- | :--- | :--- |
| `using-superpowers` | Establish how to find, prioritize, and invoke relevant skills at the start of a conversation. | [`SKILL.md`](skills/using-superpowers/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `writing-skills` | Author, structure, and test new agent skills following TDD and best practices. | [`SKILL.md`](skills/writing-skills/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |
| `diagnosing-superpowers` | Diagnose what went wrong in a Superpowers workflow session using concrete evidence. | [`SKILL.md`](skills/diagnosing-superpowers/SKILL.md) | [obra/superpowers](https://github.com/obra/superpowers) |

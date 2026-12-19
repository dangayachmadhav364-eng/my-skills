# Agent Skills Library

A curated, shareable catalog of **51 agent skills** organized by workflow domain, including custom `SKILL.md` definitions and upstream source links.

## Repository Contents

- `README.md` — Categorized directory of all 51 skills with descriptions and upstream links.
- `skills-manifest.json` — Machine-readable inventory of all 51 skills.
- `skills/second-brain-vault-architect/SKILL.md` — Full exported custom skill definition (sanitized with generic paths).
- `push-to-github.sh` — One-command script to initialize Git and push this folder to a new public GitHub repository.

## Quick Push to a Public GitHub Repo

```bash
chmod +x push-to-github.sh
./push-to-github.sh my-skills
```

Once pushed, share the repository URL directly so anyone can browse or clone the catalog.

---

## Skills Catalog

### Planning, Workflow & Architecture (12)

| Skill | Description | Source |
| :--- | :--- | :--- |
| `brainstorming` | Requirements discovery, approach comparison, and design approval before building. | [obra/superpowers](https://github.com/obra/superpowers) |
| `grill-me` | Focused interview to stress-test a plan, design, feature, or decision before building. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `domain-modeling` | Build and sharpen ubiquitous language (GLOSSARY.md) and Architecture Decision Records (ADRs). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `improve-codebase-architecture` | Survey a codebase or system design for shallow modules, leaky abstractions, and deepening opportunities. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `to-tickets` | Break any plan, spec, or conversation into vertical tracer-bullet tickets with explicit blocking dependencies. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `writing-plans` | Create detailed, bite-sized implementation plans from an approved design. | [obra/superpowers](https://github.com/obra/superpowers) |
| `executing-plans` | Execute an implementation plan inline in the current session step by step. | [obra/superpowers](https://github.com/obra/superpowers) |
| `subagent-driven-development` | Execute implementation plans by dispatching a fresh subagent per task with a review after each task. | [obra/superpowers](https://github.com/obra/superpowers) |
| `dispatching-parallel-agents` | Coordinate concurrent subagent workflows for 2 or more independent tasks without shared state. | [obra/superpowers](https://github.com/obra/superpowers) |
| `planning-with-files` | Establish a crash-proof, persistent file-based planning and state-tracking loop using Markdown files. | Community / Installed |
| `handoff` | Create a crisp, self-contained session handoff document capturing current state, decisions, and next steps. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| `retro` | Run a post-session engineering retrospective to diagnose repeated friction and propose concrete guardrails. | [mattpocock/skills](https://github.com/mattpocock/skills) |

### Software Engineering, Testing & Security (14)

| Skill | Description | Source |
| :--- | :--- | :--- |
| `engineering` | Comprehensive software engineering workflow suite covering architecture, code review, debugging, deployments, incidents, standups, tech debt, and testing. | Community / Installed |
| `senior-backend` | Comprehensive backend development skill for Node.js, Express, Go, Python, Postgres, GraphQL, REST APIs, security, and performance. | Community / Installed |
| `test-driven-development` | Enforce strict RED-GREEN-REFACTOR test-driven development when implementing any feature or bugfix. | [obra/superpowers](https://github.com/obra/superpowers) |
| `systematic-debugging` | Enforce a rigorous, hypothesis-driven debugging protocol with deterministic reproduction and regression tests. | Community / Installed |
| `verification-before-completion` | Verify that work is actually complete and passing with fresh evidence before claiming success. | [obra/superpowers](https://github.com/obra/superpowers) |
| `code-reviewer` | Diff-scoped code review hunting for real bugs, security issues, data loss, concurrency issues, and missing tests. | Community / Installed |
| `requesting-code-review` | Dispatch a code review when completing tasks, implementing major features, or before merging. | [obra/superpowers](https://github.com/obra/superpowers) |
| `receiving-code-review` | Handle code review feedback with technical rigor and verification before implementing suggestions. | [obra/superpowers](https://github.com/obra/superpowers) |
| `using-git-worktrees` | Create an isolated workspace on a new branch before starting feature work or executing implementation plans. | [obra/superpowers](https://github.com/obra/superpowers) |
| `finishing-a-development-branch` | Verify readiness, present integration options (merge, PR, or keep), and clean up the worktree. | [obra/superpowers](https://github.com/obra/superpowers) |
| `webapp-testing` | Toolkit for interacting with and testing local web applications using Playwright. | Community / Installed |
| `graphify` | Run an AST analysis pass over a codebase to map structural relationships, identify god nodes, and generate a local wiki. | Community / Installed |
| `propose-security-hardening` | Develop evidence-backed structural security hardening proposals from vulnerability disclosures, audits, or source code. | [openai/plugins](https://github.com/openai/plugins) |
| `check-skills` | Perform a read-only pre-install security review of agent skill files, bundles, or collections before installation. | [openai/plugins](https://github.com/openai/plugins) |

### Gemini & AI Development (6)

| Skill | Description | Source |
| :--- | :--- | :--- |
| `gemini-api-dev` | Build apps with the Gemini API (Interactions API and Decisions API) using the official Python or JS/TS SDKs. | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `gemini-api-cli` | Call the Gemini API from the shell for text, media generation, transcription, and Deep Research. | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `gemini-embeddings-rag` | Build RAG pipelines with Gemini embeddings, vector stores, File Search stores, and grounded citations. | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `gemini-live-api-dev` | Build real-time, bidirectional audio, video, and text streaming apps with the Gemini Live API. | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `gemini-omni-flash-api` | Build generative video workflows with Gemini Omni 1.1 Flash using the Interactions API. | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |
| `genie-4-live-world` | Build real-time interactive 3D and video world generation and simulation apps with Genie 4. | [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) |

### UI/UX, Design, Data Viz & Games (8)

| Skill | Description | Source |
| :--- | :--- | :--- |
| `ui-ux-pro-max` | UI/UX design intelligence covering 50 styles, 21 palettes, 50 font pairings, 20 charts, and 9 frontend stacks. | Community / Installed |
| `gemini-frontend-design` | Design and build polished websites and web apps covering layout, color, typography, custom imagery, and motion. | [google-gemini/demolab](https://github.com/google-gemini/demolab) |
| `design-system` | Audit design systems for consistency, document UI components, and design new patterns and tokens. | Community / Installed |
| `design-critique` | Structured design feedback across first impression, usability, visual hierarchy, consistency, and accessibility. | Community / Installed |
| `design-qa` | Audit a rendered UI implementation against its source design (mockup, screenshot, Figma frame) before handoff. | [openai/plugins](https://github.com/openai/plugins) |
| `data-visualization` | Plan, design, critique, and build clear web data visualizations, charts, dashboards, maps, and visual stories. | [openai/plugins](https://github.com/openai/plugins) |
| `statistical-and-uncertainty-visualization` | Design statistically honest and uncertainty-aware charts for distributions, intervals, sample sizes, and variance. | [openai/plugins](https://github.com/openai/plugins) |
| `game-studio` | Plan architecture, select stacks (Phaser, Three.js, R3F, WebGL), and design workflows for browser 2D and 3D games. | [openai/plugins](https://github.com/openai/plugins) |

### Documents, Research, Learning & Vault (8)

| Skill | Description | Source |
| :--- | :--- | :--- |
| `second-brain-vault-architect` | Manage, audit, expand, de-entangle, and synchronize the Second Brain Obsidian engineering vault. | [Local (`skills/second-brain-vault-architect/SKILL.md`)](skills/second-brain-vault-architect/SKILL.md) |
| `learn` | Adaptive tutoring and learning mode using one-step-at-a-time scaffolding, worked examples, and active recall. | Community / Installed |
| `deep-research` | Multi-source research and synthesis into comprehensive narrative reports. | Community / Installed |
| `bright-data` | Bright Data web infrastructure suite covering web scraping, SERPs, proxies, structured data feeds, and web intelligence. | Community / Installed |
| `docx` | Create, read, edit, and manipulate Word (.docx) documents with formatting, tracked changes, and XML workflows. | Community / Installed |
| `pdf-viewer` | Interactively view, annotate, fill forms, stamp approvals, and sign PDFs in a live viewer. | Community / Installed |
| `generate-fresh-ideas` | Generate 5 derivative content ideas from any source material through fixed creative lenses. | Community / Installed |
| `get-more-perspectives` | Get 3–5 distinct viewpoints before committing to a decision. | Community / Installed |

### Skills Meta-Workflows (3)

| Skill | Description | Source |
| :--- | :--- | :--- |
| `using-superpowers` | Establish how to find, prioritize, and invoke relevant skills at the start of a conversation. | [obra/superpowers](https://github.com/obra/superpowers) |
| `writing-skills` | Author, structure, and test new agent skills following TDD and best practices. | [obra/superpowers](https://github.com/obra/superpowers) |
| `diagnosing-superpowers` | Diagnose what went wrong in a Superpowers workflow session using concrete evidence. | [obra/superpowers](https://github.com/obra/superpowers) |

---
name: engineering
description: "Comprehensive software engineering workflow suite covering architecture decisions, code review, debugging, deployment checklists, documentation, incident response, daily standups, system design, technical debt management, and testing strategy. Use when the user invokes /engineering or asks for structured help with any of these core software engineering workflows."
---

# Engineering Workflow Suite

A unified software engineering skill consolidating the 10 workflows from the engineering plugin (`architecture`, `code-review`, `debug`, `deploy-checklist`, `documentation`, `incident-response`, `standup`, `system-design`, `tech-debt`, and `testing-strategy`). If you see unfamiliar placeholders or need to check which tools are connected, see `CONNECTORS.md`.

## When to Use

  - The user invokes `/engineering` or any sub-command (`/architecture`, `/code-review`, `/debug`, `/deploy-checklist`, `/documentation`, `/incident-response`, `/standup`, `/system-design`, `/tech-debt`, `/testing-strategy`)
  - Making and documenting architectural decisions (ADRs) or designing distributed systems
  - Conducting structured code reviews or triaging technical debt
  - Debugging complex software defects or managing production incidents
  - Creating pre-deployment checklists, engineering documentation, or testing strategies
  - Preparing daily standup updates from recent commits, PRs, and tickets

## Usage

```text
/engineering architecture [decision]       # Draft an Architecture Decision Record (ADR)
/engineering code-review [PR or diff]      # Perform a structured code review
/engineering debug [issue or logs]         # Run a systematic root-cause debugging workflow
/engineering deploy-checklist [service]    # Generate a pre/post deployment verification checklist
/engineering documentation [target]        # Write API, README, or runbook documentation
/engineering incident-response [incident]  # Coordinate incident triage, mitigation, and postmortem
/engineering standup                       # Summarize yesterday, today, and blockers
/engineering system-design [system]        # Design system architecture, data models, and scaling
/engineering tech-debt [area]              # Inventory, score, and prioritize technical debt
/engineering testing-strategy [feature]    # Design unit, integration, and E2E test coverage
```

## Core Engineering Workflows

### 1. Architecture (`architecture`)

Evaluate technical trade-offs and document decisions using an Architecture Decision Record (ADR):

  - **Context & Problem Statement**: Explain the technical or business forces driving the decision.
  - **Considered Options**: List at least 2-3 viable architectures or technologies with pros, cons, and cost/complexity trade-offs.
  - **Decision Outcome**: State the chosen option and the primary justification.
  - **Consequences**: Detail positive outcomes, new risks/constraints, and migration requirements.

### 2. Code Review (`code-review`)

Review code changes across five dimensions, categorizing findings by severity (`🔴 Blocker`, `🟡 Suggestion`, `🟢 Nit`):

  - **Correctness & Edge Cases**: Logic bugs, null/boundary handling, race conditions, and error propagation.
  - **Security & Data Safety**: Input validation, auth checks, secrets exposure, and injection risks.
  - **Performance & Scalability**: N+1 queries, unnecessary allocations, blocking I/O, and algorithmic complexity.
  - **Maintainability & Readability**: Naming clarity, modularity, DRY adherence, and type safety.
  - **Test Coverage**: Presence of meaningful unit/integration tests covering happy paths and failure modes.

### 3. Debug (`debug`)

Follow a hypothesis-driven debugging loop rather than guessing fixes:

1.  **Reproduce & Isolate**: Pinpoint exact reproduction steps, environment details, error stack traces, and recent changes.
2.  **Formulate Hypotheses**: List the top 2-3 most probable root causes ranked by likelihood.
3.  **Verify**: Specify the minimal log, test, or inspection command needed to confirm or falsify each hypothesis.
4.  **Fix & Prevent**: Provide the targeted code fix along with a regression test that prevents recurrence.

### 4. Deploy Checklist (`deploy-checklist`)

Generate a structured release plan covering:

  - **Pre-Deploy Checks**: CI green, database migrations backward-compatible, feature flags configured, secrets/env vars present.
  - **Rollout Plan**: Canary/phased rollout percentages, migration execution order, and key metrics/dashboards to watch.
  - **Post-Deploy Verification**: Smoke tests, error rate and latency checks, and log verification.
  - **Rollback Procedure**: Exact commands and steps to revert code and safely handle schema/data state if issues arise.

### 5. Documentation (`documentation`)

Produce clear, maintainable technical documentation tailored to the target audience:

  - **README / Onboarding**: Purpose, architecture overview, prerequisites, local setup commands, and common workflows.
  - **API Reference**: Endpoints/signatures, authentication, request parameters, response schemas, error codes, and runnable examples.
  - **Runbooks**: Alert triggers, impact assessment, step-by-step diagnostic commands, and remediation actions.

### 6. Incident Response (`incident-response`)

Guide real-time incident management or post-incident analysis:

  - **Triage & Severity**: Assess user impact, blast radius, and assign severity (`SEV-1` to `SEV-3`).
  - **Mitigation First**: Prioritize immediate impact reduction (rollback, feature flag toggle, traffic drain, scaling) before deep root-cause hunting.
  - **Communication**: Draft clear internal status updates and external stakeholder/status-page messages.
  - **Blameless Postmortem**: Document the timeline, root cause (5 Whys), contributing factors, what went well/poorly, and tracked action items.

### 7. Standup (`standup`)

Generate a concise, high-signal daily update:

  - **Completed (Yesterday)**: Merged PRs, resolved tickets, and reviews completed.
  - **Planned (Today)**: Active implementation tasks, upcoming reviews, and deployments.
  - **Blockers / Risks**: Dependencies waiting on other teams, failing environments, or scope questions needing clarification.

### 8. System Design (`system-design`)

Produce an end-to-end technical design specification:

  - **Requirements**: Functional requirements and non-functional targets (QPS, latency SLA, availability, data volume).
  - **High-Level Architecture**: Core services, data flow, API contracts, and client-server communication patterns.
  - **Data Model & Storage**: Schema design, SQL vs. NoSQL/cache selection, indexing, and partitioning strategies.
  - **Scalability & Reliability**: Caching layers, async queues, rate limiting, circuit breakers, and single-point-of-failure mitigation.

### 9. Tech Debt (`tech-debt`)

Audit, quantify, and prioritize technical debt so it can be scheduled alongside feature work:

  - **Inventory**: Identify code smells, outdated dependencies, missing tests, or brittle architecture.
  - **Impact & Risk Scoring**: Rate each item on **Engineering Friction** (slows down future features), **Operational Risk** (causes outages/bugs), and **Effort** (T-shirt size).
  - **Remediation Roadmap**: Group items into quick wins (boy-scout rule), dedicated sprint tasks, and multi-quarter architectural refactors.

### 10. Testing Strategy (`testing-strategy`)

Design a balanced test pyramid for a feature or service:

  - **Unit Tests**: Fast, isolated tests for pure business logic, edge cases, and boundary conditions.
  - **Integration / Contract Tests**: Database queries, external API mocks/contracts, and service-to-service boundaries.
  - **End-to-End (E2E) Tests**: Critical user journeys only (auth, checkout, core workflows).
  - **Non-Functional Testing**: Load/stress testing, chaos/resilience checks, and security scanning where applicable.

## Connector Integration

  - **If source control / GitHub / GitLab is connected**: Pull recent commits, PR diffs, and CI status directly for `code-review`, `standup`, and `deploy-checklist`.
  - **If issue tracker (Jira / Linear) is connected**: Reference active tickets, acceptance criteria, and tech-debt backlogs.
  - **If observability / incident tools (PagerDuty / Datadog / Sentry) are connected**: Pull error traces, alert timelines, and metrics for `debug` and `incident-response`.
  - **If knowledge base (Confluence / Notion) is connected**: Search existing ADRs, runbooks, and system design docs before drafting new ones.

---
name: deep-research
description: "Use this skill when the user's prompt requires (1) researching a topic across multiple sources, comparing options or alternatives, analyzing trends or history, understanding markets or industries, or reviewing literature or studies and (2) synthesizing that research into a comprehensive, narrative report. If you're planning to search the web or internal knowledge bases, consider using this skill. This skill coordinates research subagents, so use it only when you have a tool for spawning subagents (the Agent or Task tool); otherwise, research the question directly."
---

# Deep Research

Coordinate multi-source research across subagents, web sources, and internal knowledge bases, then synthesize verified findings into a comprehensive, well-cited narrative report.

## When to Use

  - Researching a complex topic across multiple web sources, academic literature, or internal knowledge bases
  - Comparing competing technologies, products, architectures, or policy alternatives across shared criteria
  - Analyzing historical evolution, market dynamics, or industry trends
  - Conducting a literature review or technical deep-dive that requires synthesizing multiple primary sources into a narrative report
  - Coordinating parallel research tracks when subagent spawning tools (such as the Agent or Task tool) are available

## Steps

1.  **Clarify scope and decompose the research question**: Identify the core thesis, comparison dimensions, target audience, and deliverable format. Break the topic into 3 to 6 orthogonal research tracks.
2.  **Coordinate parallel research subagents or direct multi-source retrieval**: Assign each orthogonal track to a dedicated subagent if available; otherwise execute parallel web searches, deep page reads, and internal knowledge base lookups directly. Read full primary pages rather than relying on snippets alone.
3.  **Audit, cross-verify, and reconcile findings**: Cross-check quantitative metrics, dates, and technical claims across at least two independent sources. Resolve contradictions by prioritizing primary literature and official documentation.
4.  **Synthesize into a structured narrative report**: Lead with an executive synthesis, organize into thematic thesis-driven sections, use compact Markdown comparison tables for multi-option scorecards, and embed inline clickable links on every cited entity and figure.

## Gotchas

  - Only attempt to spawn research subagents when an explicit subagent tool is present; otherwise run searches directly.
  - Never cite a URL or metric based only on a truncated search snippet.
  - Attach specific article or document URLs rather than bare domain homepages.

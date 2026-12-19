---
name: bright-data
description: "Comprehensive Bright Data web infrastructure suite covering 21 specialized workflows including agent onboarding, web scraping, Google SERP search, structured data feeds, custom scraper building, Scraper Studio, proxy management, browser session debugging, Python/JS SDKs, MCP server orchestration, RAG pipelines, live research, competitive intelligence, SEO audits, brand listening, price comparison, and design mirroring. Use when the user invokes /bright-data or asks to scrape websites, query SERPs, build scrapers, manage proxies, or run web intelligence workflows with Bright Data."
---

# Bright Data Web Infrastructure Suite

A unified skill consolidating all 21 specialized sub-skills from the official Bright Data plugin (`agent-onboarding`, `scrape`, `search`, `data-feeds`, `discover-api`, `brightdata-cli`, `bright-data-mcp`, `bright-data-best-practices`, `python-sdk-best-practices`, `js-sdk-best-practices`, `proxy`, `brd-browser-debug`, `scraper-builder`, `scraper-studio`, `rag-pipeline`, `live-research`, `competitive-intel`, `seo-audit`, `brand-listening`, `price-comparison`, and `design-mirror`).

## When to Use

  - The user invokes `/bright-data` or any of its 21 workflow commands.
  - Scraping webpages into clean Markdown while bypassing bot detection, CAPTCHAs, and JavaScript rendering challenges.
  - Searching Google SERPs for structured JSON results.
  - Extracting structured records from 100+ domains using pre-built datasets/pipelines or building custom scrapers.
  - Writing, reviewing, or debugging Bright Data integrations using the CLI (`bdata`/`brightdata`), MCP Server, REST APIs, Proxies, or Python/JS SDKs.
  - Running live web research, RAG data ingestion, competitive intelligence, SEO audits, brand sentiment listening, e-commerce price comparisons, or UI design mirroring.

## Usage

```text
/bright-data agent-onboarding              # Install CLI, authenticate via OAuth, and provision default zones
/bright-data scrape [url]                  # Scrape any URL into clean Markdown via Web Unlocker
/bright-data search [query]                # Run structured Google SERP queries
/bright-data data-feeds [platform/url]     # Extract structured data using pre-built domain scrapers
/bright-data discover-api [topic]          # Discover URLs and web content asynchronously via Discover API
/bright-data cli [command]                 # Run bdata / brightdata CLI commands and pipelines
/bright-data mcp [task]                    # Orchestrate 30+ Bright Data MCP tools
/bright-data proxy [language/target]       # Configure proxy zones, CA certificates, and smoke tests
/bright-data brd-browser-debug [session]   # Triage Scraping Browser sessions, bandwidth, and CAPTCHAs
/bright-data scraper-builder [site]        # 6-phase workflow to build a custom production scraper
/bright-data scraper-studio [prompt/url]   # Generate and run AI scrapers via bdata scraper create/run
/bright-data rag-pipeline [sources]        # Ingest, chunk, and embed live web data into a RAG pipeline
/bright-data live-research [topic]         # Conduct multi-source live web research and corpus merging
/bright-data competitive-intel [company]   # Live competitive analysis using strategic frameworks
/bright-data seo-audit [url]               # Single-page or site-wide technical and on-page SEO audit
/bright-data brand-listening [brand]       # Track brand mentions, sentiment, and share of voice
/bright-data price-comparison [product]    # Cross-retailer price, stock, and variant comparison
/bright-data design-mirror [url]           # Capture screenshots/CSS and replicate design system tokens
```

## Core Workflows

1. **Onboarding, CLI, and MCP**: Install `@brightdata/cli`, run `bdata login` (provisions `cli_unlocker` and `cli_browser`), use `bdata scrape`, `bdata search`, `bdata pipelines search/run`, or orchestrate Bright Data MCP tools.
2. **Core Data Collection**: Use Web Unlocker (`scrape`) for clean Markdown, SERP API (`search`) for localized Google JSON, pre-built `data-feeds` for 100+ domains (Amazon, LinkedIn, TikTok, etc.), and `discover-api` for async URL discovery.
3. **Custom Scrapers & Browser Debugging**: Follow the 6-phase `scraper-builder` workflow, use `bdata scraper create/run` in `scraper-studio`, triage CDP sessions with `brd-browser-debug`, and configure HTTP/SOCKS5 proxies on port `33335` with CA cert verification.
4. **API & SDK Best Practices**: Use official Python (`brightdata-sdk`) and JS/TS SDKs with typed calls, async batch polling, and retry/timeout configs.
5. **Applied Intelligence, SEO, & Design**: Execute `live-research`, `rag-pipeline`, `competitive-intel`, `seo-audit`, `brand-listening`, `price-comparison`, and `design-mirror`.

## Best Practices & Routing Rules

  - **Prefer pre-built over custom**: Check `data-feeds` / `bdata pipelines search` before writing custom selectors.
  - **Use the lightest tool that works**: Start with `scrape` or `search` before escalating to full `Scraping Browser` (CDP) sessions.
  - **Never hardcode credentials**: Always read `BRIGHTDATA_API_KEY` and zone names from environment variables or `bdata login`.

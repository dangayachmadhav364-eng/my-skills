---
name: gemini-frontend-design
description: "Design and build polished websites and web apps tailored to the brief. Use when creating or redesigning web interfaces, covering layout, color, typography, custom imagery, and motion."
---

# Gemini Frontend Design

Strong web design commits to an unmistakable visual point of view, opens with a first screen tailored to the page's true purpose, and lets typography, proportion, color, imagery, and motion carry the entire experience rather than decorative UI chrome. Establish a clear direction up front, sustain that exact craft from top to bottom, and verify the rendered page visually before finishing.

## 1. Commit to a Tailored Visual Direction

**Honor explicit style requests; otherwise derive the aesthetic from the subject:**

  - When the user asks for a specific look, mood, era, or level of restraint (such as minimalist, brutalist, funky, or editorial), lean into it wholeheartedly.
  - When the aesthetic is open, draw palette, contrast, and layout rhythm from the subject's real materials, environment, and audience rather than generic category reflexes.
  - **Explore colors beyond beige:** Unless the brief specifically calls for beige or dark neon, explore a wider color spectrum: bold chromatic color-blocking; deep roast, forest, ink, or marine darks; cool architectural stone or silver; sunlit pastels; or crisp gallery light.

**Navigation & purposeful color:**

  - Keep desktop navigation on a single compact line, giving the brand title, masthead, or wordmark noticeably stronger visual presence than the menu links. On hero-led pages, let the hero surface bleed seamlessly to `y = 0` behind a borderless header bar; if the header stays fixed on scroll, give it clean surface separation once scrolled.
  - Define clean theme tokens (`:root` CSS variables or Tailwind `@theme`) for page background, subtle secondary surface, primary text, muted text (meeting WCAG AA 4.5:1 contrast), and one deliberate accent.

**Typography with strict 3-size body discipline & above-the-fold freedom:**

  - Use at most 2 font families across the project. Do not add a 3rd monospace font for prices, timers, or counts — use `font-variant-numeric: tabular-nums` unless building a code/terminal tool.
  - Lock at most 3 font sizes across the body of the page (4th compact step only for dense dashboards/tables). Above-the-fold hero display type and navbar brand wordmark are exempt. Never place `< 13px` text above the fold.
  - Keep body prose & lists at one consistent scale, use sentence case for UI labels, keep body prose `<= 65ch`, and tighten display tracking (`-0.02em` to `-0.05em`).

## 2. Match the Opening Screen to the Format (Bold Hero When Earned)

  - **Skip a hero banner when immediacy is the point:** News front pages, blogs, dashboards, analytics consoles, documentation, directories, utility tools, and resumes should open directly into live content.
  - **When a page calls for a hero, abandon the 50/50 split template:** Let oversized display type or full-bleed imagery command the full width, center, or depth of the viewport.
  - **Keep hero copy razor-sharp:** Pair the `<h1>` with at most 1-2 short lines of supporting copy (`<= 25` words) and one clear primary action — never append a 3-4 item KPI/spec footer strip to the bottom of the hero.
  - **Sustain the exact same ambition below the fold:** Carry the opening screen's color conviction, surface craft, and bespoke interactivity all the way to the footer.

## 3. Art-Directed Imagery & Calibrated Motion

  - Where imagery earns its place and an image-generation tool is available, generate custom visuals saved with project-relative paths, matching aspect ratios to CSS containers. Never guess external URLs or hardcode machine-local paths.
  - Keep interactive transitions brisk (`140ms-240ms`, smooth ease-out like `cubic-bezier(0.22, 1, 0.36, 1)`, never `ease-in` or `transition: all`), animate `transform` / `opacity` / `clip-path`, and honor `@media (prefers-reduced-motion: reduce)`.

## 4. UI & Copy Patterns to Avoid

  - **No pre-heading eyebrows, decorative chips/badges, or hero spec strips.**
  - **No button walls or nested card cages:** At most one primary CTA button per content section; use segmented controls, tabs, radios, or switches for mode/filter choices.
  - **No decorative numbering or fake telemetry:** Never prefix headings with `01`, `02`, or Roman numerals unless steps are a genuine sequence; omit synthetic `"LIVE"` or `"SCROLL"` cues.
  - **Direct, customer-facing copy:** Cut filler ("seamless", "elevate", "reimagined"), lead headings with benefits rather than raw specs, keep headlines whole without `<br><em>` italic splits, and avoid em-dashes in generated copy.

## 5. Pre-Delivery Checklist & Full-Page Visual Critique

  - [ ] Opening format fits content vs. hero-led page
  - [ ] Typography discipline (<= 2 fonts, <= 3 body sizes, no `< 13px` above the fold)
  - [ ] Zero decorative UI clutter (no eyebrows, badges, fake numbering, nested card cages)
  - [ ] Copy & transition hygiene (no `transition: all`, honors `prefers-reduced-motion`)
  - [ ] Visually inspected across desktop (above & below the fold) and `390x844` mobile viewports with zero horizontal overflow or clipping.

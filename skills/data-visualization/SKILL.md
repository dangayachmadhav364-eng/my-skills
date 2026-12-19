---
name: data-visualization
description: "Plan, design, critique, and build clear web data visualizations, charts, dashboards, maps, timelines, and interactive visual stories. Use when choosing chart types, selecting rendering stacks (SVG/D3, Canvas2D, WebGL/Three.js), critiquing visual clutter, designing mobile-first responsive charts, or building interactive data explorers."
---

# data-visualization

Design and critique data visualizations where the analytical claim is immediately obvious, the visual form fits the data, and the implementation works cleanly across desktop and mobile.

## When to Use

  - Choosing the right chart or visual form for a dataset and audience.
  - Critiquing or redesigning cluttered dashboards, charts, or visual reports.
  - Selecting a web rendering stack (SVG/D3, Canvas2D, WebGL/Three.js, or geospatial libraries).
  - Designing interactive visualizations, small multiples, Gantt timelines, or scrollytelling views.

## Core Design Workflow

1.  **Frame the claim first.** Identify the audience, the stakes, and the required comparisons. Write the insight title as a testable claim before picking a chart type.
2.  **Choose the simplest truthful form.** Prefer direct labels, small multiples, and focused panels over distant legends and equal-weight KPI grids.
      - Use networks, trees, Sankeys, or alluvial diagrams only when structure or flow is the core story and simpler charts fail.
      - Use 3D only when depth or volume is intrinsic to the data, and define a static fallback.
3.  **Select the rendering stack by density and interaction:**
      - **D3 / SVG**: Bespoke vector geometry, direct labels, axes, annotations, crisp exports, and moderate mark counts.
      - **Canvas2D**: Dense flat marks, frequent redraws, custom hit testing, sparkline tables, or repeated microcharts.
      - **WebGL / Three.js / deck.gl**: GPU-scale marks, particles, shaders, smooth pan/zoom over massive datasets, or true 3D.
4.  **Design mobile and desktop as siblings.** Treat mobile portrait as a first-class surface rather than shrinking a desktop chart until labels collide.
5.  **Define interaction states up front.** For interactive views, specify default, hover/preview, selected, filtered, empty, loading, and reset states, with an obvious escape hatch and a static/export view that preserves the main claim without hover or autoplay.

## Anti-Patterns to Reject

  - Dashboards made of equally weighted KPI tiles with no hierarchy.
  - Decorative gradients, glows, shadows, or ambient particle animations that compete with the data.
  - Distant legend blocks when direct labeling or color-coded titles work better.
  - Decorative parallax or scrolljacking that forces the reader to fight the browser.
  - Fictional or placeholder data presented without clear labeling as simulated.

## Quality Checklist

  - The dominant comparison is obvious within seconds.
  - Supporting context is subordinate and accurate.
  - Annotations add meaning rather than clutter.
  - The chart survives resizing, grayscale/colorblind checks, and static export.

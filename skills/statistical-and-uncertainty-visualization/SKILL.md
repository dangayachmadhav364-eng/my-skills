---
name: statistical-and-uncertainty-visualization
description: "Design statistically honest and uncertainty-aware charts and dashboards. Use when visualizing distributions, confidence or prediction intervals, sample sizes, missing data, variance, A/B test results, or model uncertainty without misleading aggregation or smoothing."
---

# statistical-and-uncertainty-visualization

Build visualizations that show spread, estimation uncertainty, missingness, and sample size honestly instead of hiding variability behind single summary numbers.

## When to Use

  - Deciding between histograms, box plots, violin plots, strip/beeswarm plots, or ECDF plots.
  - Showing confidence intervals, prediction intervals, or model uncertainty cleanly.
  - Visualizing missing data, small sample sizes, or uneven denominators.
  - Fixing charts or dashboards where averages or smoothing hide critical variability.

## Core Steps

1.  **Name the statistical question, not just the chart type.** Clarify whether the viewer needs to judge central tendency, tail risk, multimodality, group difference, estimation precision, or data completeness.
2.  **Expose spread and sample size.**
      - Avoid bar charts of means alone when distribution shape or outliers matter; show raw points, intervals, or full distributions.
      - Annotate sample sizes (`n`) or encode denominator weight so small-sample extremes are not mistaken for strong signals.
3.  **Encode uncertainty truthfully.**
      - Distinguish **confidence intervals** (uncertainty about a parameter/mean) from **prediction intervals** (range of future individual observations).
      - Prefer graded encodings (fan charts, error bands, quantile dotplots, or hypothetical outcome plots) when binary error bars invite cliff-effect misinterpretation.
4.  **Surface missingness and aggregation effects.**
      - Show gaps explicitly rather than interpolating silently across missing periods.
      - Flag when binning width, smoothing bandwidth, or Simpson's paradox in pooled averages can reverse the apparent takeaway.
5.  **Explain the encoding concisely.** Pair nontrivial uncertainty encodings (like 95% credible intervals or quantile dotplots) with a plain-language caption stating what the interval represents.

## Gotchas

  - Never truncate axes or smooth time series in a way that hides regime shifts or variance spikes without explicitly calling it out.
  - Always explain why the chosen statistical encoding is more truthful than a simpler summary chart.

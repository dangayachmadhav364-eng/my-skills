---
name: pdf-viewer
description: "View, annotate, fill forms, stamp approvals, and sign PDFs in a live interactive viewer, then download the annotated copy. Use when the user invokes /pdf-viewer, /pdf-viewer:open, /pdf-viewer:annotate, /pdf-viewer:fill-form, or /pdf-viewer:sign, or asks to interactively view, highlight, mark up, fill form fields, stamp approvals, or place a visual signature or initials image on a local or remote academic PDF (arXiv, bioRxiv, Zenodo, OSF). Do not use for pure text extraction or PDF summarization."
---

# PDF Viewer

View, annotate, fill forms, stamp approvals, and place visual signatures on PDFs in a live interactive viewer powered by `@modelcontextprotocol/server-pdf` via `npx`, then export the annotated PDF.

## When to Use

  - Opening local PDF files or remote academic PDFs (arXiv, bioRxiv, Zenodo, OSF) in an interactive visual viewer
  - Collaboratively marking up contracts, papers, or reports section by section with highlights, sticky notes, and approval stamps (`APPROVED`, `DRAFT`, `CONFIDENTIAL`)
  - Completing interactive PDF form fields step by step with live visual preview
  - Placing a visual signature or initials image onto a PDF page and exporting the annotated copy

## Commands

| Command | Action |
| :--- | :--- |
| `/pdf-viewer:open` | Open a local or remote PDF in the interactive viewer |
| `/pdf-viewer:annotate` | Walk through the document section by section, propose and apply highlights, notes, or stamps |
| `/pdf-viewer:fill-form` | Inspect and fill interactive PDF form fields field by field with live preview |
| `/pdf-viewer:sign` | Place a visual signature or initials image on a target page and coordinates |

## Steps

1.  **Verify workflow fit and prerequisites**: Confirm interactive visual workflow is needed (for pure text extraction/summarization, read the PDF directly). Verify Node.js (`>= 18`) and `@modelcontextprotocol/server-pdf` via `npx`.
2.  **Resolve and load the PDF source**: Accept local paths or direct HTTPS PDF links (auto-convert `https://arxiv.org/abs/<id>` to `https://arxiv.org/pdf/<id>.pdf`).
3.  **Execute the requested workflow**: Run collaborative annotation, guided form filling, or visual signing with live previews.
4.  **Export**: Remind the user to download/export the annotated copy from the viewer toolbar.

## Gotchas

  - Do not use this skill for plain text extraction or summarization.
  - Remote links (other than arXiv `/abs/` URLs) must point directly to the HTTPS PDF stream.
  - `/pdf-viewer:sign` places a visual signature image—not a cryptographic or legally certified digital signature.

---
name: docx
description: "Use this skill whenever the user wants to create, read, edit, or manipulate Word documents (.docx files). Triggers include: any mention of 'Word doc', 'word document', '.docx', or requests to produce professional documents with formatting like tables of contents, headings, page numbers, or letterheads. Also use when extracting or reorganizing content from .docx files, inserting or replacing images in documents, performing find-and-replace in Word files, working with tracked changes or comments, or converting content into a polished Word document. If the user asks for a 'report', 'memo', 'letter', 'template', or similar deliverable as a Word or .docx file, use this skill. Do NOT use for PDFs, spreadsheets, Google Docs, or general coding tasks unrelated to document generation."
---

# DOCX Creation, Editing, and Analysis

## Overview

A `.docx` file is a ZIP archive containing XML files.

## Quick Reference

| Task | Approach |
|------|----------|
| Read/analyze content | `pandoc --track-changes=all document.docx -o output.md` or unpack for raw XML |
| Create new document | Use `docx-js` (`npm install -g docx`), then validate |
| Edit existing document | Unpack -> edit XML -> repack |
| Convert `.doc` to `.docx` | `python scripts/office/soffice.py --headless --convert-to docx document.doc` |
| Convert to images | `soffice --headless --convert-to pdf` + `pdftoppm -jpeg -r 150 document.pdf page` |
| Accept tracked changes | `python scripts/accept_changes.py input.docx output.docx` |

## Creating New Documents (`docx-js`)

### Critical Rules for `docx-js`

  - **Set page size explicitly** — `docx-js` defaults to A4; use US Letter (`12240 x 15840` DXA, 1440 DXA = 1 inch) for US documents.
  - **Landscape orientation** — Pass short edge as `width`, long edge as `height`, and `orientation: PageOrientation.LANDSCAPE` (`docx-js` swaps internally).
  - **Never use `\n`** — Use separate `Paragraph` elements.
  - **Never use unicode bullets** — Use `LevelFormat.BULLET` with `numbering.config`.
  - **PageBreak must be in a Paragraph** — Standalone creates invalid XML.
  - **ImageRun requires `type` and `altText`** — Always specify `png`/`jpg`/`svg` and `title`/`description`/`name`.
  - **Tables need DXA widths + dual widths** — Never use `WidthType.PERCENTAGE` (breaks in Google Docs). Set `width` (DXA), `columnWidths` (must sum to table width), and matching `width` on every `TableCell`.
  - **Cell margins & shading** — Add internal `margins` (`top/bottom: 80, left/right: 120`) and use `ShadingType.CLEAR` (never `SOLID`).
  - **Never use tables as dividers/rules** — Use a `border.bottom` on a `Paragraph`, and tab stops for multi-column footers.
  - **TOC requires `HeadingLevel` only** — Override built-in style IDs (`Heading1`, `Heading2`) with `outlineLevel` (`0`, `1`, ...).
  - **Validate after creating** — Run `python scripts/office/validate.py doc.docx`.

## Editing Existing Documents (Unpack -> Edit XML -> Pack)

1. **Unpack**: `python scripts/office/unpack.py document.docx unpacked/`
2. **Edit XML** in `unpacked/word/`:
   - Use XML entities for smart quotes (`&#x2018;`, `&#x2019;`, `&#x201C;`, `&#x201D;`).
   - Add `xml:space="preserve"` to `<w:t>` elements with leading/trailing spaces.
   - For tracked changes, wrap whole `<w:r>` blocks in `<w:del>` (using `<w:delText>`) and `<w:ins>` as siblings, preserving `<w:rPr>`.
   - When deleting an entire paragraph/list item, also add `<w:del/>` inside `<w:pPr><w:rPr>`.
   - For comments, run `python scripts/comment.py unpacked/ 0 "Comment"` and place `<w:commentRangeStart>` / `<w:commentRangeEnd>` as siblings of `<w:r>`.
3. **Pack**: `python scripts/office/pack.py unpacked/ output.docx --original document.docx`

## Dependencies

  - **pandoc**: Text extraction
  - **docx**: `npm install -g docx`
  - **LibreOffice**: PDF conversion (`scripts/office/soffice.py`)
  - **Poppler**: `pdftoppm` for rendering page images

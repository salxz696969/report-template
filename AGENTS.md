# Agent guide: CADT internship report template

## Purpose

A Typst version of the official CADT / IDT internship report template
(Generation 10 guideline). The headings, page order and formatting must keep
matching the official Word template and guideline; `README.md` lists the
rules. Content sections hold `TO FILL` placeholders.

## Where things are

| File | What it holds |
|---|---|
| `src/report.typ` | Entry point: page numbering (I, II … then 1, 2 …) and chapter order |
| `src/chapters/0_intro.typ` | Acknowledgment, Khmer and English abstracts, generated TOC / LOF / LOT, abbreviations table |
| `src/chapters/1_…` – `7_…`, `x_appendices.typ` | Chapters I–VII and Appendices |
| `src/theme/global-theme.typ` | Page, text, paragraph, list, caption, table, code and cross-reference styles |
| `src/theme/header-style.typ` | Numbered chapter headings and centred front-matter headings, with the spacing under each |
| `src/theme/spacing.typ` | Word-equivalent line spacing (1.5 lines) |
| `src/func/header-numbering.typ` | Heading numbers: `I.`, `1.1.`, `1.1.1.`, `a.` |
| `src/func/utils.typ` | `code-figure` for code listings |
| `src/references.bib` | Bibliography, printed in IEEE style (only cited entries appear) |
| `build.py`, `scripts/`, `Dockerfile` | Docker build: compile the body, merge the cover pages |

## Rules for edits

- Keep the heading names and order of the official template:
  - I. INTRODUCTION: 1.1 Presentation of Internship (1.1.1 Objective of
    Internship, 1.1.2 Duration of Internship); 1.2 Presentation of
    Organization (1.2.1 General Information of Company, 1.2.2 Service of
    Company, 1.2.3 Vision and Mission, 1.2.4 Organization Chart, 1.2.5
    Address and contact).
  - II. PRESENTATION OF THE PROJECT: 2.1 General Presentation of Project,
    2.2 Problematic, 2.3 Objectives, 2.4 Planning of Project.
  - III. LITERATURE REVIEW, IV. PROJECT ANALYSIS AND CONCEPTS, V. DETAIL
    CONCEPT, VI. IMPLEMENTATION, VII. CONCLUSION, REFERENCES, APPENDICES.
- Each chapter file starts with `= TITLE <ch_label>` in uppercase. The guide
  notes for a chapter go in a `//` comment at the top, never in the output.
- Every figure and table uses `#figure()` with a `caption:` and a `<label>`,
  and is cited in the text with `@label`.
- Do not hard-code spacing in chapters; change the theme files instead.
- Asset names: lowercase with hyphens (e.g. `admin-usecase.png`); prefer PNG.
- Generated PDFs are not committed (`out/` and `*.pdf` are gitignored).

## Build and check

```bash
./scripts/body-run.sh            # Docker: body only → out/report-body.pdf
./scripts/merge-run.sh           # Docker: body + cover → out/Internship_Report.pdf
typst compile src/report.typ out/report-body.pdf   # without Docker
```

To check the layout, render pages to PNG and look at them:
`typst compile src/report.typ "out/p{0p}.png" --ppi 100`.
Without Fira Code installed, Typst warns about the code font; the Docker
image has it.

## Adding or reordering chapters

1. Create the file under `src/chapters/`.
2. Add `#include "chapters/your-file.typ"` in `src/report.typ` between the
   `Move these files to reorder` markers.
3. For a chapter with sub-files, create a folder (e.g. `6_implementation/`)
   and include the sub-files from the chapter file.

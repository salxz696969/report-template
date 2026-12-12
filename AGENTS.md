# Agent guide: CADT internship report template

## Purpose

A Typst version of the official CADT / IDT internship report template
(Generation 10 guideline). The headings, page order and formatting must keep
matching the official Word template and guideline; `README.md` lists the
rules. Unfilled, the PDF must line up with the Word template's PDF export
(`Internship_Report_Template.docx`, pages 4 onwards) to within about 0.1 pt;
compare text positions after any theme change. Content sections hold the
template's placeholders (`#placeholder("<< Start your text >>")`).

## Where things are

| File | What it holds |
|---|---|
| `src/report.typ` | Entry point: page numbering (I, II … then 1, 2 …) and chapter order |
| `src/chapters/0_intro.typ` | Acknowledgment, Khmer and English abstracts, generated TOC / LOF / LOT, list of abbreviations, each with its page's line spacing |
| `src/chapters/1_…` – `7_…`, `x_appendices.typ` | Chapters I–VII and Appendices |
| `src/theme/global-theme.typ` | Page, text, paragraph, list, caption, figure, table, code and cross-reference styles |
| `src/theme/header-style.typ` | Numbered chapter headings and centred front-matter headings |
| `src/theme/outline-style.typ` | Table of contents and lists of figures / tables, with Word-style dot leaders |
| `src/theme/spacing.typ` | Word's line model: `line-spacing(n)` and the Khmer line height |
| `src/func/header-numbering.typ` | Heading numbers: `I.`, `1.1.`, `1.1.1.`, `a.` |
| `src/func/utils.typ` | `placeholder`, `abbreviation-table`, `code-figure` |
| `src/media/project-planning.png` | Picture of the template's sample figure |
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
    These have no sections in the template; do not add any to the template.
  - Chapter II ends with the template's sample page: Figure 1 "Project
    Planning" and Table 1 "Task Breakdown" after a page break.
- Line spacing follows Word's model (see `spacing.typ`): paragraph leading
  and spacing stay 0; spacing comes from text top and bottom edges. Change
  it with `line-spacing`, never with `par(leading)` or `v()` in chapters.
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

## Known differences from the Word template

- In Word's table of contents, "INTRODUCTION" starts at 1 in (a stray tab
  stop on that one line); here every chapter title starts at 1.5 in, like
  "II." to "VII." in Word.
- Word sets the sample table caption in Aptos; here every caption is Times
  New Roman, as the guideline asks. The table sits where Word puts it.

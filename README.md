# CADT Internship Report Template (Typst)

A [Typst](https://typst.app/) version of the official **CADT / IDT internship
report template** (Generation 10 guideline, updated 26 April 2026). It has
the same pages, headings and formatting as the Word template, so you only
write the content. Out of the box, the PDF matches the Word template's PDF
export page for page: every heading, placeholder, table-of-contents line and
page number sits in the same place (within about 0.1 pt).

What is already done for you:

- The full report skeleton in the template's order, with exactly the
  template's headings and its `<< Start your text >>` placeholders.
- The formatting rules from the guideline (see the checklist below).
- Table of contents, list of figures and list of tables generated
  automatically.
- A Docker build with every font the report needs, so nothing has to be
  installed except Docker.

---

## Report structure

| Pages | Content | File |
|---|---|---|
| Cover (3 pages) | Cover page, Khmer and English authorization pages | Official Word template → `out/report-header.pdf` |
| I – VII | Acknowledgment, មូលន័យសង្ខេប, Abstract, Table of Contents, List of Figures, List of Tables, List of Abbreviations | `src/chapters/0_intro.typ` |
| 1 … | I. INTRODUCTION: 1.1 Presentation of Internship (1.1.1 Objective of Internship, 1.1.2 Duration of Internship), 1.2 Presentation of Organization (1.2.1 General Information of Company, 1.2.2 Service of Company, 1.2.3 Vision and Mission, 1.2.4 Organization Chart, 1.2.5 Address and contact) | `1_introduction.typ` |
| | II. PRESENTATION OF THE PROJECT: 2.1 General Presentation of Project, 2.2 Problematic, 2.3 Objectives, 2.4 Planning of Project, then the template's sample figure and table | `2_project_definition.typ` |
| | III. LITERATURE REVIEW | `3_literature.typ` |
| | IV. PROJECT ANALYSIS AND CONCEPTS | `4_project_analysis.typ` |
| | V. DETAIL CONCEPT | `5_detail_concept.typ` |
| | VI. IMPLEMENTATION | `6_implementation.typ` |
| | VII. CONCLUSION | `7_conclusion.typ` |
| | REFERENCES | `src/references.bib` |
| | APPENDICES | `x_appendices.typ` |

Chapters III to VII have no sections in the template; add your own with
`==` and `===`. Each chapter file starts with a comment that repeats the
guideline's notes for that chapter. The Word template says you can adjust
the content, but check with your advisor and supervisor before changing
headings.

---

## Quick start (Docker, recommended)

You only need [Docker](https://docs.docker.com/engine/install/). On Windows,
run the scripts from Git Bash or WSL.

```bash
./scripts/body-run.sh      # compile the body once  → out/report-body.pdf
./scripts/body-watch.sh    # recompile the body on every save
./scripts/merge-run.sh     # body + cover pages     → out/Internship_Report.pdf
./scripts/merge-watch.sh   # the same, on every save
```

The first run builds the Docker image (Typst, fonts, Python). Add
`--no-build` to skip rebuilding it, e.g. `./scripts/body-watch.sh --no-build`.

### Without Docker

Install [Typst 0.15](https://github.com/typst/typst/releases) and the fonts
**Times New Roman**, **Khmer OS Siemreap** and **Fira Code**, then:

```bash
typst watch src/report.typ out/report-body.pdf
```

---

## Cover pages

The three cover pages (cover, Khmer authorization, English authorization)
come from the official Word template, because they use the CADT logos,
background photo and Khmer fonts.

1. Open the official template `Internship_Report_Template.docx`.
2. Fill in the first three pages: project title, company logo, your name
   (starting with Mr./Ms./Mrs.), supervisor, advisor and presentation date
   (e.g. June 23, 2025). Leave the "President" box empty.
3. Delete everything after page 3, then export it as PDF to
   `out/report-header.pdf`.
4. Run `./scripts/merge-run.sh`. The cover pages are added in front of the
   body in `out/Internship_Report.pdf`.

---

## Writing the report

- Replace every `#placeholder("<< Start your text >>")` line with your
  paragraphs. Write normal paragraphs; the first-line indent is added
  automatically (the template's placeholders are not indented, so neither are
  these).
- **Figures and tables**: always use `#figure(...)` with a `caption:` and a
  label, then cite it in the text with `@label`. It prints as a bold
  **Figure 1** or **Table 1**, as the guideline requires. Chapter II ends with
  the template's sample figure and table on their own page; replace them with
  yours and delete the `#pagebreak()` above them.

  ```typ
  #figure(
    image("../media/my-diagram.png", width: 80%),
    caption: [Project planning],
  ) <project_planning>

  @project_planning shows the project planning.
  ```

- **Code**: use `#code-figure` from `src/func/utils.typ`:

  ````typ
  #import "../func/utils.typ": code-figure

  #code-figure(
    [```ts
    const x = 1
    ```],
    caption: [What the code does],
  ) <my_code>
  ````

  Write folder trees in a ` ```folder ` block.
- **References**: add sources to `src/references.bib` and cite them with
  `@key`. They are printed in IEEE style, numbered in the order they are
  cited. Only cited sources appear. Delete the placeholder under REFERENCES in
  `src/report.typ` once you cite something.
- **Abbreviations**: replace the placeholder in `0_intro.typ` with
  `#abbreviation-table(...)` (two centred columns without borders, as in the
  guideline's sample), rows in alphabetical order.
- **Acknowledgment**: bold the names of the people you thank, e.g.
  `*H.E. Dr. Seng Sopheap*`.
- **Abstracts**: one paragraph each; the Khmer and English versions must mean
  the same. Write them last. Put the Khmer paragraph inside
  `#[ #set par(linebreaks: "simple") … ]`: it stops justified Khmer lines
  from starting with a stray space.
- Images go in `src/media/` (PNG, at least 300 dpi).

---

## Formatting rules applied

From the guideline and the Word template. You don't need to do anything for
these.

| Rule | Setting |
|---|---|
| Page | A4, margins 2.54 cm on every side |
| Text | Times New Roman 12 pt (Khmer: Khmer OS Siemreap 12 pt), justified |
| Line spacing | Word's own line model: 1.5 lines from the Introduction on, no extra space before or after paragraphs; Khmer lines are taller, as in Word |
| Indent | First line of every paragraph indented by one tab (0.5 in) |
| Page numbers | Times New Roman 10 pt, bottom centre; I, II, III … for the front matter, 1, 2, 3 … from the Introduction |
| Headings | Heading 1 16 pt uppercase with Roman numerals (I. INTRODUCTION); Heading 2 and 3 14 pt (1.1., 1.1.1.) with 8 pt before; the title starts at the 0.5 in tab; each chapter starts on a new page; content starts directly below the heading |
| Front-matter pages | Line spacing 2.5 on the Acknowledgment, Abstract and lists of figures and tables, 2.0 on the Khmer abstract, as the guideline asks |
| Captions | Times New Roman italic 9 pt, centred, colour #0E2841 for both, "Figure X: …" below figures and "Table X: …" above tables |
| Tables | Plain 0.5 pt black grid like Word's "Table Grid", single-spaced cells |
| Citing figures and tables | **Figure X** and **Table X** in bold |
| Long tables | Continue on the next page (with a `table.header`, the header row repeats) |
| Lists | Bullets as in the Word template: marker 0.25 in from the margin, text at 0.5 in; sub-lists use "o" at 0.75 in with text at 1.0 in. A sub-list is never split across pages; it moves to the next page as a whole |
| Table of contents | Generated; bold, single spacing with 6 pt before each line, dot leaders and page numbers placed like Word's |
| Lists of figures and tables | Generated; "Figure 1: …" lines, single spacing |
| References | IEEE style |

The guideline also warns against AI-generated text in the report: write the
content yourself and cite every source.

---

## Project structure

```
src/
├── report.typ        # Entry point: page numbering and chapter order
├── references.bib    # Bibliography (IEEE style)
├── chapters/         # Report content, one file per chapter
├── theme/            # Formatting (page, text, headings, captions, spacing, TOC)
├── func/             # Helpers (heading numbering, placeholder, abbreviation-table, code-figure)
└── media/            # Images (project-planning.png is the template's sample)
build.py              # Compile the body and merge the cover pages
scripts/              # Docker wrappers around build.py
```

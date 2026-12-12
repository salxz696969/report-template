# CADT Internship Report Template (Typst)

A [Typst](https://typst.app/) version of the official **CADT / IDT internship
report template** (Generation 10 guideline, updated 26 April 2026). It has
the same pages, headings and formatting as the Word template, so you only
write the content.

What is already done for you:

- The full report skeleton in the template's order, with every heading
  named exactly as in the Word template and `TO FILL` placeholders.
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
| I – VIII | Acknowledgment, មូលន័យសង្ខេប, Abstract, Table of Contents, List of Figures, List of Tables, List of Abbreviations | `src/chapters/0_intro.typ` |
| 1 … | I. INTRODUCTION | `1_introduction.typ` |
| | II. PRESENTATION OF THE PROJECT | `2_project_definition.typ` |
| | III. LITERATURE REVIEW | `3_literature.typ` |
| | IV. PROJECT ANALYSIS AND CONCEPTS | `4_project_analysis.typ` |
| | V. DETAIL CONCEPT | `5_detail_concept.typ` |
| | VI. IMPLEMENTATION | `6_implementation.typ` and `6_implementation/` |
| | VII. CONCLUSION | `7_conclusion.typ` |
| | REFERENCES | `src/references.bib` |
| | APPENDICES | `x_appendices.typ` |

Each chapter file starts with a comment that repeats the guideline's notes
for that chapter. The Word template says you can adjust the content, but
check with your advisor and supervisor before changing headings.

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

- Replace every `TO FILL` text. Write normal paragraphs; the first-line
  indent is added automatically.
- **Figures and tables**: always use `#figure(...)` with a `caption:` and a
  label, then cite it in the text with `@label`. It prints as a bold
  **Figure 1** or **Table 1**, as the guideline requires.

  ```typ
  #figure(
    image("../media/my-diagram.png", width: 80%),
    caption: [Project planning],
  ) <project_planning>

  @project_planning shows the project planning.
  ```

- **Code**: use `#code-figure` from `src/func/utils.typ` (see the chapter VI
  files). Write folder trees in a ` ```folder ` block.
- **References**: add sources to `src/references.bib` and cite them with
  `@key`. They are printed in IEEE style, numbered in the order they are
  cited. Only cited sources appear.
- **Abbreviations**: add rows to the table in `0_intro.typ`, in
  alphabetical order.
- **Acknowledgment**: bold the names of the people you thank, e.g.
  `*H.E. Dr. Seng Sopheap*`.
- **Abstracts**: one paragraph each; the Khmer and English versions must mean
  the same. Write them last. Keep the Khmer paragraph inside its `#[ … ]`
  wrapper: it stops justified Khmer lines from starting with a stray space.
- Images go in `src/media/` (PNG, at least 300 dpi). Replace
  `placeholder.png`.

---

## Formatting rules applied

From the guideline and the Word template. You don't need to do anything for
these.

| Rule | Setting |
|---|---|
| Page | A4, margins 2.54 cm on every side |
| Text | Times New Roman 12 pt (Khmer: Khmer OS Siemreap 12 pt), justified |
| Line spacing | 1.5, no extra space before or after paragraphs |
| Indent | First line of every paragraph indented by one tab (0.5 in) |
| Page numbers | Times New Roman 10 pt, bottom centre; I, II, III … for the front matter, 1, 2, 3 … from the Introduction |
| Headings | Heading 1 16 pt uppercase with Roman numerals (I. INTRODUCTION); Heading 2 and 3 14 pt (1.1., 1.1.1.); each chapter starts on a new page; content starts directly below the heading |
| Front-matter pages | Spacing under each heading measured from the Word template (wider on the Acknowledgment, abstracts and lists) |
| Captions | Times New Roman italic 9 pt, centred, "Figure X: …" below figures and "Table X: …" above tables, same colour for both |
| Citing figures and tables | **Figure X** and **Table X** in bold |
| Long tables | Continue on the next page with the header row repeated |
| Lists | A sub-list is never split across pages; it moves to the next page as a whole |
| Table of contents, lists of figures and tables | Generated; single spacing with 6 pt before each line |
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
├── theme/            # Formatting (page, text, headings, captions, spacing)
├── func/             # Helpers (heading numbering, code-figure)
└── media/            # Images (replace placeholder.png)
build.py              # Compile the body and merge the cover pages
scripts/              # Docker wrappers around build.py
```

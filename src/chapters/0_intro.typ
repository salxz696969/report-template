#import "../theme/header-style.typ": front-gaps, heading-gap
#import "../theme/spacing.typ": word-lines

// Front matter, numbered I, II, III … in the order of the CADT template:
// Acknowledgment, មូលន័យសង្ខេប, Abstract, Table of Contents, List of Figures,
// List of Tables, List of Abbreviations.

// Spacing used by the table of contents and the lists: single line spacing
// with 6 pt before each line, as in the template.
#let list-line-gap = word-lines(1.0) + 6pt

// ─────────────────────────────────────────────────────────────────────────────
// Thank everyone who is part of your achievement, for example
// H.E. Dr. Seng Sopheap (President of CADT), your advisor, your supervisor,
// your family and your colleagues. Bold every name you mention, e.g. *Name*.
#heading-gap.update(front-gaps.wide)
= ACKNOWLEDGMENT

TO FILL — Write your acknowledgment. Thank the university leadership,
your advisor, your company supervisor and everyone who supported you
during the internship. Bold the names of the people you mention.

// ─────────────────────────────────────────────────────────────────────────────
// ONE paragraph in Khmer (Khmer OS Siemreap 12 pt; English words stay in
// Times New Roman 12 pt): present the project, its problems and objectives,
// the solution, and a short conclusion. It must mean the same as the English
// abstract. Write it last.
#heading-gap.update(front-gaps.wide)
= #text(stroke: 0.03em + black)[មូលន័យសង្ខេប]

// Keep the paragraph inside #[ … ]: with Typst's default line breaking,
// justified Khmer text sometimes starts a line with a stray space.
#[
  #set par(linebreaks: "simple")

  TO FILL — សរសេរមូលន័យសង្ខេបរបស់អ្នកជាភាសាខ្មែរ (មួយកថាខណ្ឌ)។
]

// ─────────────────────────────────────────────────────────────────────────────
// ONE paragraph in English with the same meaning as the Khmer abstract.
#heading-gap.update(front-gaps.wide)
= ABSTRACT

TO FILL — Write your English abstract here in one paragraph: present the
project, explain its problems and objectives, the solution, and give a
short conclusion.

// ─────────────────────────────────────────────────────────────────────────────
// DO NOT EDIT: generated from the headings.
#heading-gap.update(front-gaps.toc)
= TABLE OF CONTENTS
#{
  show link: set text(fill: black)
  set par(justify: false, first-line-indent: 0pt)
  set outline.entry(fill: repeat(box(width: 0.265em)[.]))

  show outline.entry: it => block(
    above: list-line-gap,
    below: list-line-gap,
    inset: (left: if it.level == 1 { 0pt } else { 12pt }),
    text(size: 12pt, weight: "bold", {
      // Khmer OS Siemreap has no bold face, so thicken Khmer text instead.
      show regex("[\u{1780}-\u{17FF}]+"): set text(stroke: 0.03em + black)
      link(
        it.element.location(),
        if it.prefix() == none [
          #it.inner()
        ] else [
          #box(width: if it.level == 1 { 0.5in } else { 0.6in })[#it.prefix()]#it.inner()
        ],
      )
    }),
  )
  outline(title: none, depth: 3)
}

// ─────────────────────────────────────────────────────────────────────────────
// DO NOT EDIT: generated from the figure captions.
#heading-gap.update(front-gaps.wide)
= LIST OF FIGURES
#{
  set outline.entry(fill: repeat(box(width: 0.265em)[.]))
  show link: set text(fill: black)
  set par(justify: false, first-line-indent: 0pt)
  set text(font: "Times New Roman", size: 12pt, weight: "regular")
  show outline.entry: it => block(
    above: list-line-gap,
    below: list-line-gap,
    link(it.element.location(), it.indented([#it.prefix():], it.inner())),
  )
  outline(target: figure.where(kind: image), title: none)
}

// ─────────────────────────────────────────────────────────────────────────────
// DO NOT EDIT: generated from the table captions.
= LIST OF TABLES
#{
  set outline.entry(fill: repeat(box(width: 0.265em)[.]))
  show link: set text(fill: black)
  set par(justify: false, first-line-indent: 0pt)
  set text(font: "Times New Roman", size: 12pt, weight: "regular")
  show outline.entry: it => block(
    above: list-line-gap,
    below: list-line-gap,
    link(it.element.location(), it.indented([#it.prefix():], it.inner())),
  )
  outline(target: figure.where(kind: table), title: none)
}

// ─────────────────────────────────────────────────────────────────────────────
// Keep the abbreviations in alphabetical order.
#heading-gap.update(front-gaps.table)
= LIST OF ABBREVIATIONS
#table(
  columns: (1fr, 2fr),
  align: (center, center),
  table.header([*Abbreviation*], [*Explanation*]),
  [API], [Application Programming Interface],
  [IT], [Information Technology],
  [TO FILL], [TO FILL],
)

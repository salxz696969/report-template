#import "../theme/spacing.typ": line-spacing
#import "../theme/outline-style.typ": list-of, table-of-contents
#import "../func/utils.typ": abbreviation-table, placeholder

// Front matter, numbered I, II, III … in the order of the CADT template:
// Acknowledgment, មូលន័យសង្ខេប, Abstract, Table of Contents, List of Figures,
// List of Tables, List of Abbreviations. The `#show: line-spacing.with(…)`
// line above each heading is the line spacing the guideline asks for on
// that page; keep it.

// ─────────────────────────────────────────────────────────────────────────────
// Line spacing 2.5. Thank everyone who is part of your achievement, for
// example H.E. Dr. Seng Sopheap (President of CADT), your advisor, your
// supervisor, your family and your colleagues. Bold every name you mention,
// e.g. *Name*. Replace the placeholder with your paragraphs.
#show: line-spacing.with(2.5)
= ACKNOWLEDGMENT

#placeholder("<<Start your text>>")

// ─────────────────────────────────────────────────────────────────────────────
// Line spacing 2.0. ONE paragraph in Khmer (Khmer OS Siemreap 12 pt; English
// words stay in Times New Roman 12 pt): present the project, its problems and
// objectives, the solution, and a short conclusion. It must mean the same as
// the English abstract. Write it last.
//
// Write the paragraph inside #[ … ] with `#set par(linebreaks: "simple")`:
// with Typst's default line breaking, justified Khmer text sometimes starts
// a line with a stray space.
#show: line-spacing.with(2.0)
= #text(stroke: 0.03em + black)[មូលន័យសង្ខេប]

#placeholder("<<ចាប់ផ្តើមអត្ថបទរបស់អ្នក>>")

// ─────────────────────────────────────────────────────────────────────────────
// Line spacing 2.5. ONE paragraph in English with the same meaning as the
// Khmer abstract: present the project, explain its problems and objectives,
// the solution, and give a short conclusion.
#show: line-spacing.with(2.5)
= ABSTRACT

#placeholder("<<Start your text>>")

// ─────────────────────────────────────────────────────────────────────────────
// DO NOT EDIT: generated from the headings.
#show: line-spacing.with(1.5)
= TABLE OF CONTENTS
#table-of-contents()

// ─────────────────────────────────────────────────────────────────────────────
// DO NOT EDIT: generated from the figure captions.
#show: line-spacing.with(2.5)
= LIST OF FIGURES
#list-of(image)

// ─────────────────────────────────────────────────────────────────────────────
// DO NOT EDIT: generated from the table captions.
= LIST OF TABLES
#list-of(table)

// ─────────────────────────────────────────────────────────────────────────────
// Keep the abbreviations in alphabetical order. Replace the placeholder with
// the table, for example:
//   #abbreviation-table(
//     [API], [Application Programming Interface],
//     [IT], [Information Technology],
//   )
= LIST OF ABBREVIATIONS

#placeholder("<<Start your list of abbreviations>>")

// Entry point of the report body. The three cover pages come from the
// official CADT Word template and are merged in front of this PDF by
// build.py (see README.md).
//
// Only edit the chapter list between the markers below.

#import "theme/global-theme.typ": main-style
#import "theme/header-style.typ": centered-unnumbered-header, front-gaps, heading-gap, numbered-header

#show: main-style

// Front matter: pages numbered I, II, III …
#set page(numbering: "I")
#counter(page).update(1)
#show: centered-unnumbered-header

#include "chapters/0_intro.typ"

// Chapters: pages numbered 1, 2, 3 …
#set page(numbering: "1")
#counter(page).update(1)
#show: numbered-header

// ========= Move these files to reorder ======================================

#include "chapters/1_introduction.typ"
#include "chapters/2_project_definition.typ"
#include "chapters/3_literature.typ"
#include "chapters/4_project_analysis.typ"
#include "chapters/5_detail_concept.typ"
#include "chapters/6_implementation.typ"
#include "chapters/7_conclusion.typ"

// ============================================================================

#set heading(numbering: none)
#show: centered-unnumbered-header
#heading-gap.update(front-gaps.normal)

// IEEE style only: references are numbered [1], [2] … in the order they are
// first cited. Only cited entries of references.bib are printed.
= REFERENCES
#bibliography("references.bib", style: "ieee", title: none)

#include "chapters/x_appendices.typ"

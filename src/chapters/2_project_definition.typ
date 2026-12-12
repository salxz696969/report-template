#import "../func/utils.typ": placeholder

// Give an overview of the project. Explain its problems and objectives
// clearly: this is one of the most important parts of the report.
// "Planning of Project" covers the whole internship from start to end and
// needs a table showing your schedule.

= PRESENTATION OF THE PROJECT <ch_project_presentation>

#placeholder("<< Start your text >>")

== General Presentation of Project

#placeholder("<< Start your text >>")

== Problematic

#placeholder("<< Start your text >>")

== Objectives

#placeholder("<< Start your text >>")

== Planning of Project

#placeholder("<< Start your text >>")

// ── Sample figure and table from the template ───────────────────────────────
// The template shows how a figure and a table look on a page of their own.
// Replace them with your own (cite them in the text as @project_planning and
// @task_breakdown) and delete the page break.
#pagebreak()

#figure(
  // The picture border of the template sample.
  box(
    stroke: 0.75pt + rgb("#156082"),
    outset: 0.375pt,
    image("../media/project-planning.png", width: 188.6pt),
  ),
  caption: [Project Planning],
) <project_planning>

#figure(
  table(
    columns: (1fr,) * 4,
    [Lorem], [Lorem], [Lorem], [Lorem],
    [Lorem], [Lorem], [Lorem], [Lorem],
  ),
  caption: [Task Breakdown],
) <task_breakdown>

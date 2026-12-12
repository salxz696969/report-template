// Give an overview of the project. Explain its problems and objectives
// clearly: this is one of the most important parts of the report.
// "Planning of Project" covers the whole internship from start to end and
// needs a table showing your schedule.

= PRESENTATION OF THE PROJECT <ch_project_presentation>

This chapter presents the project: what it is, the problems it addresses,
its objectives and how the work was planned during the internship.

== General Presentation of Project

TO FILL — Describe the project: what it is, its purpose, who uses it and
the main problems it solves.

== Problematic

TO FILL — Describe the main problems the project addresses. List each
problem with a short explanation.

== Objectives

TO FILL — List the objectives of the project. Each objective should answer
one of the problems above.

== Planning of Project

TO FILL — Describe how the project was planned from the beginning of the
internship to the end, and how tasks were organized. @activity_table shows
the schedule.

=== Methodology

TO FILL — Describe the development method followed during the internship
(for example Agile, Scrum or Kanban @kanban_guide).

=== Project Timeline

TO FILL — Explain the main phases of the internship shown in
@activity_table.

#figure(
  align(center)[
    #set text(size: 9pt)

    #let task-row(..weeks) = (
      ..weeks
        .pos()
        .map(w => {
          if w == [x] {
            table.cell(fill: rgb("#299ddc"))[]
          } else {
            []
          }
        }),
    )

    #table(
      columns: (25%, ..(75% / 13,) * 13),
      table.header(
        table.cell(align: center, rowspan: 2)[*Tasks*],
        table.cell(align: center, colspan: 13)[*Weeks*],
        ..range(1, 14).map(i => table.cell(align: center)[*#i*]),
      ),

      table.cell(align: left)[TO FILL],
      ..task-row([x], [x], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ]),

      table.cell(align: left)[TO FILL],
      ..task-row([ ], [x], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ]),

      table.cell(align: left)[TO FILL],
      ..task-row([ ], [ ], [x], [x], [x], [x], [x], [x], [x], [x], [x], [x], [x]),

      table.cell(align: left)[TO FILL],
      ..task-row([ ], [ ], [x], [x], [x], [x], [x], [x], [x], [x], [x], [x], [x]),

      table.cell(align: left)[TO FILL],
      ..task-row([ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [ ], [x], [x], [x], [x]),
    )
  ],
  caption: [TO FILL — Project timeline],
) <activity_table>

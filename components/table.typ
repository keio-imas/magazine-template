#import "/theme.typ": BASE_COLOR, HEADING_FONT

#let three-line-table(
  header: (),
  columns: auto,
  align: left,
  inset: (x: 0.6em, y: 0.5em),
  ..cells,
) = {
  assert(header.len() > 0, message: "header に見出しの配列を指定してください．")
  let columns = if columns == auto { header.len() } else { columns }

  set par(first-line-indent: 0pt)
  show table.cell.where(y: 0): set text(font: HEADING_FONT, weight: "medium")

  table(
    columns: columns,
    align: align,
    inset: inset,
    stroke: none,
    table.header(
      table.hline(stroke: (paint: BASE_COLOR, thickness: 0.08em)),
      ..header,
      table.hline(stroke: (paint: BASE_COLOR, thickness: 0.05em)),
    ),
    ..cells,
    table.hline(stroke: (paint: BASE_COLOR, thickness: 0.08em)),
  )
}

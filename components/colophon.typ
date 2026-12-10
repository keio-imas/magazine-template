#import "/theme.typ": *
#import "/util.typ": *

#import "@preview/zebra:0.1.0": datamatrix, qrcode

#let colophon_block(
  title: [],
  subtitle: [],
  author: [],
  contact: [],
  printer: [],
  date: datetime(year: 2026, month: 1, day: 1),
) = {
  // configure
  set align(left)

  // ===== colophon =====

  set par(first-line-indent: 0pt, hanging-indent: 0pt)
  v(1fr)
  text(font: HEADING_FONT, size: 16pt, weight: "semibold")[#title] 
  linebreak()
  text(font: HEADING_FONT, size: 12pt, weight: "medium")[#subtitle]
  v(0.5em)

  let rows = (
    [発行日：#date.year() 年#date.month() 月#date.day() 日],
  )
  let items = (
    ("発行者", author),
    ("連絡先", contact),
    ("印刷所", printer),
  )

  for item in items {
    let label = item.at(0)
    let value = item.at(1)

    if value != [] {
      rows.push([#label：#value])
    }
  }

  {
    set text(font: BODY_FONT, size: 10pt, weight: "medium")
    grid(
      columns: 1,
      align: left,
      inset: 0pt,
      row-gutter: 0.4em,
      ..rows,
    )
  }

  v(4em)

  block[
    #align(center)[
      #qrcode("https://x.com/" + to_string(contact), width: 10em)
      #text[感想はこちらから]
    ]
  ]
  v(2fr)
}

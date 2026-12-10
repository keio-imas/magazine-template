#import "/theme.typ": BASE_COLOR, ACCENT_COLOR, HEADING_FONT, BODY_FONT
#import "/components/header.typ": chapter-mark

#let part(title, subtitle) = page(
  margin: 0pt,
  header: none,
  footer: none,
  background: none,
  foreground: none,
  {
    set par(first-line-indent: 0pt, spacing: 0pt)
    show heading: it => {
      [#metadata(none) <chapter-start>]
      chapter-mark(it.body)
      let title-style = text.with(
        font: HEADING_FONT,
        weight: "semibold",
        tracking: 0.08em,
        fill: BASE_COLOR,
      )
      let natural-width = measure(title-style(size: 64pt, it.body)).width
      let title-size = 64pt * calc.min(1, 74mm / calc.max(natural-width, 1pt))
      title-style(size: title-size, it.body)
    }
    show heading: set block(above: 0pt, below: 0pt)

    counter("part").step()
    context {
      let index = str(counter("part").get().first())
      if index.len() < 2 { index = "0" + index }

      layout(size => {
        let frame-size = 90mm
        let frame-left = (size.width - frame-size) / 2
        let frame-top = (size.height - frame-size) / 2 - 3mm
        let frame-right = frame-left + frame-size
        let frame-bottom = frame-top + frame-size
        let fine-stroke = 0.45pt + BASE_COLOR.lighten(50%)
        let axis-stroke = 0.8pt + BASE_COLOR
        let at(x, y, body) = place(top + left, dx: x, dy: y, body)
        let segment(x1, y1, x2, y2, stroke) = at(
          x1, y1, line(end: (x2 - x1, y2 - y1), stroke: stroke),
        )
        let grid-mark(x, y, edge, divisions) = {
          at(x, y, rect(width: edge, height: edge, stroke: fine-stroke))
          for i in range(1, divisions) {
            let offset = edge * i / divisions
            segment(x + offset, y, x + offset, y + edge, fine-stroke)
            segment(x, y + offset, x + edge, y + offset, fine-stroke)
          }
        }

        // Pale panels and construction lines sit behind the central frame.
        at(frame-left - 14mm, frame-top - 22mm, rect(
          width: 61mm, height: 64mm, fill: BASE_COLOR.lighten(94%), stroke: none,
        ))
        at(frame-right - 42mm, frame-bottom - 15mm, rect(
          width: 65mm, height: 42mm, fill: BASE_COLOR.lighten(94%), stroke: none,
        ))
        at(frame-left + 4mm, frame-top - 8mm, rect(
          width: frame-size + 9mm, height: frame-size + 23mm, stroke: fine-stroke,
        ))

        segment(4mm, size.height - 32mm, frame-left + 18mm, frame-bottom - 18mm, fine-stroke)
        segment(frame-right - 21mm, frame-top + 21mm, size.width - 4mm, 26mm, fine-stroke)
        grid-mark(frame-right - 13mm, frame-top - 21mm, 26mm, 3)
        grid-mark(frame-left - 14mm, frame-bottom - 1mm, 16mm, 2)

        segment(frame-left, frame-top - 45mm, frame-left, frame-top, axis-stroke)
        segment(frame-left - 28mm, frame-top, frame-left, frame-top, axis-stroke)
        segment(frame-right, frame-bottom, frame-right + 33mm, frame-bottom, axis-stroke)
        segment(frame-right, frame-bottom, frame-right, frame-bottom + 45mm, axis-stroke)

        at(frame-left, frame-top, rect(
          width: frame-size, height: frame-size, fill: white, stroke: none,
        ))
        at(frame-right - 21mm, frame-top, polygon(
          (0pt, 21mm), (21mm, 0pt), (21mm, 21mm),
          fill: BASE_COLOR.lighten(82%), stroke: none,
        ))
        at(frame-left, frame-bottom - 18mm, polygon(
          (0pt, 0pt), (18mm, 0pt), (0pt, 18mm),
          fill: BASE_COLOR.lighten(82%), stroke: none,
        ))
        segment(frame-right - 21mm, frame-top + 21mm, frame-right, frame-top, fine-stroke)
        segment(frame-left, frame-bottom, frame-left + 18mm, frame-bottom - 18mm, fine-stroke)
        at(frame-left, frame-top, rect(
          width: frame-size, height: frame-size, stroke: 1.6pt + ACCENT_COLOR,
        ))

        at(frame-left, frame-top + 10mm, block(width: frame-size,
          align(center, text(
            font: HEADING_FONT, size: 38pt, weight: "bold",
            tracking: 0.12em, fill: ACCENT_COLOR, index,
          )),
        ))
        segment(
          size.width / 2 - 10.5mm, frame-top + 29mm,
          size.width / 2 + 10.5mm, frame-top + 29mm, axis-stroke,
        )
        at(frame-left, frame-top + 34mm, block(
          width: frame-size, height: 28mm,
          align(center + horizon, [
            #heading(level: 1, numbering: none, outlined: true, title) <part-heading>
          ]),
        ))
        at(frame-left + 3mm, frame-top + 64mm, block(
          width: frame-size - 6mm,
          align(center, text(
            font: BODY_FONT, size: 12pt, tracking: 0.05em,
            fill: BASE_COLOR, subtitle,
          )),
        ))
        segment(
          size.width / 2 - 8mm, frame-top + 78mm,
          size.width / 2 + 8mm, frame-top + 78mm, axis-stroke,
        )

        // Corner marks and the folio belong to the part page only.
        for x in (11.5mm, size.width - 11.5mm) {
          for y in (11.5mm, size.height - 11.5mm) {
            let dx = if x < size.width / 2 { 6.5mm } else { -6.5mm }
            let dy = if y < size.height / 2 { 6.5mm } else { -6.5mm }
            segment(x, y, x + dx, y, axis-stroke)
            segment(x, y, x, y + dy, axis-stroke)
          }
        }
        let folio-y = size.height - 15.5mm
        segment(36mm, folio-y, size.width / 2 - 12mm, folio-y, fine-stroke)
        segment(size.width / 2 + 12mm, folio-y, size.width - 36mm, folio-y, fine-stroke)
        at(0pt, folio-y - 2.5mm, block(width: size.width, align(center,
          text(font: BODY_FONT, size: 10pt, fill: BASE_COLOR, counter(page).display("1")),
        )))
      })
    }
  },
)

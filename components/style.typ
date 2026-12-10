#import "/theme.typ": ACCENT_COLOR, HEADING_FONT, BODY_FONT
#import "/components/header.typ": chapter-mark

#let configure(body) = {

  /* ===== global settings ===== */
  /* page */
  set page(
    paper: "a4",
    margin: (x: 25mm, y: 25mm),
    columns: 1,
    binding: left,
  )

  /* text */
  set text(
    font: BODY_FONT,
    size: 10pt,
  )
  set strong(delta: 100)
  show strong: set text(weight: "medium")
  // show "。": "．"
  // show "、": "，"

  /* heading */
  set heading(numbering: "1.a")
  show heading: it => {
    if it.level == 1 {
      pagebreak(weak: true)
      [#metadata(none) <chapter-start>]
      chapter-mark(it.body)
      v(2em)
    }
    text(font: HEADING_FONT, weight: "medium")[#it]
    v(0.5em)
  }
  show heading.where(level: 1): set text(size: 24pt)
  show heading.where(level: 2): set text(size: 16pt)
  show heading.where(level: 3): set text(size: 12pt)
  show heading: set block(sticky: true)

  show heading.where(level: 2): it => {
    block(
      stack(
        dir: ltr,
        spacing: 0.5em,
        box(
          rect(
            width: 0.4em,
            height: 0.8em,
            fill: ACCENT_COLOR,
            radius: 0pt,
          ),
          inset: (bottom: -0.1em),
        ),
        text(font: HEADING_FONT, weight: "medium")[#it]
      )
    )
  }

  /* figure */
  show figure: set block(breakable: true, above: 2em, below: 2em)

  /* paragraph */
  set par(
    first-line-indent: (amount: 1em, all: true),
  )
  
  /* math equation */
  set math.equation(
    numbering: "(1.1)"
  )

  /* bibliography */
  set bibliography(style: "ieee", group: none)
  show bibliography : set heading(level: 2)

  body
}

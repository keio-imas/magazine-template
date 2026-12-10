#import "/theme.typ": BODY_FONT

#let chapter(title, author) = {
  pagebreak(weak: true)
  set par(first-line-indent: 0pt)
  heading(level: 1, title)
  if author not in (none, [], "") {
    block(
      above: 0em,
      below: 0em,
      breakable: false,
      sticky: true,
      text(font: BODY_FONT, size: 1.2em, author),
    )
    v(4em)
  }
}

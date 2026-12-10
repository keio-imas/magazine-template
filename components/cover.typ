#let cover-page(source) = page(
  margin: 0pt,
  columns: 1,
  header: none,
  footer: none,
  numbering: none,
  background: none,
  foreground: none,
  {
    set par(first-line-indent: 0pt, spacing: 0pt)
    image(source, width: 100%, height: 100%, fit: "contain")
  },
)

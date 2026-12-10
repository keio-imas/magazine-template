#import "/theme.typ": BASE_COLOR, HEADING_FONT
#import "/util.typ": inline-title

#let chapter-mark(title) = [#metadata(title) <running-chapter>]

#let chapter-header() = context {
  let page = here().position().page
  // Compare physical pages so a chapter also appears on its opening page．
  let chapters = query(<running-chapter>).filter(chapter => {
    chapter.location().position().page <= page
  })
  if chapters.len() == 0 { return [] }

  set text(font: HEADING_FONT, size: 0.8em, fill: BASE_COLOR, weight: "medium")
  set par(first-line-indent: 0pt)
  show linebreak: none
  show parbreak: none
  align(right, inline-title(chapters.last().value))
}

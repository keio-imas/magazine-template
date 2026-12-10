#import "/theme.typ": BASE_COLOR, MAIN_COLOR, ACCENT_COLOR
#import "/components/title.typ" : title_block
#import "/components/cover.typ": cover-page
#import "/components/style.typ"
#import "/components/colophon.typ" : colophon_block
#import "/components/toc.typ" : toc_block
#import "/components/header.typ": chapter-header

#let template(
  title: [],
  subtitle: [],
  cover-image: none,
  front-cover: none,
  back-cover: none,
  author: [],
  contact: [],
  date: datetime(year: 2026, month: 1, day: 1),
  printer: [],
  body,
) = {
  show: style.configure.with()

  set document(
    title: title,
    author: author.text,
    date: date
  )

  /* ===== epilogue of the title page ===== */
  /* reset page numbering */
  set heading(numbering: none)

  if front-cover != none {
    cover-page(front-cover)
  }

  /* ===== prologue of the title page ===== */
  title_block(
    title: title,
    subtitle: subtitle,
    cover-image: cover-image,
    author: author,
    contact: contact,
    date: date,
  )
  pagebreak()

  /* ===== table of contents ===== */
  counter(page).update(1)
  set page(numbering: "1")
  toc_block() 
  pagebreak()


  /* ===== main body ===== */
  set page(header: chapter-header())
  body
  pagebreak()

  /* ===== bibliography ===== */
  // pagebreak()
  // bibliography("/resources/references.bib", title: "References")

  set page(numbering: none, header: none)
  colophon_block(
    title: title,
    subtitle: subtitle,
    author: author,
    contact: contact,
    printer: printer,
    date: date,
  )

  if back-cover != none {
    cover-page(back-cover)
  }
}

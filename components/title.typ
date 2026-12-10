#import "/theme.typ" : *

#let __title_internal(
  title: [],
  subtitle: [],
  cover-image: none,
  author: [],
  contact: [],
  date: datetime(year: 2026, month: 1, day: 1),
) = {
    align(center, 
        block[
            #v(1fr)
            #text(size: 24pt, weight: "semibold", font: HEADING_FONT)[#title] \
            #v(0.5em)
            #text(14pt, weight: "medium", font: HEADING_FONT)[#subtitle] \
            #if cover-image != none {
              v(1.5fr)
              if type(cover-image) == str {
                image(cover-image, width: 60%)
              } else {
                cover-image
              }
              v(1.5fr)
            } else {
              v(3fr)
            }
            #text(14pt)[#author] \
            #text(10pt)[
              // #date.year()-#date.month()-#date.day()
              #contact
            ]
            #v(0.5fr)
        ]
    )
}

#let title_block(
  title: [],
  subtitle: [],
  cover-image: none,
  author: [],
  contact: [],
  date: datetime(year: 2026, month: 1, day: 1),
) = {
  place(
      top + center,
      float: true,
      scope: "parent",
      __title_internal(
          title: title,
          subtitle: subtitle,
          cover-image: cover-image,
          author: author,
          contact: contact,
          date: date,
      )
  )
}

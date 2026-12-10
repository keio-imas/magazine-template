#import "@preview/basho:0.1.0" as basho
#import "/theme.typ": HEADING_FONT

// Config extension points documented by Basho:
// https://github.com/KoyaTofu42/typst-basho/blob/main/docs/extending.md
// https://github.com/KoyaTofu42/typst-basho/blob/main/docs/layout-hooks.md
#let heading-style = (
  transform: (tokens, _) => {
    let tokens = tokens
    // Basho prefixes headings with a line break. At the start of a story it
    // would create an empty column before the title.
    if tokens.len() > 1 and tokens.first().type == "newline" and tokens.at(1).type == "heading-anchor" {
      let _ = tokens.remove(0)
    }
    let result = ()
    for token in tokens {
      if token.type == "basho-author-start" {
        // Replace the title's paragraph break with vertical spacing so the
        // author continues below it in the same column, at the body size.
        if result.len() > 0 and result.last().type == "parbreak" {
          let _ = result.pop()
        }
        result.push((type: "spacing", width: 1em))
      } else {
        result.push(token)
      }
    }
    result
  },
  node-renderers: (
    "char": (token, config) => {
      let level = token.at("heading", default: none)
      if level == none { return none }
      let scale = if level <= 3 { config.sizing.heading-scales.at(level - 1) } else { 1 }
      let size = config.sizing.char-box * scale
      // Reserve the title gutter during Basho's column measurement. Replay
      // adds it around the whole column so the author stays centered too.
      let gutter = if level == 1 and not token.at("tate-column-replay", default: false) {
        config.layout.at("title-gap", default: 2em)
      } else { 0pt }
      let h-align = if (basho.kinsoku.at("is-forbidden-end"))(token, config.kinsoku.forbidden-end) {
        right
      } else if (basho.kinsoku.at("if-forbidden-start"))(token, config.kinsoku.forbidden-start) {
        left
      } else { center }
      box(inset: (left: gutter), box(
        width: size,
        height: size,
        align(h-align + horizon, text(
          font: HEADING_FONT,
          size: size,
          weight: "semibold",
          features: config.features,
          token.text,
        )),
      ))
    },
  ),
)

#let trim-trailing-breaks = (
  transform: (tokens, _) => {
    let tokens = tokens
    while tokens.len() > 0 and tokens.last().type in ("newline", "parbreak") {
      let _ = tokens.pop()
    }
    tokens
  },
)

#let outline-anchors = (
  node-renderers: (
    "basho-outline-anchor": (token, _) => box(
      width: 0pt,
      height: 0pt,
      clip: true,
      heading(level: token.level, outlined: true, bookmarked: true, token.body),
    ),
  ),
)

#let render-column(tokens, config) = {
  // Hook tokens have already been transformed, classified, and justified by
  // Basho. Replay their renderers without applying those stages a second time.
  let replay = config
  replay.layout.hooks = ()
  replay.rendering = config.rendering.map(module => {
    let module = module
    let _ = module.remove("transform", default: none)
    module
  }) + (outline-anchors,)
  replay.tcy = config.tcy.map(module => module + (filter: (tokens, _) => tokens))
  let body = tokens.map(token => {
    let token = token
    token.insert("tate-column-replay", true)
    // tate-inline omits ordinary heading anchors. A custom renderer keeps
    // their outline and TOC entries at the final displayed page locations.
    if token.type == "heading-anchor" { token.type = "basho-outline-anchor" }
    metadata(token)
  })
  let column = basho.tate-inline(body, config: replay)
  let gutter = if tokens.any(token => token.at("heading", default: none) == 1) {
    config.layout.at("title-gap", default: 2em)
  } else { 0pt }
  // Scope glyph centering inside a fixed-width column. The row containing
  // these columns must retain its right alignment, even on short pages.
  box(inset: (left: gutter), box(width: measure(column).width)[
    #set align(center)
    #column
  ])
}

// Basho owns tokenization, kinsoku, and page splitting. The hook records each
// row and places the rows of the requested source page on the current page.
#let page-order-hook(owner, size, reverse: true, reverse-numbering: false, render: none) = {
  (cols, font, gap, config) => context {
    let loc = here()
    let markers = query(<tate-row>).filter(marker => marker.value.owner == owner)
    let row-gap = measure(v(config.layout.column-gap)).height
    let height = (
      size.height - (config.layout.columns - 1) * row-gap
    ) / config.layout.columns
    let config = config + (usable-height: height,)
    let row = block(width: size.width, height: height, breakable: false,
      if render != none {
        render(cols, font, gap, config)
      } else {
        align(right + top, stack(
          dir: rtl,
          spacing: gap,
          ..cols.map(col => render-column(col, config)),
        ))
      },
    )
    let pages = ()
    for marker in markers {
      let page = marker.location().position().page
      if pages.len() == 0 or pages.last().page != page {
        pages.push((page: page, rows: (marker.value,)))
      } else {
        let current = pages.pop()
        current.rows.push(marker.value)
        pages.push(current)
      }
    }
    let own = pages.position(page => page.page == loc.position().page)
    let first-row = own != none and pages.at(own).rows.first().loc == loc
    if first-row and reverse-numbering {
      let start = counter(page).at(owner).first()
      counter(page).update(start + pages.len() - 1 - own)
    }
    [#metadata((owner: owner, loc: loc, body: row)) <tate-row>]

    if first-row {
      let source = if reverse { pages.len() - 1 - own } else { own }
      place(top + left)[
        #stack(
          dir: ttb,
          spacing: config.layout.column-gap,
          ..pages.at(source).rows.map(row => row.body),
        )
      ]
    }
    // Fixed placeholders prevent Typst from splitting a Basho page again.
    block(width: size.width, height: height, breakable: false)
  }
}

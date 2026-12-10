#import "@preview/basho:0.1.0" as basho
#import "@preview/basho:0.1.0": ruby, tcy, vert, turn, vblock, hblock, tate-inline
#import "tate-modules.typ": heading-style, trim-trailing-breaks, page-order-hook
#import "header.typ": chapter-mark

// Keep the published Basho package intact; compose its public config modules.
#let tate(body, title: none, author: none, reverse: true, reverse-numbering: auto, config: (:)) = {
  let story = []
  if title != none {
    story += heading(level: 1, numbering: none, title)
  }
  if author not in (none, [], "") {
    if title != none {
      story += metadata((type: "basho-author-start"))
    }
    story += [#author] + parbreak()
  }
  story += body
  if story in ([], "") { return [] }
  let reverse-numbering = if reverse-numbering == auto { reverse } else { reverse-numbering }

  pagebreak(weak: true)
  context {
    let owner = here()
    set par(first-line-indent: 0pt, spacing: 0pt)
    set block(above: 0pt, below: 0pt)
    // Hidden native headings retain their semantics without chapter breaks.
    show heading: it => {
      if it.level == 1 { [#metadata(none) <chapter-start>] }
      it.body
    }

    layout(size => context {
      // The visible title can be on the last physical page after reversal．
      if title != none { chapter-mark(title) }
      let layout-config = config.at("layout", default: (:))
      let hooks = layout-config.at("hooks", default: ())
      let hook = page-order-hook(
        owner, size,
        reverse: reverse,
        reverse-numbering: reverse-numbering,
        render: if hooks.len() > 0 { hooks.last() } else { none },
      )
      let rendering = config.at("rendering", default: basho.default-opts.rendering)
      basho.tate(story, config: config + (
        layout: layout-config + (hooks: (hook,)),
        rendering: rendering + (heading-style, trim-trailing-breaks),
      ))
    })

    if reverse-numbering {
      let pages = query(<tate-row>)
        .filter(marker => marker.value.owner == owner)
        .map(marker => marker.location().position().page)
        .dedup()
      if pages.len() > 0 {
        // Restore the ascending page counter between this section and the next．
        pagebreak(weak: true)
        counter(page).update(counter(page).at(owner).first() + pages.len())
      }
    }
  }
  pagebreak(weak: true)
}

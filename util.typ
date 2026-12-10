#let to_string(it) = {
  if type(it) == str {
    it
  } else if type(it) != content {
    str(it)
  } else if it.has("text") {
    it.text
  } else if it.has("children") {
    it.children.map(to_string).join()
  } else if it.has("body") {
    to_string(it.body)
  } else if it == [ ] {
    " "
  }
}

#let inline-title(body) = {
  if repr(body.func()) != "sequence" { return body }
  let children = body.children
  for (i, child) in children.enumerate() {
    if repr(child.func()) == "space" {
      let before-break = i > 0 and children.at(i - 1).func() in (linebreak, parbreak)
      let after-break = i + 1 < children.len() and children.at(i + 1).func() in (linebreak, parbreak)
      if before-break or after-break { continue }
    }
    child
  }
}

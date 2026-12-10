#import "/theme.typ": BODY_FONT

#let speaker(author, suffix: [：]) = {
  text(font: BODY_FONT, weight: "medium")[#author#suffix]
}

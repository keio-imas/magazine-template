#import "@preview/codly:2.0.0" as codly
#import "@preview/codly-languages:0.1.10": *

#import "components/template.typ": *
#import "components/part.typ": part

#show: codly.lang-set_(languages: codly-languages)
#show raw.where(block: true): codly.new

#show: template.with(
  title: [いい感じのタイトル],
  subtitle: [いい感じのサブタイトル],
  author: [いい感じの著者名],
  contact: [\@いい感じの連絡先],
  date: datetime(year: 2026, month: 12, day: 29),
  printer: [いい感じの印刷所],
)

// Sample content
#part([サンプル1], [Sample 1 Subtitle])
#include "/samples/pages/preface.typ"
#include "/samples/pages/contributed_article_code.typ"
#include "/samples/pages/short_story.typ"
#include "/samples/pages/editors_note.typ"
#include "/samples/pages/afterword.typ"

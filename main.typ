#import "@preview/codly:2.0.0" as codly
#import "@preview/codly-languages:0.1.10": *

#import "components/template.typ": *
#import "components/part.typ": part

#show: codly.lang-set_(languages: codly-languages)
#show raw.where(block: true): codly.new

#show: template.with(
  title: [良い感じのタイトル],
  subtitle: [良い感じのサブタイトル],
  author: [良い感じの著者名],
  contact: [\@良い感じの連絡先],
  date: datetime(year: 2026, month: 12, day: 29),
  printer: [良い感じの印刷所],
)

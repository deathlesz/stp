// NOTE: взято и модифицировано из `https://github.com/typst-g7-32/modern-g7-32/tree/76a603340d1bb0f00f85fda8beba3289a32984b7`
// лицензировано под GPL-3.0

#let structural_heading_titles = (
  introduction: [Введение],
  contents: [Содержание],
  conclusion: [Заключение],
  references: [Список использованных источников],
)

#let structural_heading_style = it => {
  align(center)[#upper(it)]
}

#let structural_heading(body) = {
  structural_heading_style(heading(numbering: none)[#body])
}

#let headings(text_size, indent) = body => {
  show heading: set text(size: text_size)
  // п.2.2.2, 2.2.5
  set heading(numbering: "1.1")

  // п.2.2.2
  show heading: it => {
    if it.body not in structural_heading_titles.values() {
      pad(it, left: indent)
    } else {
      it
    }
  }

  // п.2.2.5, 2.2.6
  show heading.where(level: 1): it => {
    pagebreak(weak: true)

    upper(it)
  }

  show heading.where(level: 3): it => {
    text(weight: "regular")[#it]
  }

  set heading(numbering: (..n) => {
    text(weight: "bold")[#numbering("1.1.1", ..n)]
  }, hanging-indent: -indent)

  let structural_heading = structural_heading_titles
    .values()
    .fold(selector, (acc, i) => acc.or(heading.where(body: i, level: 1)))

  show structural_heading: set heading(numbering: none)
  show structural_heading: it => {
    pagebreak(weak: true)

    structural_heading_style(it)
  }

  show heading.where(level: 1): set block(below: 2em, above: 2em)
  show heading.where(level: 2): set block(below: 2em, above: 2em)
  show heading.where(level: 3): set block(below: 0.5em, above: 2em)

  body
}

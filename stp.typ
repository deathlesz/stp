#import "headings.typ": headings

#let stp(
  title,
  author: (),
  date: datetime.today(),
  description: (),
  keywords: (),

  title_fn,

  body
) = {
  let font_size = 14pt // п.2.1.1
  let indent = 1.25cm // п.2.1.1

  set document(
    author: author,
    date: date,
    description: description,
    keywords: keywords,
    title: title,
  )

  // п.2.1.1
  set page(
    paper: "a4",
    margin: (
      top: 20mm,
      bottom: 20mm,
      left: 30mm,
      right: 15mm,
    ),
    // NOTE: по-идее это 1см от низа страницы?
    footer-descent: 100% - 1em - 10mm,
    footer: context {
      if counter(page).get() == (1,) {
        align(center)[Минск #date.display("[year]")]
      } else {
        let start = counter(page).get().first() + 2
        align(right)[#start]
      }
    }
  )

  // п.2.1.1
  set text(
    lang: "ru",
    font: "Times New Roman",
    size: font_size,
    hyphenate: false
  )

  set par(
    // HACK: подобрано чтобы выглядело ~как в MS Word
    spacing: 0.5em,
    leading: 0.5em,
  )

  block(width: 100%, title_fn(), breakable: false)
  pagebreak(weak: true)

  // п.2.2.7
  set outline(depth: 2, title: [СОДЕРЖАНИЕ])
  show outline: it => {
    show heading: it => {
      set block(below: 2em)

      align(center)[#it]
    }

    it
  }

  outline()

  set par(
    justify: true,
    first-line-indent: (
      amount: indent,
      all: true
    ),
    // HACK: подобрано чтобы выглядело ~как в MS Word
    spacing: 0.5em,
    leading: 0.5em,
  )

  // п.2.5.3
  show image: set align(center)

  // п.2.5.5
  show figure.where(kind: image): set figure(supplement: [Рисунок])
  set figure.caption(separator: [ -- ])
  // п.2.4.6
  set math.equation(numbering: "(1)")

  // п.2.6.2
  show figure.where(kind: table): it => {
    set block(breakable: true)
    set figure.caption(position: top)

    it
  }
  show figure.caption.where(kind: table): set align(left)
  show table.cell: set align(left)

  // п.2.3.13 (2019)
  show raw: set text(font: "Courier New", size: 12pt, hyphenate: false)

  // п.2.3.7
  set enum(indent: indent, numbering: "1 ")
  show enum: it => {
    // HACK: мега-костыль, чтобы сделать отступ от края страницы
    // в 2 раза больше чем у 1 уровня
    // 
    // п.2.3.8
    set enum(
      indent: -1.3em + indent,
      numbering: "1)"
    )

    it
  }

  // п.2.3.5
  set list(indent: indent, marker: [--])
  show list: it => {
    // TODO: отступ?
    //
    // п.2.3.8
    set enum(
      indent: -1.3em + indent,
      numbering: "1)"
    )

    it
  }

  show: headings(font_size, indent)

  body
}


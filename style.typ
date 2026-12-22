#import "theme.typ": body-fonts, display-fonts, mono-fonts, palette, radius
#import "components.typ": chapter-counter, part-counter, two-digit

#let _running-header() = context {
  let here-page = here().page()
  let chapters = query(heading.where(level: 2))
  let seen = chapters.filter(item => item.location().page() <= here-page)

  if seen.len() > 0 {
    let current = seen.last()
    if current.location().page() != here-page {
      grid(
        columns: (auto, 1fr),
        gutter: 8pt,
        align: (left, right),
        text(
          font: display-fonts,
          size: 7.1pt,
          weight: "bold",
          tracking: 0.08em,
          fill: palette.accent-dark,
        )[CAP. #two-digit(seen.len())],
        text(
          font: body-fonts,
          size: 7.7pt,
          fill: palette.muted,
        )[#current.body],
      )
    }
  }
}

#let _running-footer() = context {
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(
      font: body-fonts,
      size: 7.2pt,
      fill: palette.muted,
    )[Da mesada ao milhão · edição revista],
    text(
      font: display-fonts,
      size: 7.7pt,
      weight: "bold",
      fill: palette.ink,
    )[#counter(page).display()],
  )
}

#let _cover(
  title,
  subtitle,
  author,
  edition,
) = {
  set page(
    width: 176mm,
    height: 250mm,
    margin: 0pt,
    fill: palette.paper,
    header: none,
    footer: none,
  )

  block(width: 100%, height: 250mm, clip: true)[
    #image("assets/cover.jpg", width: 100%, height: 250mm, fit: "cover")
  ]
  pagebreak()
}

#let _front-matter(verified, disclaimer) = {
  set page(
    width: 176mm,
    height: 250mm,
    margin: (top: 20mm, bottom: 20mm, left: 18mm, right: 18mm),
    fill: palette.paper,
    header: none,
    footer: none,
  )

  set par(justify: false)
  grid(
    columns: (1fr, 1fr),
    gutter: 12mm,
    [
      #text(
        font: display-fonts,
        size: 8pt,
        weight: "bold",
        tracking: 0.1em,
        fill: palette.accent-dark,
      )[SOBRE ESTA EDIÇÃO]
      #v(8mm)
      #text(font: display-fonts, size: 20pt, weight: "bold", fill: palette.ink)[
        Informação útil, com data e fonte
      ]
      #v(5mm)
      #set text(size: 9.5pt)
      #set par(leading: 0.65em, spacing: 0.72em)
      Este guia dirige-se a quem gere dinheiro em Portugal. Explica decisões comuns sem indicar produtos ou entidades comerciais.

      As regras fiscais, os apoios, as taxas e os prazos mudam. A data abaixo indica quando as fontes foram revistas. Confirma sempre a página oficial antes de decidir.

      #v(7mm)
      #line(length: 18mm, stroke: 1.2pt + palette.accent)
      #v(4pt)
      #text(
        font: display-fonts,
        size: 7.3pt,
        weight: "bold",
        tracking: 0.07em,
        fill: palette.accent-dark,
      )[FONTES VERIFICADAS]
      #v(3pt)
      #text(size: 9.5pt, weight: "bold", fill: palette.ink)[#verified]
    ],
    [
      #text(
        font: display-fonts,
        size: 8pt,
        weight: "bold",
        tracking: 0.1em,
        fill: palette.accent-dark,
      )[COMO LER]
      #v(8mm)
      #for item in (
        (
          label: "FAZ AGORA",
          color: palette.accent,
          body: "Uma ação curta para aplicar o tema.",
        ),
        (
          label: "EXEMPLO",
          color: palette.violet,
          body: "Números fictícios para mostrar uma conta.",
        ),
        (
          label: "ATENÇÃO",
          color: palette.amber,
          body: "Uma regra, exceção ou dado que pede cuidado.",
        ),
        (
          label: "RISCO",
          color: palette.red,
          body: "Uma perda possível ou um erro difícil de corrigir.",
        ),
      ) {
        text(
          font: display-fonts,
          size: 6.9pt,
          weight: "bold",
          tracking: 0.05em,
          fill: item.color,
        )[#item.label]
        v(2pt)
        text(size: 8.7pt, fill: palette.text)[#item.body]
        v(9pt)
      }

      #v(8mm)
      #text(
        font: display-fonts,
        size: 8pt,
        weight: "bold",
        tracking: 0.1em,
        fill: palette.accent-dark,
      )[AVISO]
      #v(4mm)
      #set text(size: 8.8pt, fill: palette.muted)
      #set par(leading: 0.62em, spacing: 0.65em)
      #disclaimer
    ],
  )
  pagebreak()
}

#let _contents(depth) = {
  set page(
    width: 176mm,
    height: 250mm,
    margin: (top: 18mm, bottom: 18mm, left: 18mm, right: 18mm),
    fill: palette.paper,
    header: none,
    footer: none,
  )

  text(
    font: display-fonts,
    size: 8pt,
    weight: "bold",
    tracking: 0.11em,
    fill: palette.accent-dark,
  )[NAVEGAÇÃO]
  v(4mm)
  text(font: display-fonts, size: 28pt, weight: "bold", fill: palette.ink)[Índice]
  v(10mm)

  show outline.entry.where(level: 1): it => block(above: 11pt, below: 5pt)[
    #text(
      font: display-fonts,
      size: 10pt,
      weight: "bold",
      fill: palette.accent-dark,
    )[#it]
  ]
  show outline.entry.where(level: 2): it => block(above: 3pt, below: 3pt)[
    #text(font: body-fonts, size: 9.2pt, weight: "bold", fill: palette.ink)[#it]
  ]
  show outline.entry.where(level: 3): it => block(above: 1pt, below: 2pt)[
    #text(font: body-fonts, size: 8.1pt, fill: palette.muted)[#it]
  ]

  outline(title: none, depth: depth, indent: 1.5em)
  pagebreak()
}

#let template(
  title: [Da mesada ao milhão],
  subtitle: [Um guia prático de finanças pessoais em Portugal],
  author: [Rodrigo Dias],
  edition: [Edição revista · julho de 2026],
  verified: [30 de julho de 2026],
  show-toc: true,
  toc-depth: 3,
  disclaimer: [
    Este livro tem fins educativos. Não substitui aconselhamento financeiro, fiscal, jurídico ou de seguros adaptado ao teu caso. Os exemplos são fictícios e não prometem resultados.
  ],
  body,
) = {
  set document(
    title: "Da mesada ao milhão: Guia prático de finanças pessoais",
    author: ("Rodrigo Dias",),
    keywords: (
      "finanças pessoais",
      "Portugal",
      "orçamento",
      "poupança",
      "investimento",
    ),
  )

  set text(
    font: body-fonts,
    size: 10.2pt,
    lang: "pt",
    region: "PT",
    fill: palette.text,
  )
  set par(
    justify: false,
    leading: 0.58em,
    spacing: 6.5pt,
    hanging-indent: 0pt,
  )
  set list(
    indent: 12pt,
    body-indent: 5pt,
    spacing: 3.5pt,
    marker: [#text(fill: palette.accent)[•]],
  )
  set enum(
    indent: 13pt,
    body-indent: 5pt,
    spacing: 3.5pt,
    numbering: "1.",
  )
  set heading(numbering: none)
  set figure(gap: 6pt)
  set figure.caption(separator: [ · ])
  set footnote.entry(gap: 5pt)

  show link: set text(fill: palette.accent-dark)
  show raw: set text(font: mono-fonts, size: 8.2pt, fill: palette.ink)
  show figure.caption: set text(size: 7.6pt, fill: palette.muted)
  show footnote.entry: set text(size: 7.6pt, fill: palette.muted)

  show heading.where(level: 1): it => block(below: 0pt)[
    #set par(leading: 0.42em)
    #text(
      font: display-fonts,
      size: 34pt,
      weight: "bold",
      fill: palette.ink,
    )[#it.body]
  ]

  show heading.where(level: 2): it => block(above: 0pt, below: 14pt)[
    #set par(leading: 0.38em)
    #context {
      text(
        font: display-fonts,
        size: 7.6pt,
        weight: "bold",
        tracking: 0.11em,
        fill: palette.accent-dark,
      )[CAPÍTULO #two-digit(chapter-counter.get().first())]
    }
    #v(7pt)
    #text(
      font: display-fonts,
      size: 28pt,
      weight: "bold",
      fill: palette.ink,
    )[#it.body]
  ]

  show heading.where(level: 3): it => block(above: 24pt, below: 10pt)[
    #text(
      font: display-fonts,
      size: 14.5pt,
      weight: "bold",
      fill: palette.ink,
    )[#it.body]
  ]

  show heading.where(level: 4): it => block(above: 18pt, below: 8pt)[
    #text(
      font: display-fonts,
      size: 10.5pt,
      weight: "bold",
      fill: palette.accent-dark,
    )[#it.body]
  ]

  _cover(title, subtitle, author, edition)
  _front-matter(verified, disclaimer)
  if show-toc {
    _contents(toc-depth)
  }

  set page(
    width: 176mm,
    height: 250mm,
    binding: left,
    margin: (
      top: 20mm,
      bottom: 21mm,
      inside: 23mm,
      outside: 19mm,
    ),
    fill: palette.paper,
    header: _running-header(),
    header-ascent: 9pt,
    footer: _running-footer(),
    footer-descent: 10pt,
    numbering: "1",
  )
  counter(page).update(1)

  body
}

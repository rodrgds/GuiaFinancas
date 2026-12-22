#import "theme.typ": *
#import "components.typ": section-no, two

#let current-chapter() = {
  let seen = query(selector(<chapter-start>).before(here()))
  let on-page = query(<chapter-start>).filter(m => m.location().page() == here().page())
  if on-page.len() > 0 { (on-page.first().value.title, true) } else if seen.len() > 0 { (seen.last().value.title, false) } else { (none, false) }
}

#let folio() = text(size: 8.6pt, counter(page).display())

#let running-header = context {
  let (name, opens) = current-chapter()
  if name != none and not opens {
    tracked(name)
    h(1fr)
    tracked("Rodrigo Dias", tracking: 0.16em)
    h(9pt)
    folio()
  }
}
#let running-footer = context {
  let (_, opens) = current-chapter()
  if opens { align(right, { tracked("Rodrigo Dias", tracking: 0.16em); h(9pt); folio() }) }
}

#let book(body) = {
  set document(
    title: "Da mesada ao milhão",
    author: "Rodrigo Dias",
    description: "Um guia prático de finanças pessoais em Portugal",
    keywords: ("finanças pessoais", "Portugal", "orçamento", "poupança", "investimento"),
  )
  set page(
    width: page-width,
    height: page-height,
    margin: (x: margin-x, top: margin-top, bottom: margin-bottom),
    fill: paper,
    columns: 2,
    header: running-header,
    header-ascent: 28pt,
    footer: running-footer,
    footer-descent: 9pt,
    background: {
      // Column rule. Full-width blocks paint paper over it.
      place(top + center, dy: margin-top, line(angle: 90deg, length: page-height - margin-top - margin-bottom, stroke: hair))
    },
  )
  set columns(gutter: gutter)
  set text(font: serif, size: body-size, lang: "pt", region: "PT", fill: ink, overhang: false)
  set par(justify: true, leading: leading, spacing: par-gap)
  set list(marker: text(fill: green, "–"), indent: 0pt, body-indent: 7pt, spacing: 10pt)
  // Amounts never break across lines: "1 580 €" keeps thin fixed spaces.
  show regex("[−+]?\\d{1,3}(?: \\d{3})*(?: ?[€%])?"): it => {
    if it.text.contains(" ") { it.text.replace(" ", "\u{202f}") } else { it }
  }
  show cite: set text(fill: green)

  show heading.where(level: 2): it => {
    section-no.step()
    block(above: 29pt, below: 14pt, breakable: false, sticky: true, {
      set text(size: 15.8pt, weight: "regular", hyphenate: false)
      set par(justify: false, leading: 5.5pt)
      text(style: "italic", fill: green, context two(section-no.get().first()))
      h(6pt)
      smallcaps(it.body)
    })
  }
  show heading.where(level: 3): it => block(above: 17pt, below: 11pt, sticky: true, text(
    size: 11.4pt,
    weight: "bold",
    style: "italic",
    it.body,
  ))
  body
}

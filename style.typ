#let base-fonts = (
  "Inter",
  "Arial",
  "Liberation Sans",
  "TeX Gyre Heros",
  "DejaVu Sans",
)

#let _heading-color = rgb("#202124")
#let _text-color = rgb("#2d2d2d")

#let template(
  cover: "assets/cover.jpg",
  show-toc: true,
  toc-depth: 3,
  body,
) = {
  set page(
    paper: "a4",
    margin: (top: 18mm, bottom: 18mm, left: 18mm, right: 18mm),
  )

  set text(
    font: base-fonts,
    size: 11.2pt,
    fill: _text-color,
    lang: "pt",
  )

  set par(
    justify: false,
    leading: 0.95em,
  )

  set heading(numbering: none)

  show heading.where(level: 1): it => {
    set block(above: 0pt, below: 12pt)
    set text(font: base-fonts, size: 22pt, weight: "bold", fill: _heading-color)
    it
  }

  show heading.where(level: 2): it => {
    set block(above: 18pt, below: 8pt)
    set text(font: base-fonts, size: 16pt, weight: "bold", fill: _heading-color)
    it
  }

  show heading.where(level: 3): it => {
    set block(above: 12pt, below: 6pt)
    set text(font: base-fonts, size: 13.2pt, weight: "semibold", fill: _heading-color)
    it
  }

  show heading.where(level: 4): it => {
    set block(above: 8pt, below: 5pt)
    set text(font: base-fonts, size: 11.8pt, weight: "semibold", fill: rgb("#2b2b2b"))
    it
  }

  show list.item: set block(below: 7pt)
  show enum.item: set block(below: 7pt)

  set page(margin: 0pt, header: none, footer: none)
  place(
    float: true,
    top + left,
    scope: "parent",
    image(cover, width: 210mm, height: 297mm),
  )
  pagebreak()

  if show-toc {
    set page(
      margin: (top: 22mm, bottom: 20mm, left: 22mm, right: 22mm),
      header: none,
      footer: none,
    )

    align(center, text(font: base-fonts, weight: "bold", size: 36pt, fill: _heading-color)[Indice])
    v(12mm)

    show outline.entry.where(level: 1): it => {
      set block(above: 3pt, below: 10pt)
      set text(font: base-fonts, size: 13pt, weight: "regular", fill: rgb("#2c2c2c"))
      it
    }

    show outline.entry.where(level: 2): it => {
      set block(above: 9pt, below: 5pt)
      set text(font: base-fonts, size: 14.3pt, weight: "bold", fill: rgb("#222222"))
      it
    }

    show outline.entry.where(level: 3): it => {
      set block(above: 3pt, below: 3pt)
      set text(font: base-fonts, size: 12.4pt, weight: "regular", fill: rgb("#343434"))
      it
    }

    set par(justify: false, leading: 1.25em)
    outline(title: none, depth: toc-depth, indent: auto)
    pagebreak()
  }

  set page(
    margin: (top: 18mm, bottom: 18mm, left: 18mm, right: 18mm),
    header: none,
    footer: context {
      align(center, text(size: 9pt, fill: luma(110))[#counter(page).get()])
    },
  )

  counter(page).update(1)

  [#body]
}

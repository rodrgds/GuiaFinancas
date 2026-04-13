#let aside(title, body) = {
  block(
    breakable: true,
    fill: rgb("#f5f7fa"),
    stroke: (left: 2pt + rgb("#52606d")),
    radius: 4pt,
    inset: (x: 10pt, y: 8pt),
    above: 10pt,
    below: 10pt,
  )[
    #text(size: 10pt, weight: "bold", fill: rgb("#364152"))[#title]
    #v(3pt)
    #body
  ]
}

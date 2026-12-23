#import "../draw.typ": *

// 2 080 and 820 euros net, 1 600 euros of shared costs: what each one has left.
#let dividir = pares((
  ([Sobra à Marta], 1280, 932, [1 280 €], [932 €]),
  ([Sobra ao Rui], 20, 368, [20 €], [368 €]),
), lw: 84pt, nomes: ([a meias], [à proporção]))

// 120 000 euros, a partner and one child.
#let heranca = canvas(166pt, {
  let base = 126pt
  let w = (column-width - 40pt) / 3
  let cols = (
    ([Casados], ((60, [filha\ 60 000 €], none, ink), (60, [cônjuge\ 60 000 €], hatch, green))),
    ([União de facto,\ sem testamento], ((120, [filha\ 120 000 €], none, ink),)),
    ([União de facto,\ com testamento], ((60, [filha\ 60 000 €], none, ink), (60, [parceiro\ 60 000 €], hatch, green))),
  )
  for (i, (name, parts)) in cols.enumerate() {
    let x = i * (w + 20pt)
    let y = base
    for (v, l, f, c) in parts {
      bx(x, y - v * 1pt, w, v * 1pt, fill: f)
      lbl(x + w / 2, y - v * 0.5pt, if f == none { l } else { box(fill: paper, outset: 1.8pt, l) }, fill: c, size: 8.9pt)
      y -= v * 1pt
    }
    lbl(x + w / 2, base + 6pt, name, at: center + top, size: 9pt)
  }
  lbl(w + 20pt + w / 2, base - 124pt, [parceiro: 0 €], at: center + bottom, fill: red)
  ln((0pt, base), (column-width, base), stroke: 0.8pt + ink)
}, )

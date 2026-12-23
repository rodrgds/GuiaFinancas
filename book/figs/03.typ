#import "../draw.typ": *

// From 2 700 euros, twelve transfers of 120.
#let ines-escada = canvas(176pt, {
  let x0 = 38pt
  let base = 144pt
  let k = 128pt / 4200
  let w = (column-width - x0 - 2pt) / 13
  for i in range(13) {
    let v = 2700 + 120 * i
    bx(x0 + i * w, base - 2700 * k, w, 2700 * k, stroke: thin)
    if i > 0 { bx(x0 + i * w, base - v * k, w, (v - 2700) * k, fill: hatch, stroke: thin) }
  }
  ln((x0 - 3pt, base - 4100 * k), (column-width, base - 4100 * k), stroke: green-dash)
  for (v, c) in ((0, ink), (2700, ink), (4100, green)) { lbl(x0 - 6pt, base - v * k, num(v), at: right + horizon, fill: c) }
  for i in (0, 3, 6, 9, 12) { lbl(x0 + (i + 0.5) * w, base + 5pt, str(i), at: center + top) }
  lbl(x0 + 4.6 * w, base - 4100 * k + 8pt, [Alvo: quatro meses], at: center + top, fill: green)
  lbl(x0 + 6.5 * w, base + 19pt, [Meses a transferir 120 €], at: center + top)
})

// What 4 000 euros earn in a year, after the 28% tax.
#let rende = barras((
  ([Conta à ordem], 0, none, [0 €]),
  ([Depósito a prazo], 57.6, none, [58 €]),
  ([Cert. de Aforro], 72, hatch, [72 €]),
), lw: 92pt)

// The 100 000 euro guarantee counts per person and per bank.
#let garantia = canvas(150pt, {
  let base = 132pt
  let k = 112pt / 150
  let x0 = 46pt
  let bw = 42pt
  let at-x = (x0 + 16pt, x0 + 98pt, x0 + 98pt + bw)
  bx(at-x.at(0), base - 100 * k, bw, 100 * k)
  bx(at-x.at(0), base - 150 * k, bw, 50 * k, fill: hatch-red)
  lbl(at-x.at(0) + bw / 2, base - 50 * k, [100 000])
  lbl(at-x.at(0) + bw + 5pt, base - 125 * k, [50 000\ de fora], at: left + horizon, fill: red)
  for i in (1, 2) {
    bx(at-x.at(i), base - 75 * k, bw, 75 * k)
    lbl(at-x.at(i) + bw / 2, base - 37 * k, [75 000])
  }
  ln((x0, base), (column-width, base), stroke: 0.8pt + ink)
  ln((x0, base - 100 * k), (column-width, base - 100 * k), stroke: red-dash)
  lbl(x0 - 4pt, base - 100 * k, [100 000 €], at: right + horizon, fill: red)
  lbl(at-x.at(0) + bw / 2, base + 5pt, [Um banco], at: center + top)
  lbl(at-x.at(2), base + 5pt, [Dois bancos], at: center + top)
  lbl(at-x.at(2), base - 108 * k, [tudo garantido], at: center + bottom)
})

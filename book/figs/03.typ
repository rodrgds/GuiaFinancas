#import "../draw.typ": *

// One question separates the budget from the emergency fund.
#let conhecida-ou-imprevista = canvas(134pt, {
  let w = column-width
  bx(w / 2 - 70pt, 2pt, 140pt, 26pt)
  lbl(w / 2, 15pt, [Já sabes que vai acontecer?])
  arr((w / 2 - 40pt, 28pt), (54pt, 62pt))
  arr((w / 2 + 40pt, 28pt), (w - 54pt, 62pt), stroke: 0.8pt + green)
  lbl(w / 2 - 66pt, 42pt, [sim], at: right + horizon)
  lbl(w / 2 + 66pt, 42pt, [não], at: left + horizon, fill: green)
  bx(2pt, 63pt, 104pt, 66pt)
  lbl(54pt, 96pt, [*Orçamento*\ seguro, IUC,\ propinas, revisão])
  bx(w - 106pt, 63pt, 104pt, 66pt, fill: hatch)
  bx(w - 98pt, 71pt, 88pt, 50pt, fill: paper, stroke: none)
  lbl(w - 54pt, 96pt, [*Reserva*\ avaria, urgência,\ desemprego], fill: green)
})

// Fifteen transfers of 230 euros.
#let ines-escada = canvas(176pt, {
  let x0 = 38pt
  let base = 144pt
  let k = 128pt / 4600
  let w = (column-width - x0 - 2pt) / 16
  for i in range(16) {
    let v = 1150 + 230 * i
    bx(x0 + i * w, base - 1150 * k, w, 1150 * k, stroke: thin)
    if i > 0 { bx(x0 + i * w, base - v * k, w, (v - 1150) * k, fill: hatch, stroke: thin) }
  }
  ln((x0 - 3pt, base - 4600 * k), (column-width, base - 4600 * k), stroke: green-dash)
  for (v, c) in ((0, ink), (1150, ink), (4600, green)) { lbl(x0 - 6pt, base - v * k, num(v), at: right + horizon, fill: c) }
  for i in (0, 5, 10, 15) { lbl(x0 + (i + 0.5) * w, base + 5pt, str(i), at: center + top) }
  lbl(x0 + 6.2 * w, base - 4600 * k - 5pt + 26pt, [Alvo: quatro meses de despesas], at: center + top, fill: green)
  lbl(x0 + 8 * w, base + 19pt, [Meses a transferir 230 €], at: center + top)
})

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

#import "../draw.typ": *

// A year of account fees, stamp duty included. Price lists of December 2026.
#let comissoes = barras((
  ([Conta com pacote], 99.84, hatch-red, [100 €]),
  ([Conta base], 66.14, hatch-red, [66 €]),
  ([Serviços mínimos], 4.24, hatch, [4 €]),
  ([Conta digital], 0, hatch, [0 €]),
), lw: 96pt)

// Which way out, by what you want to keep.
#let que-conta = canvas(188pt, {
  let w = column-width
  bx(w / 2 - 78pt, 2pt, 156pt, 26pt)
  lbl(w / 2, 15pt, [Tens uma só conta à ordem?])
  arr((w / 2 - 44pt, 28pt), (56pt, 58pt), stroke: 0.8pt + green)
  arr((w / 2 + 44pt, 28pt), (w - 58pt, 58pt))
  lbl(w / 2 - 66pt, 40pt, [sim], at: right + horizon, fill: green)
  lbl(w / 2 + 66pt, 40pt, [não], at: left + horizon)
  bx(2pt, 59pt, 108pt, 44pt, fill: hatch)
  bx(8pt, 64pt, 96pt, 34pt, fill: paper, stroke: none)
  lbl(56pt, 81pt, [*Serviços mínimos*\ mesmo banco e IBAN], fill: green, size: 8.8pt)
  bx(w - 114pt, 59pt, 112pt, 44pt)
  lbl(w - 58pt, 81pt, [Precisas de balcão\ ou de notas?])
  arr((w - 88pt, 103pt), (w - 164pt, 136pt))
  arr((w - 34pt, 103pt), (w - 50pt, 136pt), stroke: 0.8pt + green)
  lbl(w - 134pt, 113pt, [sim], at: right + horizon)
  lbl(w - 36pt, 118pt, [não], at: left + horizon, fill: green)
  bx(2pt, 137pt, 130pt, 46pt)
  lbl(67pt, 160pt, [*Junta tudo numa conta*\ e pede serviços mínimos], size: 8.8pt)
  bx(w - 98pt, 137pt, 96pt, 46pt, fill: hatch)
  bx(w - 92pt, 142pt, 84pt, 36pt, fill: paper, stroke: none)
  lbl(w - 50pt, 160pt, [*Conta digital*\ a 0 € por ano], fill: green, size: 8.8pt)
})

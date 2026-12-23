#import "../draw.typ": *

// A 220 000 euro home in 2027, 90% financed. Costs on top of the down payment.
#let custos-compra = colunas((
  ([Regra geral\ 9 230 €], ((880, [custos do banco], none, ink), (1888, [selo do crédito, registos], none, ink), (1760, [selo da compra 1 760 €], hatch-red, red), (4701.5, [IMT\ 4 702 €], hatch-red, red))),
  ([Até aos 35 anos\ 2 318 €], ((880, [custos do banco], none, ink), (1438, [selo do crédito, registos], none, ink))),
), height: 150pt, gap: 16pt, pad-x: 4pt)

// Net worth of buying minus renting and investing the difference, year by year.
// 220 000 euro home, 3.8% loan over 35 years, home +2% a year, rent 850 euros +2.5% a year, investments 4% a year.
#let comprar-ou-arrendar = canvas(196pt, {
  let jovem = (-13369, -10618, -7578, -4600, -1316, 2293, 6244, 10557, 15251, 20348, 25869, 31837)
  let normal = (-20557, -18093, -15352, -12686, -9725, -6452, -2851, 1098, 5414, 10117, 15229, 20772)
  let (x1, x2, y1, y2) = (44pt, column-width - 8pt, 10pt, 168pt)
  let X(a) = x1 + (x2 - x1) * (a - 1) / 11
  let Y(v) = y2 - (y2 - y1) * (v + 25000) / 60000
  y-axis(x1, y1, y2, ys: ((Y(-20000), [−20 mil]), (Y(0), [0]), (Y(20000), [+20 mil])))
  ln((x1, Y(0)), (x2, Y(0)), stroke: 0.8pt + ink)
  for a in (1, 3, 6, 8, 10, 12) {
    ln((X(a), Y(0) - 2pt), (X(a), Y(0) + 2pt), stroke: 0.8pt + ink)
  }
  for a in (1, 3, 6, 8, 10, 12) { lbl(X(a), y2 + 3pt, str(a), at: center + top) }
  lbl((x1 + x2) / 2, y2 + 15pt, [anos na casa], at: center + top)
  poly(normal.enumerate().map(((i, v)) => (X(i + 1), Y(v))), stroke: dash)
  poly(jovem.enumerate().map(((i, v)) => (X(i + 1), Y(v))), stroke: green-line)
  dot(X(5.4), Y(0)); dot(X(7.7), Y(0), fill: ink)
  lbl(x1 + 8pt, y1 + 6pt, [comprar ganha], at: left + horizon, fill: green)
  lbl(x2, y2 - 8pt, [arrendar ganha], at: right + horizon, fill: ink)
  lbl(X(8.2), Y(24500), [até aos\ 35 anos], at: center + horizon, fill: green)
  lbl(X(10.4), Y(3500), [regra geral], at: left + horizon)
})

#import "../draw.typ": *

// The income tax year, from January to August.
#let calendario-irs = canvas(142pt, {
  let x0 = 6pt
  let y = 64pt
  let m = (column-width - 12pt) / 8
  ln((x0, y), (x0 + 8 * m, y), stroke: 1pt + ink)
  for (i, n) in ("Jan", "Fev", "Mar", "Abr", "Mai", "Jun", "Jul", "Ago").enumerate() {
    ln((x0 + i * m, y - 3pt), (x0 + i * m, y + 3pt), stroke: 0.8pt + ink)
    lbl(x0 + (i + 0.5) * m, y + 13pt, n)
  }
  ln((x0 + 8 * m, y - 3pt), (x0 + 8 * m, y + 3pt), stroke: 0.8pt + ink)
  bx(x0 + 3 * m, y - 9pt, 3 * m, 18pt, fill: hatch)
  lbl(x0 + 4.5 * m, y - 15pt, [entregas a declaração\ 1 de abril a 30 de junho], at: center + bottom, fill: green)
  let mark(at-m, body, up: true, a: center) = {
    dot(x0 + at-m * m, y, fill: ink, r: 2.4pt)
    if up {
      ln((x0 + at-m * m, y - 3pt), (x0 + at-m * m, y - 34pt), stroke: thin)
      lbl(x0 + at-m * m, y - 36pt, body, at: a + bottom)
    } else {
      ln((x0 + at-m * m, y + 22pt), (x0 + at-m * m, y + 40pt), stroke: thin)
      lbl(x0 + at-m * m, y + 43pt, body, at: a + top)
    }
  }
  mark(2, [validas\ faturas], up: true)
  mark(3, [reclamas\ deduções], up: false)
  mark(7, [vês a\ conta final], up: false)
  mark(8, [pagas ou\ recebes], up: true, a: right)
})

// 42 000 and 12 880 euros gross. 2026 brackets, no children, 250 euros of general expenses each.
#let junto-separado = barras((
  ([Cada um por si], 8431.50, hatch-red, [8 432 €]),
  ([Os dois juntos], 7359.08, hatch-red, [7 359 €]),
), lw: 86pt)

// The ceiling on deductions by taxable income, 2026.
#let teto = canvas(168pt, {
  let x0 = 38pt
  let base = 134pt
  let x(v) = x0 + v * 1pt * (column-width - x0 - 12pt).pt() / 90000
  let y(v) = base - v * 1pt * 112 / 2700
  area(((x(8342), y(2500)), (x(80000), y(1000)), (x(90000), y(1000)), (x(90000), base), (x(8342), base)), fill: hatch)
  poly(((x(8342), y(2500)), (x(80000), y(1000)), (x(90000), y(1000))), stroke: green-line)
  ln((x(8342), y(2700)), (x(8342), base), stroke: dash)
  dot(x(37380), y(1892.15))
  lbl(x(37380) + 5pt, y(1892) - 4pt, [37 380 €: até 1 892 €], at: left + bottom, fill: green)
  lbl(x(8342) - 3pt, y(1300), [sem\ teto], at: right + horizon, size: 8.8pt)
  y-axis(x0, y(2700), base, ys: ((y(0), [0]), (y(1000), [1 000]), (y(2500), [2 500])))
  x-axis(x0, x(90000), base, xs: ((x(8342), [8 342]), (x(40000), [40 000]), (x(80000), [80 000])), title: [Rendimento coletável por ano])
})

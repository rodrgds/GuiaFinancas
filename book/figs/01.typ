#import "../draw.typ": *

// Marta's month: income at the top, each cost takes a step down.
#let marta-mes = canvas(198pt, {
  let x0 = 34pt
  let base = 168pt
  let k = 150pt / 1580
  let w = 25pt
  let steps = (
    (0, 1580, [Recebe], ink),
    (930, 650, [Casa], red),
    (550, 380, [Comer,\ andar], red),
    (370, 180, [Crédito], red),
    (200, 170, [Lazer], red),
    (120, 80, [Anuais], red),
    (0, 120, [Sobra], ink),
  )
  ln((x0 - 5pt, base), (column-width, base), stroke: 0.8pt + ink)
  let gap = (column-width - x0 - 7 * w) / 6
  for (i, (from, v, name, c)) in steps.enumerate() {
    let x = x0 + i * (w + gap)
    let top-y = base - (from + v) * k
    bx(x, top-y, w, v * k, fill: if c == red { hatch-red } else if i == 6 { green } else { none })
    lbl(x + w / 2, top-y - 3.5pt, num(v), at: center + bottom, fill: c, size: 9pt)
    lbl(x + w / 2, base + 5pt, name, at: center + top, size: 8.8pt)
    if i < 6 {
      let y = if i == 0 { top-y } else { base - from * k }
      ln((x + w, y), (x + w + gap, y), stroke: dash)
    }
  }
  vlbl(10pt, base - 75pt, [Euros no mês])
})

// What she has against what she owes.
#let marta-patrimonio = canvas(102pt, {
  let x0 = 34pt
  let k = (column-width - x0 - 4pt) / 4200
  lbl(x0 - 7pt, 20pt, [Tem], at: right + horizon)
  bx(x0, 8pt, 2700 * k, 24pt)
  lbl(x0 + 1350 * k, 20pt, [2 700 €])
  lbl(x0 - 7pt, 58pt, [Deve], at: right + horizon, fill: red)
  bx(x0, 46pt, 4200 * k, 24pt)
  bx(x0 + 2700 * k, 46pt, 1500 * k, 24pt, fill: hatch-red)
  lbl(x0 + 1350 * k, 58pt, [4 200 €], fill: red)
  ln((x0 + 2700 * k, 2pt), (x0 + 2700 * k, 84pt), stroke: red-dash)
  span-h(x0 + 2700 * k, x0 + 4200 * k, 82pt, stroke: red-thin)
  lbl(x0 + 3450 * k, 88pt, [faltam 1 500 €], at: center + top, fill: red)
})

// Eight equal steps towards the new computer.
#let marta-computador = canvas(112pt, {
  let x0 = 34pt
  let base = 84pt
  let w = (column-width - x0) / 8
  for i in range(8) {
    let h = (i + 1) * 8pt
    bx(x0 + i * w, base - h, w, h)
    bx(x0 + i * w, base - h, w, 8pt, fill: hatch)
    lbl(x0 + (i + 0.5) * w, base + 5pt, str(i + 1), at: center + top)
  }
  ln((x0 - 4pt, base - 64pt), (x0 + 8 * w, base - 64pt), stroke: green-dash)
  lbl(x0 - 7pt, base - 64pt, [480 €], at: right + horizon, fill: green)
  lbl(x0 - 7pt, base, [0], at: right + horizon)
  lbl(x0 + 0.5 * w, base - 13pt, [+60], at: center + bottom, fill: green)
  lbl(x0 + 4 * w, base + 19pt, [Meses a guardar], at: center + top)
})

// Six months later: savings grow by 120 a month, the 8% loan shrinks by its
// 180 instalment, and the two lines cross in the sixth month.
#let marta-seis-meses = canvas(164pt, {
  let x0 = 40pt
  let base = 130pt
  let kx = (column-width - x0 - 10pt) / 6
  let y(v) = base - (v - 2000) * 1pt * 114 / 2400
  let has = range(7).map(m => (x0 + m * kx, y(2700 + 120 * m)))
  let rate = 0.08 / 12
  let owed(m) = 4200 * calc.pow(1 + rate, m) - 180 * (calc.pow(1 + rate, m) - 1) / rate
  let owes = range(7).map(m => (x0 + m * kx, y(owed(m))))
  let cross = (x0 + 5.47 * kx, y(3356))
  area((has.first(), ..has.slice(1, 6), cross, ..owes.slice(0, 6).rev()), fill: hatch-red)
  poly(owes, stroke: red-line)
  poly(has, stroke: green-line)
  dot(..cross, r: 3.2pt)
  lbl(x0 + 1.5 * kx, y(4090), [o que deve], at: left + bottom, fill: red)
  lbl(x0 + 1.5 * kx, y(2780), [o que tem], at: left + top, fill: green)
  lbl(cross.at(0) - 6pt, y(3620), [passa a zero], at: center + bottom, fill: green)
  y-axis(x0, base - 114pt, base, ys: ((y(2000), [2 000]), (y(2700), [2 700]), (y(4200), [4 200])))
  x-axis(x0, x0 + 6 * kx, base, xs: range(7).map(m => (x0 + m * kx, str(m))), title: [Meses])
})

#import "../draw.typ": *

// Each step up can fall further. Heights show order, not measurements.
#let escada-risco = canvas(196pt, {
  let base = 170pt
  let w = column-width / 5
  let names = ([Depósito,\ certificados], [Obrigações], [Fundo\ diversificado], [Ação de uma\ empresa], [Cripto])
  for (i, n) in names.enumerate() {
    let h = 22pt + i * 27pt
    bx(i * w, base - h, w, h, fill: if i == 0 { none } else if i == 1 { hatch-ink } else { hatch-red })
    lbl((i + 0.5) * w, base - h - 4pt, n, at: center + bottom, size: 8.6pt, fill: if i > 1 { red } else { ink })
  }
  arr((0pt, base + 10pt), (column-width, base + 10pt))
  lbl(column-width / 2, base + 15pt, [Quanto podes perder], at: center + top)
})

// Two funds, mostly the same companies.
#let sobreposicao = canvas(148pt, {
  let cy = 72pt
  let (r1, r2) = (64pt, 46pt)
  let (c1, c2) = (82pt, 134pt)
  let ring(cx, r) = range(72).map(i => (cx + r * calc.cos(i * 5deg), cy + r * calc.sin(i * 5deg)))
  // Lens: the part of the small circle inside the big one.
  let d = (c2 - c1).pt()
  let a = (calc.pow(d, 2) + calc.pow(r1.pt(), 2) - calc.pow(r2.pt(), 2)) / (2 * d)
  let t1 = calc.acos(a / r1.pt())
  let t2 = calc.acos((d - a) / r2.pt())
  let n = 24
  let lens = range(n + 1).map(i => { let t = -t1 + 2 * t1 * i / n; (c1 + r1 * calc.cos(t), cy + r1 * calc.sin(t)) })
  lens += range(n + 1).map(i => { let t = 180deg - t2 + 2 * t2 * i / n; (c2 + r2 * calc.cos(t), cy + r2 * calc.sin(t)) })
  area(lens, fill: hatch-red)
  poly(ring(c1, r1) + ((c1 + r1, cy),), stroke: 0.9pt + ink)
  poly(ring(c2, r2) + ((c2 + r2, cy),), stroke: 0.9pt + ink)
  lbl(c1 - 24pt, cy, [Fundo\ mundial])
  lbl(c2 + 29pt, cy, [Fundo\ dos EUA], size: 8.6pt)
  lbl(column-width - 2pt, 128pt, [as mesmas empresas,\ compradas duas vezes], at: right + horizon, fill: red)
  arr((column-width - 88pt, 121pt), (122pt, 92pt), stroke: 0.8pt + red)
})

// 60/40 drifts after shares rise 50%, then goes back.
#let reequilibrar = canvas(188pt, {
  let base = 150pt
  let k = 132pt / 13000
  let w = column-width / 3
  for (i, (s, b, name, ps, pb)) in (
    (6000, 4000, [No início], 60, 40),
    (9000, 4000, [Ações +50%], 69, 31),
    (7800, 5200, [Depois], 60, 40),
  ).enumerate() {
    let x = i * w + 13pt
    let bw = w - 26pt
    bx(x, base - b * k, bw, b * k)
    bx(x, base - (s + b) * k, bw, s * k, fill: hatch)
    lbl(x + bw / 2, base - b * k / 2, [#pb%])
    lbl(x + bw / 2, base - (b + s / 2) * k, box(fill: paper, outset: 2.5pt, [#ps%]), fill: green)
    lbl(x + bw / 2, base - (s + b) * k - 4pt, [#num(s + b) €], at: center + bottom)
    lbl(x + bw / 2, base + 5pt, name, at: center + top)
  }
  arr((2 * w - 9pt, base - 80pt), (2 * w + 9pt, base - 80pt), stroke: 0.8pt + green)
  ln((0pt, base), (column-width, base), stroke: 0.8pt + ink)
  lbl(column-width / 2, base + 20pt, [Vende 1 200 € de ações, compra 1 200 € de obrigações], at: center + top)
})

// Gross rate paid each year. Savings certificates assume the base stays at its 2.5% ceiling.
#let aforro-tesouro = canvas(168pt, {
  let x0 = 34pt
  let base = 130pt
  let w = (column-width - x0 - 4pt) / 10
  let y(v) = base - (v - 2) * 1pt * 112 / 1.7
  let steps(vals) = vals.enumerate().map(((i, v)) => ((x0 + i * w, y(v)), (x0 + (i + 1) * w, y(v)))).join()
  let ca = steps((2.5, 2.75, 2.75, 2.75, 2.75, 3, 3, 3, 3, 3.5))
  let ct = steps((2.35, 2.45, 2.45, 2.65, 2.65, 2.75, 2.75, 2.85, 2.85, 3.35))
  area((..ca, ..ct.rev()), fill: hatch)
  poly(ct, stroke: bold-line)
  poly(ca, stroke: green-line)
  lbl(x0 + 0.3 * w, y(3.08), [Aforro Série F, com prémios], at: left + bottom, fill: green)
  lbl(x0 + 4.4 * w, y(2.6) + 6pt, [Tesouro Série 5], at: left + top)
  y-axis(x0, y(3.6), base, ys: ((y(2), [2%]), (y(2.5), [2,5%]), (y(3), [3%]), (y(3.5), [3,5%])))
  x-axis(x0, x0 + 10 * w, base, xs: range(10).map(i => (x0 + (i + 0.5) * w, str(i + 1))), title: [Ano])
})

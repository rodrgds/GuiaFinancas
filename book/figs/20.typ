#import "../draw.typ": *

// One label, three different products.
#let ppr-formas = canvas(140pt, {
  let w = column-width
  bx(w / 2 - 30pt, 2pt, 60pt, 24pt, fill: none)
  lbl(w / 2, 14pt, [*PPR*])
  let bw = (w - 16pt) / 3
  for (i, (a, b, c)) in (
    ([Seguro], [pode garantir\ o capital], [ASF]),
    ([Fundo de\ pensões], [em regra,\ sobe e desce], [ASF]),
    ([Fundo de\ investimento], [em regra,\ sobe e desce], [CMVM]),
  ).enumerate() {
    let x = i * (bw + 8pt)
    arr((w / 2 + (i - 1) * 18pt, 26pt), (x + bw / 2, 50pt))
    bx(x, 51pt, bw, 64pt)
    lbl(x + bw / 2, 67pt, strong(a), size: 9pt)
    lbl(x + bw / 2, 98pt, b, size: 9pt)
    lbl(x + bw / 2, 121pt, c, at: center + top, fill: green)
  }
})

// 2 000 euros a year for 20 years from age 30, 7% before costs, after tax. PPR taxed at 8%, ETF by holding period.
// The deduction (400 euros until 34, then 350) arrives a year later and goes into the ETF: 13 295 euros in the end.
#let ppr-etf = canvas(168pt, {
  let lw = 74pt
  let k = (column-width - lw - 50pt) / 90374
  for (i, (name, v, d, t)) in (
    ([ETF\ custo 0,2%], 76550, 0, [76 550 €]),
    ([PPR barato\ custo 0,75%], 77079, 13295, [90 374 €]),
    ([PPR médio\ custo 1,5%], 70886, 13295, [84 182 €]),
    ([PPR caro\ custo 2%], 67083, 13295, [80 379 €]),
  ).enumerate() {
    let y = i * 34pt + 18pt
    lbl(lw - 7pt, y, name, at: right + horizon)
    bx(lw, y - 9pt, v * k, 18pt)
    if d > 0 { bx(lw + v * k, y - 9pt, d * k, 18pt, fill: hatch) }
    lbl(lw + v * k / 2, y, num(v) + "\u{202f}€")
    lbl(lw + (v + d) * k + 5pt, y, t, at: left + horizon, fill: if d > 0 { green } else { ink })
  }
  ln((lw, 0pt), (lw, 138pt), stroke: 0.8pt + ink)
  bx(lw, 150pt, 10pt, 10pt, fill: hatch)
  lbl(lw + 15pt, 155pt, [reembolsos do IRS, também investidos], at: left + horizon, fill: green)
})

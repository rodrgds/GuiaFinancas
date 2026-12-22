#import "../draw.typ": *

// Each rate swallows the one before it.
#let tan-taeg-mtic = canvas(150pt, {
  let w = column-width
  bx(2pt, 2pt, w - 4pt, 146pt, fill: hatch-red)
  bx(12pt, 12pt, w - 24pt, 126pt, fill: paper)
  lbl(w / 2, 26pt, [*MTIC*: tudo o que vais pagar, em euros], fill: red)
  bx(26pt, 42pt, w - 52pt, 86pt)
  lbl(w / 2, 58pt, [*TAEG*: juros, comissões, seguros, impostos])
  bx(56pt, 74pt, w - 112pt, 42pt)
  lbl(w / 2, 95pt, [*TAN*: só os juros])
})

// 10 000 euros at 8%: a lower instalment, a longer bill.
#let prazo-custo = canvas(190pt, {
  let x0 = 38pt
  let base = 138pt
  let k = 116pt / 13092
  let w = (column-width - x0) / 3
  for (i, (m, p, j)) in ((36, [313 €], 1281), (60, [203 €], 2166), (84, [156 €], 3092)).enumerate() {
    let x = x0 + i * w + 12pt
    let bw = w - 24pt
    bx(x, base - 10000 * k, bw, 10000 * k)
    bx(x, base - (10000 + j) * k, bw, j * k, fill: hatch-red)
    lbl(x + bw / 2, base - (10000 + j) * k - 4pt, [+#num(j) €], at: center + bottom, fill: red)
    lbl(x + bw / 2, base - 5000 * k, [10 000 €])
    lbl(x + bw / 2, base + 6pt, [#m meses], at: center + top)
    lbl(x + bw / 2, base + 20pt, [#p por mês], at: center + top)
  }
  ln((x0, base), (column-width, base), stroke: 0.8pt + ink)
  vlbl(12pt, base - 56pt, [Total pago])
  lbl(x0 + 1.5 * w, base + 38pt, [Juros a tracejado], at: center + top, fill: red)
})

// Same 400 euros a month, two orders. Simulated month by month:
// card 3 000 at 15%, shop 800 at 9%, personal loan 4 000 at 8%.
#let ordem-dividas = canvas(208pt, {
  let x0 = 46pt
  let k = (column-width - x0 - 4pt) / 22
  let block-of(y, title, total, rows, c) = {
    lbl(0pt, y, title, at: left + horizon, fill: c)
    lbl(column-width, y, total, at: right + horizon, fill: c)
    for (i, (name, m, f)) in rows.enumerate() {
      let yy = y + 13pt + i * 20pt
      lbl(x0 - 6pt, yy + 7pt, name, at: right + horizon)
      bx(x0, yy, m * k, 14pt, fill: f)
      if m < 20 { lbl(x0 + m * k + 5pt, yy + 7pt, [mês #m], at: left + horizon, size: 8.8pt) }
    }
  }
  block-of(7pt, [*Taxa mais alta primeiro*], [juros: 727 €], (([Cartão], 13, hatch), ([Loja], 14, none), ([Pessoal], 22, none)), ink)
  block-of(98pt, [*Dívida mais pequena primeiro*], [juros: 762 €], (([Loja], 4, hatch), ([Cartão], 14, none), ([Pessoal], 22, none)), ink)
  let y = 178pt
  ln((x0, y), (x0 + 22 * k, y), stroke: 0.8pt + ink)
  for m in (0, 6, 12, 18, 22) {
    ln((x0 + m * k, y), (x0 + m * k, y + 3pt), stroke: 0.8pt + ink)
    lbl(x0 + m * k, y + 5pt, str(m), at: center + top)
  }
  lbl(x0 + 11 * k, y + 18pt, [Meses até acabar cada dívida], at: center + top)
})

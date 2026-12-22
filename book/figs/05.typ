#import "../draw.typ": *

// What the company pays, what the contract says, what lands in the account.
// Social security: 11% + 23.75%. The IRS retention of 120 euros is made up.
#let bruto-liquido = canvas(158pt, {
  let x0 = 2pt
  let k = (column-width - 4pt) / 1856.25
  let h = 26pt
  let row(y, title, parts, total) = {
    lbl(x0, y, title, at: left + horizon)
    lbl(column-width - 2pt, y, total, at: right + horizon)
    let x = x0
    for (v, name, f) in parts {
      bx(x, y + 8pt, v * k, h, fill: f)
      if name != none { lbl(x + v * k / 2, y + 8pt + h / 2, name) }
      x += v * k
    }
  }
  row(7pt, [A empresa paga], ((1500, [bruto], none), (356.25, none, hatch-ink)), [1 856,25 €])
  row(57pt, [O contrato diz], ((1500, [bruto], none),), [1 500 €])
  row(107pt, [Cai na conta], ((1215, [líquido], none), (165, none, hatch-red), (120, none, hatch-red)), [1 215 €])
  let y = 141pt
  lbl(x0 + 1290 * k, y + 5pt, [SS 165 €], at: center + top, fill: red, size: 8.8pt)
  lbl(x0 + 1500 * k + 3pt, y - 13pt, [IRS 120 €], at: left + horizon, fill: red, size: 8.8pt)
})

// A 2 000 euro invoice: VAT in, IRS withheld, social security to come.
#let fatura = canvas(176pt, {
  let base = 146pt
  let k = 128pt / 2460
  let w = column-width / 3
  let stack-at(i, parts, name) = {
    let x = i * w + 7pt
    let bw = w - 14pt
    let y = base
    for (v, l, f, c) in parts {
      bx(x, y - v * k, bw, v * k, fill: f)
      lbl(x + bw / 2, y - v * k / 2, if f == none { l } else { box(fill: paper, outset: 1.8pt, l) }, fill: c, size: 8.9pt)
      y -= v * k
    }
    lbl(x + bw / 2, base + 5pt, name, at: center + top)
  }
  stack-at(0, ((2000, [serviço\ 2 000 €], none, ink), (460, [IVA 460 €], hatch-red, red)), [Faturas 2 460 €])
  stack-at(1, ((1540, [], none, ink), (460, [IVA 460 €], hatch-red, red)), [Recebes 2 000 €])
  stack-at(2, ((1240.40, [é teu\ 1 240 €], none, ink), (299.60, [SS 300 €], hatch-red, red), (460, [IVA 460 €], hatch-red, red)), [Podes gastar 1 240 €])
  let x = w + 7pt
  bx(x, base - 2460 * k, w - 14pt, 460 * k, stroke: dash)
  lbl(x + w / 2 - 7pt, base - 2230 * k, [IRS retido 460 €], fill: red, size: 8.4pt)
  ln((0pt, base), (column-width, base), stroke: 0.8pt + ink)
})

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

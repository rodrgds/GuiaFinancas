#import "../draw.typ": *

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

// 40 000 euros invoiced: a normal year against the first one. Table 151 work, 2026 brackets.
#let primeiro-ano = colunas((
  ([Ano normal], ((28513.63, [ficas com\ 28 514 €], none, ink), (5494.37, [IRS 5 494 €], hatch-red, red), (5992, [SS 5 992 €], hatch-red, red))),
  ([Primeiro ano], ((37837.55, [ficas com\ 37 838 €], none, ink), (2162.45, none, hatch-red, red))),
), height: 140pt)

// What it takes to match a 2 000 euro contract.
#let quanto-cobrar = colunas((
  ([Contrato\ 2 000 € × 14], ((23130.73, [ficas com\ 23 131 €], none, ink), (4088.27, [IRS 4 088 €], hatch-red, red), (3080, [SS 3 080 €], hatch-red, red))),
  ([Recibos verdes\ 33 100 € faturados], ((23125.65, [ficas com\ 23 126 €], none, ink), (4015.97, [IRS 4 016 €], hatch-red, red), (4958.38, [SS 4 958 €], hatch-red, red), (1000, none, hatch-ink, ink))),
), height: 140pt)

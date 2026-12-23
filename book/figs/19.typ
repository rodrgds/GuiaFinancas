#import "../draw.typ": *
#import "../components.typ": papel

// 100 euros a month for 30 years, monthly compounding. 5% and 7% are assumptions.
#let cem-por-mes = canvas(196pt, {
  let (x1, x2, y1, y2) = (40pt, column-width - 6pt, 12pt, 158pt)
  let X(a) = x1 + (x2 - x1) * a / 30
  let Y(v) = y2 - (y2 - y1) * v / 120000
  let fv(r, a) = { let q = calc.pow(1 + r, 1 / 12) - 1; 100 * (calc.pow(1 + q, 12 * a) - 1) / q }
  let years = range(0, 31)
  area(years.map(a => (X(a), Y(fv(0.07, a)))) + years.rev().map(a => (X(a), Y(1200 * a))), fill: hatch)
  poly(years.map(a => (X(a), Y(fv(0.07, a)))), stroke: green-line)
  poly(years.map(a => (X(a), Y(fv(0.05, a)))), stroke: green-dash)
  poly(years.map(a => (X(a), Y(1200 * a))))
  x-axis(x1, x2, y2, xs: ((X(0), [0]), (X(10), [10]), (X(20), [20]), (X(30), [30 anos])))
  y-axis(x1, y1, y2, ys: ((Y(0), [0]), (Y(40000), [40 mil]), (Y(80000), [80 mil]), (Y(120000), [120 mil])))
  lbl(X(18.4), Y(82000), [a 7%: 116 945 €], at: right + horizon, fill: green)
  arr((X(18.7), Y(82000)), (X(25.4), Y(80500)), stroke: 0.6pt + green)
  lbl(X(13.6), Y(57000), [a 5%: 81 538 €], at: right + horizon, fill: green)
  arr((X(13.9), Y(57000)), (X(23.4), Y(50500)), stroke: 0.6pt + green)
  lbl(X(23.5), Y(10500), [o que puseste: 36 000 €])
})

// Same market, two costs. 100 euros a month, 30 years, 7% before costs.
#let dois-custos = colunas((
  ([Custo de 0,2%\ por ano], ((36000, [puseste\ 36 000 €], none, ink), (76722, [ganhaste\ 76 722 €], hatch, green))),
  ([Custo de 2%\ por ano], ((36000, [puseste\ 36 000 €], none, ink), (45538, [ganhaste\ 45 538 €], hatch, green), (31185, [custos 31 185 €], hatch-red, red))),
), height: 142pt)

// Vanguard, 1976-2022, MSCI World: investing at once beat splitting over three months 68% of the time.
#let de-uma-vez = canvas(116pt, {
  let s = 10.6pt
  let x0 = 4pt
  for i in range(100) {
    let (r, c) = (calc.quo(i, 10), calc.rem(i, 10))
    bx(x0 + c * s, 4pt + r * s, s, s, fill: if i < 68 { hatch } else { none }, stroke: 0.4pt + ink)
  }
  lbl(x0 + 10 * s + 14pt, 4pt + 3.4 * s, [em 68 de cada 100 casos\ ganhou quem investiu\ *tudo de uma vez*], at: left + horizon, fill: green)
  lbl(x0 + 10 * s + 14pt, 4pt + 8.4 * s, [em 32 ganhou quem\ dividiu por 3 meses], at: left + horizon)
})

// What is inside a world index. FTSE All-World, 30 November 2026.
#let por-dentro = canvas(92pt, {
  let k = (column-width - 4pt) / 100
  lbl(2pt, 8pt, [Por país], at: left + horizon)
  bx(2pt, 16pt, 62.9 * k, 22pt, fill: hatch)
  bx(2pt + 62.9 * k, 16pt, 37.1 * k, 22pt)
  lbl(2pt + 31.4 * k, 27pt, box(fill: paper, outset: 1.8pt)[Estados Unidos 63%], fill: green)
  lbl(2pt + 81.4 * k, 27pt, [resto 37%])
  lbl(2pt, 52pt, [Por empresa], at: left + horizon)
  bx(2pt, 60pt, 24.7 * k, 22pt, fill: hatch)
  bx(2pt + 24.7 * k, 60pt, 75.3 * k, 22pt)
  lbl(2pt + 12.3 * k, 71pt, box(fill: paper, outset: 1.8pt)[as 10 maiores], fill: green, size: 8.6pt)
  lbl(2pt + 62 * k, 71pt, [as outras 4 186])
})

// MSCI World in dollars, October 2007 to March 2009: -57.46%.
#let queda = canvas(76pt, {
  let k = (column-width - 72pt) / 10000
  lbl(60pt, 16pt, [out. 2007], at: right + horizon)
  bx(68pt, 6pt, 10000 * k, 20pt)
  lbl(68pt + 5000 * k, 16pt, [10 000 €])
  lbl(60pt, 52pt, [mar. 2009], at: right + horizon)
  bx(68pt, 42pt, 4254 * k, 20pt)
  bx(68pt + 4254 * k, 42pt, 5746 * k, 20pt, fill: hatch-red)
  lbl(68pt + 2127 * k, 52pt, [4 254 €])
  lbl(68pt + 7127 * k, 52pt, box(fill: paper, outset: 1.8pt)[perdidos no ecrã: 5 746 €], fill: red, size: 8.8pt)
})

// The lines that matter on a fund's fact sheet.
#let kid = papel(
  [Fundo Mundial UCITS ETF (Acc)],
  canto: [folha do fundo],
  ([Índice], [FTSE All-World], 1),
  ([ISIN], [IE00…], 2),
  ([Custos correntes], [0,14%], 3),
  ([Dividendos], [acumulação], 4),
  ([Moeda da bolsa], [euro], 5),
  ([Indicador de risco], [4 em 7]),
  chaves: (
    [O que compras: umas 4 200 empresas do mundo inteiro.],
    [O número que identifica o fundo. IE quer dizer Irlanda.],
    [O que sai por ano. Vai saindo do preço, nunca vês a fatura.],
    [Reinveste os dividendos. Só pagas imposto quando vendes.],
    [Se for em dólares, a corretora cobra o câmbio.],
  ),
  nota: [Fundo inventado, com os campos de uma folha verdadeira.],
)

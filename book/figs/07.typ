#import "../draw.typ": *
#import "../components.typ": papel

// What the company pays, what the contract says, what lands in the account.
// 1 400 euros a month: 11% + 23.75% to social security, 144 euros of IRS (2026 table, single).
#let bruto-liquido = canvas(158pt, {
  let x0 = 2pt
  let k = (column-width - 4pt) / 1732.5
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
  row(7pt, [A empresa paga], ((1400, [bruto], none), (332.5, none, hatch-ink)), [1 733 €])
  row(57pt, [O contrato diz], ((1400, [bruto], none),), [1 400 €])
  row(107pt, [Cai na conta], ((1102, [líquido], none), (154, none, hatch-red), (144, none, hatch-red)), [1 102 €])
  let y = 141pt
  lbl(x0 + 1179 * k, y + 5pt, [SS 154 €], at: center + top, fill: red, size: 8.8pt)
  lbl(x0 + 1400 * k + 3pt, y - 13pt, [IRS 144 €], at: left + horizon, fill: red, size: 8.8pt)
})

// Fourteen payments in twelve months.
#let catorze = canvas(86pt, {
  let m = (column-width - 8pt) / 12
  let base = 64pt
  let h = 24pt
  for (i, n) in ("J", "F", "M", "A", "M", "J", "J", "A", "S", "O", "N", "D").enumerate() {
    let x = 4pt + i * m
    bx(x + 1.5pt, base - h, m - 3pt, h)
    if i in (5, 11) { bx(x + 1.5pt, base - 2 * h, m - 3pt, h, fill: hatch) }
    lbl(x + m / 2, base + 5pt, n, at: center + top)
  }
  lbl(4pt + 5.5 * m, base - 2 * h - 4pt, [subsídio de férias], at: center + bottom, fill: green)
  lbl(column-width - 3pt, base - 2 * h - 4pt, [subsídio de Natal], at: right + bottom, fill: green)
  ln((0pt, base), (column-width, base), stroke: 0.8pt + ink)
})

// Two offers, net per year. A: 2 000 x 14 plus benefits. B: 2 250 x 14.
#let duas-propostas = colunas((
  ([Proposta A\ 2 000 € e benefícios], ((20832, [salário líquido\ 20 832 €], none, ink), (4579, [benefícios 4 579 €], hatch, green))),
  ([Proposta B\ 2 250 €, só salário], ((22876, [salário líquido\ 22 876 €], none, ink),)),
), height: 122pt)

// What is owed on leaving on 30 September with 2 000 euros a month.
#let contas-finais = barras((
  ([Férias por gozar], 1090.91, none, [1 091 €]),
  ([Férias de 2026], 1500, none, [1 500 €]),
  ([Subsídio de férias], 1500, none, [1 500 €]),
  ([Subsídio de Natal], 1500, none, [1 500 €]),
  ([Formação não dada], 1384.62, hatch, [1 385 €]),
), lw: 92pt)

// Inês's payslip before she asks for IRS Jovem. Meal card: 21 days at 8 euros.
#let recibo = papel(
  [Recibo de vencimento],
  canto: [outubro],
  [Abonos],
  ([Vencimento base], [1 400,00 €], 1),
  ([Subsídio de refeição, em cartão], [168,00 €], 2),
  [Descontos],
  ([Segurança Social, 11%], [−154,00 €], 3),
  ([IRS, 24,1% − 193,33 €], [−144,00 €], 4),
  [O que recebes],
  ([*Transferência*], [*1 102,00 €*]),
  ([*Cartão refeição*], [*168,00 €*]),
  chaves: (
    [É daqui que saem a reforma, a baixa, o desemprego e os subsídios.],
    [8 € × 21 dias. Em cartão, não paga nada até 10,45 € por dia.],
    [A empresa paga mais 332,50 € que aqui quase nunca aparecem.],
    [É um adiantamento. As contas certas fazem-se na primavera.],
  ),
  nota: [Exemplo ilustrativo com as tabelas de 2026, solteira, sem filhos.],
)

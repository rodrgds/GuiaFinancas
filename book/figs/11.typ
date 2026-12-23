#import "../draw.typ": *

// 1 300 euros x 14, single, 29 years old, 2026.
#let desemprego = barras((
  ([Salário de referência], 1516.67, none, [1 517 €]),
  ([65% disso], 985.84, none, [986 €]),
  ([75% do líquido], 883.24, hatch, [883 €]),
), lw: 104pt)

// Parental leave with 1 500 euros a month: old rules against those of 2027.
#let licenca = pares((
  ([150 dias,\ só um goza], 6000, 7500, [6 000 €], [7 500 €]),
  ([180 dias,\ partilhados], 7470, 9000, [7 470 €], [9 000 €]),
), lw: 72pt, nomes: ([até 2026], [desde 2027]))

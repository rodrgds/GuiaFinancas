#import "../draw.typ": *

// A 15 000 euro second-hand petrol car kept eight years and sold for 5 000. 12 000 km a year.
#let custo-mes = barras((
  ([Combustível], 119.02, none, [119 €]),
  ([Perda de valor], 104.17, hatch-red, [104 €]),
  ([Revisões e pneus], 40, none, [40 €]),
  ([Seguro], 30, none, [30 €]),
  ([Portagens, parques], 30, none, [30 €]),
  ([IUC], 12.5, none, [13 €]),
  ([Inspeção], 3.12, none, [3 €]),
), lw: 96pt, rh: 21pt)

// Energy for 100 km, prices of December 2026 and 2027 regulated tariffs.
#let cem-km = barras((
  ([Gasolina], 11.90, hatch-red, [11,90 €]),
  ([Gasóleo], 10.48, hatch-red, [10,48 €]),
  ([Elétrico, tarifa simples], 3.21, hatch, [3,21 €]),
  ([Elétrico, de noite], 2.18, hatch, [2,18 €]),
), lw: 112pt)

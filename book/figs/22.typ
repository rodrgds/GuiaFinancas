#import "../draw.typ": *

// 1 500 euros x 14 for 40 years, in today's money: the pension by the age you leave.
#let antecipar = barras((
  ([Aos 67 anos], 1353.30, hatch, [1 353 €]),
  ([Aos 63, com os 40\ anos feitos aos 60], 1028.51, none, [1 029 €]),
  ([Aos 63, sem isso], 842.97, hatch-red, [843 €]),
), lw: 98pt, rh: 31pt, bh: 15pt)

// Average public pension as a share of the average wage. Ageing Report 2024.
#let substituicao = colunas((
  ([2022], ((52.9, [53%], none, ink),)),
  ([2060], ((37.8, [38%], hatch-red, red),)),
  ([2070], ((34.3, [34%], hatch-red, red),)),
), height: 104pt, gap: 22pt)

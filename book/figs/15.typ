#import "../draw.typ": *

// The excess is yours, and so is whatever goes over the insured sum.
#let franquia = canvas(136pt, {
  let w = column-width - 4pt
  lbl(2pt, 8pt, [Estrago de 1 800 €, franquia de 250 €], at: left + horizon)
  let k = w / 1800
  bx(2pt, 18pt, 250 * k, 28pt, fill: hatch-red)
  bx(2pt + 250 * k, 18pt, 1550 * k, 28pt)
  lbl(2pt + 1025 * k, 32pt, [seguradora: 1 550 €])
  lbl(2pt, 51pt, [tu: 250 €], at: left + top, fill: red)
  lbl(2pt, 82pt, [Estrago de 30 000 €, capital de 20 000 €], at: left + horizon)
  let k = w / 30000
  bx(2pt, 92pt, 20000 * k, 28pt)
  bx(2pt + 20000 * k, 92pt, 10000 * k, 28pt, fill: hatch-red)
  lbl(2pt + 10000 * k, 106pt, [seguradora: até 20 000 €])
  lbl(2pt + 30000 * k, 125pt, [tu: 10 000 €], at: right + top, fill: red)
})

// What to do with a risk, by how often it hits and how hard.
#let matriz-risco = canvas(196pt, {
  let (x0, y0) = (26pt, 6pt)
  let (cw, ch) = ((column-width - 30pt) / 2, 74pt)
  bx(x0, y0, cw, ch, fill: hatch)
  bx(x0 + 9pt, y0 + 14pt, cw - 18pt, ch - 28pt, fill: paper, stroke: none)
  bx(x0 + cw, y0, cw, ch)
  bx(x0, y0 + ch, cw, ch)
  bx(x0 + cw, y0 + ch, cw, ch)
  lbl(x0 + cw / 2, y0 + ch / 2, [*Segura*\ incêndio, invalidez], fill: green)
  lbl(x0 + 1.5 * cw, y0 + ch / 2, [*Evita*\ conduzir cansado])
  lbl(x0 + cw / 2, y0 + 1.5 * ch, [*Usa a reserva*\ avaria do frigorífico])
  lbl(x0 + 1.5 * cw, y0 + 1.5 * ch, [*Põe no orçamento*\ pneus, óculos])
  vlbl(12pt, y0 + ch / 2, [Estrago grande])
  vlbl(12pt, y0 + 1.5 * ch, [Pequeno])
  lbl(x0 + cw / 2, y0 + 2 * ch + 6pt, [Raro], at: center + top)
  lbl(x0 + 1.5 * cw, y0 + 2 * ch + 6pt, [Frequente], at: center + top)
  arr((x0, y0 + 2 * ch + 26pt), (x0 + 2 * cw, y0 + 2 * ch + 26pt))
})

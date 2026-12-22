#import "../draw.typ": *

// Four weeks, one theme each, and two days to review.
#let trinta-dias = canvas(184pt, {
  let x0 = 62pt
  let c = (column-width - x0) / 7
  let rows = ([Ver], [Planear], [Proteger], [Preparar])
  for r in range(5) {
    for d in range(7) {
      let n = r * 7 + d + 1
      if n <= 30 {
        let (x, y) = (x0 + d * c, 4pt + r * 32pt)
        let hot = n in (7, 14, 21, 28, 30)
        bx(x, y, c, 32pt, fill: if hot { hatch } else { none }, stroke: thin)
        lbl(x + c / 2, y + 16pt, if hot { box(fill: paper, outset: 2pt, str(n)) } else { str(n) }, fill: if hot { green } else { ink })
      }
    }
    if r < 4 { lbl(x0 - 8pt, 20pt + r * 32pt, rows.at(r), at: right + horizon) } else { lbl(x0 - 8pt, 20pt + r * 32pt, [Rever], at: right + horizon, fill: green) }
  }
  lbl(x0 + 3.5 * c, 170pt, [A tracejado, os dias de fazer contas], at: center + top, fill: green)
})

// What the next free euro should do.
#let escada-prioridades = canvas(204pt, {
  let base = 196pt
  let steps = ([Pagar o que tem data], [Tratar atrasos], [Primeira reserva], [Dívida cara], [Reserva completa], [Investir])
  let h = 31pt
  for (i, s) in steps.enumerate() {
    let x = i * 22pt
    let y = base - (i + 1) * h
    bx(x, y, column-width - x, h, fill: if i == 5 { hatch } else { none })
    lbl(x + 9pt, y + h / 2, box(fill: paper, outset: 2.5pt, text(size: 12pt, fill: green, str(i + 1))), at: left + horizon)
    lbl(x + 24pt, y + h / 2, if i == 5 { box(fill: paper, outset: 3pt, s) } else { s }, at: left + horizon, size: 10pt)
  }
})

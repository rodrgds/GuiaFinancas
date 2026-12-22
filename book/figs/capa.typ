#import "../draw.typ": *

// 500 euros a month for forty years at 6% a year, compounded monthly.
// Bars are what went in; the hatched part is growth.
#let milhao = {
  let w = page-width - 2 * margin-x
  canvas(330pt, width: w, {
    let base = 292pt
    let x0 = 2pt
    let k = 276pt / 1000000
    let bw = (w - 4pt) / 40
    let value(y) = 500 * (calc.pow(1.005, 12 * y) - 1) / 0.005
    for y in range(1, 41) {
      let (put, total) = (6000 * y, value(y))
      let x = x0 + (y - 1) * bw
      bx(x, base - put * k, bw, put * k, stroke: 0.5pt + ink)
      bx(x, base - total * k, bw, (total - put) * k, fill: hatch, stroke: 0.5pt + ink)
    }
    ln((0pt, base), (w, base), stroke: 1pt + ink)
    ln((0pt, base - 1000000 * k), (w, base - 1000000 * k), stroke: green-dash)
    lbl(0pt, base - 1000000 * k - 6pt, [1 000 000 €], at: left + bottom, fill: green, size: 12pt)
    for y in (10, 20, 30, 40) {
      ln((x0 + y * bw, base), (x0 + y * bw, base + 4pt), stroke: 0.8pt + ink)
      lbl(x0 + y * bw - if y == 40 { 0pt } else { 0pt }, base + 8pt, if y == 40 { [40 anos] } else { str(y) }, at: if y == 40 { right + top } else { center + top }, size: 11pt)
    }
    lbl(x0 + 15.5 * bw, base - 640000 * k, [o que o tempo acrescenta\ 755 700 €], fill: green, size: 13pt)
    arr((x0 + 20.6 * bw, base - 625000 * k), (x0 + 32.6 * bw, base - 440000 * k), stroke: 0.9pt + green, head: 6pt)
    lbl(x0 + 9 * bw, base - 330000 * k, [o que tu puseste\ 500 € por mês, 240 000 €], size: 13pt)
    arr((x0 + 15.6 * bw, base - 300000 * k), (x0 + 24.6 * bw, base - 90000 * k), head: 6pt)
  })
}

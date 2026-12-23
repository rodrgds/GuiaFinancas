#import "../draw.typ": *

// 1 400 euros x 14. Each year's IRS without the regime, split into what you save and what you still pay.
#let dez-anos = canvas(176pt, {
  let x0 = 34pt
  let base = 142pt
  let full = 1915.16
  let k = 112pt / full
  let w = (column-width - x0) / 10
  let saved = (1915.16, 1915.16, 1915.16, 1915.16, 1413.35, 1413.35, 1413.35, 706.68, 706.68, 706.68)
  for (i, s) in saved.enumerate() {
    let x = x0 + i * w + 2pt
    bx(x, base - full * k, w - 4pt, s * k, fill: hatch)
    if s < full - 1 { bx(x, base - (full - s) * k, w - 4pt, (full - s) * k, fill: hatch-red) }
    lbl(x + w / 2 - 2pt, base + 5pt, str(i + 1), at: center + top)
  }
  ln((x0, base), (column-width, base), stroke: 0.8pt + ink)
  for (a, b, t, v) in ((0, 1, [100%], []), (1, 4, [75%], [1 915 €]), (4, 7, [50%], [1 413 €]), (7, 10, [25%], [707 €])) {
    span-h(x0 + a * w + 2pt, x0 + b * w - 2pt, 19pt)
    lbl(x0 + (a + b) / 2 * w, 13pt, t, at: center + bottom, size: 9pt)
  }
  lbl(x0 + 2 * w, base - full * k / 2, box(fill: paper, outset: 2.5pt, [poupas\ 1 915 €]), fill: green)
  lbl(x0 + 5.5 * w, base - full * k + 706 * k, box(fill: paper, outset: 2.5pt, [1 413 €]), fill: green)
  lbl(x0 + 8.5 * w, base - full * k + 353 * k, box(fill: paper, outset: 2.5pt, [707 €]), fill: green)
  lbl(x0 + 8.5 * w, base - 604 * k, box(fill: paper, outset: 2.5pt, [pagas\ 1 208 €]), fill: red)
  lbl(x0 - 4pt, 13pt, [isento], at: right + bottom, size: 9pt)
  lbl(x0 + 5 * w, base + 19pt, [Anos com IRS Jovem], at: center + top)
})

// What leaves the 1 400 euro payslip every month.
#let no-recibo = barras((
  ([Sem pedires], 144, hatch-red, [144 €]),
  ([1.º ano], 0, hatch, [0 €]),
  ([2.º ao 4.º], 36, hatch-red, [36 €]),
  ([5.º ao 7.º], 72, hatch-red, [72 €]),
  ([8.º ao 10.º], 108, hatch-red, [108 €]),
), lw: 72pt)

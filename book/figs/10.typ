#import "../draw.typ": *

// The share of the gain that counts for tax drops with time.
#let exclusao = canvas(182pt, {
  let x0 = 34pt
  let base = 138pt
  let k = 120pt / 100
  let kx = (column-width - x0 - 2pt) / 10
  let steps = ((0, 2, 100, [28%]), (2, 5, 90, [25,2%]), (5, 8, 80, [22,4%]), (8, 10, 70, [19,6%]))
  for (a, b, v, r) in steps {
    bx(x0 + a * kx, base - v * k, (b - a) * kx, v * k)
    if v < 100 { bx(x0 + a * kx, base - 100 * k, (b - a) * kx, (100 - v) * k, fill: hatch) }
    lbl(x0 + (a + b) / 2 * kx, base - v * k / 2 - 6pt, [#v%])
    lbl(x0 + (a + b) / 2 * kx, base - v * k / 2 + 8pt, r, fill: red)
  }
  for (y, l) in ((2, [2]), (5, [5]), (8, [8])) { lbl(x0 + y * kx, base + 5pt, l, at: center + top) }
  lbl(x0 - 6pt, base - 100 * k, [100%], at: right + horizon)
  lbl(x0 - 6pt, base, [0], at: right + horizon)
  lbl(x0 + 5 * kx, base + 19pt, [Anos com o investimento], at: center + top)
  lbl(x0 + 5 * kx, base + 32pt, [A vermelho, a taxa que pagas no fim], at: center + top, fill: red)
})

// Half a percent each way on 2 000 euros.
#let cambio = canvas(94pt, {
  let w = column-width
  let bw = 60pt
  for (i, (a, b)) in (([2 000,00 €], [tens]), ([1 990,00 €], [investes]), ([1 980,05 €], [voltas a ter])).enumerate() {
    let x = i * (w - bw) / 2
    bx(x, 30pt, bw, 40pt)
    lbl(x + bw / 2, 44pt, a)
    lbl(x + bw / 2, 58pt, b, size: 8.6pt)
    if i < 2 {
      arr((x + bw + 2pt, 50pt), (x + (w - bw) / 2 - 2pt, 50pt), stroke: 0.8pt + red)
      lbl(x + bw + ((w - bw) / 2 - bw) / 2, 24pt, ([−0,5%\ €→\$], [−0,5%\ \$→€]).at(i), at: center + bottom, fill: red, size: 8.6pt)
    }
  }
  lbl(w / 2, 80pt, [Perdeste 19,95 € sem o investimento mexer], at: center + top, fill: red)
})

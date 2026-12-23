#import "../draw.typ": *

#let _x0 = 40pt

// Prices up 2% a year: what 10 000 euros still buy.
#let inflacao = canvas(164pt, {
  let base = 130pt
  let k = 112pt / 10000
  let kx = (column-width - _x0 - 6pt) / 20
  let pts = range(21).map(y => (_x0 + y * kx, base - 10000 * k / calc.pow(1.02, y)))
  area(((_x0, base - 10000 * k), (_x0 + 20 * kx, base - 10000 * k), ..pts.rev()), fill: hatch-red)
  ln((_x0, base - 10000 * k), (_x0 + 20 * kx, base - 10000 * k), stroke: dash)
  poly(pts, stroke: red-line)
  let last = pts.last()
  dot(..last, fill: red)
  lbl(last.at(0) - 2pt, last.at(1) + 6pt, [compram o que hoje\ custa 6 730 €], at: right + top, fill: red)
  y-axis(_x0, base - 112pt, base, ys: ((base, [0]), (base - 5000 * k, [5 000]), (base - 112pt, [10 000])))
  x-axis(_x0, _x0 + 20 * kx, base, xs: (0, 5, 10, 15, 20).map(y => (_x0 + y * kx, str(y))), title: [Anos debaixo do colchão])
})

// A fall needs a bigger rise to get back to where it was.
#let recuperar = canvas(148pt, {
  let base = 126pt
  let k = 58pt / 100
  let w = column-width / 3
  for (i, (d, u)) in ((10, 11), (30, 43), (50, 100)).enumerate() {
    let x = i * w + 12pt
    let bw = (w - 24pt) / 2
    let mid = 68pt
    bx(x, mid, bw, d * k, fill: hatch-red)
    bx(x + bw, mid - u * k, bw, u * k)
    lbl(x + bw / 2, mid + d * k + 4pt, [−#d%], at: center + top, fill: red)
    lbl(x + 1.5 * bw, mid - u * k - 4pt, [+#u%], at: center + bottom)
  }
  ln((0pt, 68pt), (column-width, 68pt), stroke: 0.8pt + ink)
  lbl(column-width / 2, 122pt, [Para cada queda, a subida que falta\ para voltares ao mesmo sítio], at: center + top)
})

// Growth on growth, against growth on the first deposit only.
#let juro-composto = canvas(186pt, {
  let base = 152pt
  let k = 134pt / 27000
  let kx = (column-width - _x0 - 6pt) / 20
  let comp = range(21).map(y => (_x0 + y * kx, base - 10000 * calc.pow(1.05, y) * k))
  let simp = ((_x0, base - 10000 * k), (_x0 + 20 * kx, base - 20000 * k))
  area((..comp, simp.at(1)))
  poly(simp, stroke: (paint: ink, thickness: 0.8pt, dash: (3pt, 2pt)))
  poly(comp, stroke: green-line)
  dot(..comp.last())
  dot(..simp.last(), fill: ink)
  lbl(_x0 + 13.6 * kx, base - 23800 * k, [ganhos sobre ganhos\ 26 533 €], fill: green)
  lbl(_x0 + 19.6 * kx, base - 9000 * k, [só sobre os 10 000 iniciais\ 20 000 €], at: right + horizon)
  y-axis(_x0, base - 27000 * k, base, ys: ((base, [0]), (base - 10000 * k, [10 000]), (base - 20000 * k, [20 000])))
  x-axis(_x0, _x0 + 20 * kx, base, xs: (0, 5, 10, 15, 20).map(y => (_x0 + y * kx, str(y))), title: [Anos a 5%])
})

// Where money belongs, by how soon you need it.
#let horizonte = canvas(118pt, {
  let w = column-width
  let cut = (0pt, w * 0.32, w * 0.62, w)
  bx(cut.at(0), 26pt, cut.at(1), 44pt)
  bx(cut.at(1), 26pt, cut.at(2) - cut.at(1), 44pt)
  bx(cut.at(2), 26pt, cut.at(3) - cut.at(2), 44pt, fill: hatch)
  bx(cut.at(2) + 6pt, 32pt, cut.at(3) - cut.at(2) - 12pt, 32pt, fill: paper, stroke: none)
  lbl(w * 0.16, 48pt, [*Capital\ garantido*])
  lbl(w * 0.47, 48pt, [*Só uma parte*\ em ações])
  lbl(w * 0.81, 48pt, [*Ações*, se aguentas\ ver −50%], fill: green)
  for (x, t) in ((w * 0.16, [reserva, casa\ daqui a 3 anos]), (w * 0.47, [obras,\ mestrado]), (w * 0.81, [reforma,\ independência])) { lbl(x, 78pt, t, at: center + top, size: 8.8pt) }
  for (x, t) in ((0pt, [hoje]), (cut.at(1), [5 anos]), (cut.at(2), [10 anos])) { lbl(x, 22pt, t, at: (if x == 0pt { left } else { center }) + bottom, size: 9pt) }
  arr((0pt, 110pt), (w, 110pt))
})

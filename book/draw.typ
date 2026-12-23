// Small drawing kit for the diagrams. Coordinates are lengths from the top left.
#import "theme.typ": *

// Markers: `bx` and `area` draw these as real 45° lines, cut to the shape.
#let hatch = "hatch-green"
#let hatch-red = "hatch-red"
#let hatch-ink = "hatch-ink"

#let _hatch-lines(points, kind, gap: 4.6pt) = {
  let stroke = if kind == hatch { 0.55pt + green } else if kind == hatch-red { 0.55pt + red } else { 0.4pt + ink }
  // Red leans the other way, so the two still differ without colour.
  let flip = if kind == hatch-red { -1 } else { 1 }
  let pts = points.map(p => (p.at(0).to-absolute().pt() * flip, p.at(1).to-absolute().pt()))
  let g = gap.pt()
  let sums = pts.map(p => p.at(0) + p.at(1))
  let c = calc.floor(calc.min(..sums) / g) * g + g * 0.5
  while c < calc.max(..sums) {
    // Where the line x + y = c crosses each edge.
    let hits = ()
    for (i, p) in pts.enumerate() {
      let q = pts.at(calc.rem(i + 1, pts.len()))
      let (sp, sq) = (p.at(0) + p.at(1), q.at(0) + q.at(1))
      if (sp <= c) != (sq <= c) { hits.push(p.at(0) + (q.at(0) - p.at(0)) * (c - sp) / (sq - sp)) }
    }
    for pair in hits.sorted().chunks(2, exact: true) {
      let (x1, x2) = pair
      place(top + left, line(start: (x1 * flip * 1pt, (c - x1) * 1pt), end: (x2 * flip * 1pt, (c - x2) * 1pt), stroke: stroke))
    }
    c += g
  }
}

#let canvas(height, body, width: column-width) = box(width: width, height: height, body)

#let ln(a, b, stroke: hair) = place(top + left, line(start: a, end: b, stroke: stroke))

#let path-of(points, close: false) = {
  let (first, ..rest) = points
  (curve.move(first), ..rest.map(p => curve.line(p)), ..if close { (curve.close(mode: "straight"),) })
}
#let poly(points, stroke: bold-line) = place(top + left, curve(stroke: stroke, ..path-of(points)))
#let area(points, fill: hatch, stroke: none) = {
  let lined = fill in (hatch, hatch-red, hatch-ink)
  if lined { context _hatch-lines(points, fill) }
  place(top + left, curve(fill: if lined { none } else { fill }, stroke: stroke, ..path-of(points, close: true)))
}
#let bx(x, y, w, h, fill: none, stroke: hair) = {
  let lined = fill in (hatch, hatch-red, hatch-ink)
  if lined { context _hatch-lines(((x, y), (x + w, y), (x + w, y + h), (x, y + h)), fill) }
  place(top + left, dx: x, dy: y, rect(width: w, height: h, fill: if lined { none } else { fill }, stroke: stroke))
}
#let dot(x, y, fill: green, r: 2.8pt) = place(top + left, dx: x - r, dy: y - r, circle(radius: r, fill: fill))

// Labels are italic, like the captions. `at` says which point of the label sits on (x, y).
#let lbl(x, y, body, at: center + horizon, fill: ink, size: 9.4pt, roman: false) = context {
  // Styles go on the content itself, so `measure` sees them.
  let c = text(size: size, fill: fill, style: if roman { "normal" } else { "italic" }, {
    set par(leading: 0.38em, justify: false)
    align(at.x, body)
  })
  let s = measure(c)
  let fx = if at.x == left { 0 } else if at.x == right { 1 } else { 0.5 }
  let fy = if at.y == top { 0 } else if at.y == bottom { 1 } else { 0.5 }
  place(top + left, dx: x - s.width * fx, dy: y - s.height * fy, box(width: s.width + 0.1pt, c))
}
#let vlbl(x, y, body) = context {
  let c = rotate(-90deg, reflow: true, text(size: 9.4pt, style: "italic", body))
  let s = measure(c)
  place(top + left, dx: x - s.width / 2, dy: y - s.height / 2, c)
}

#let arr(a, b, stroke: 0.8pt + ink, head: 4.2pt) = {
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let len = calc.sqrt(calc.pow(dx.pt(), 2) + calc.pow(dy.pt(), 2))
  let (ux, uy) = (dx.pt() / len, dy.pt() / len)
  let base = (b.at(0) - ux * head, b.at(1) - uy * head)
  ln(a, base, stroke: stroke)
  let half = head * 0.42
  let paint = std.stroke(stroke).paint
  area(
    (b, (base.at(0) - uy * half, base.at(1) + ux * half), (base.at(0) + uy * half, base.at(1) - ux * half)),
    fill: paint,
  )
}
// Dimension line with a tick at both ends.
#let span-h(x1, x2, y, stroke: thin) = {
  ln((x1, y), (x2, y), stroke: stroke)
  ln((x1, y - 3pt), (x1, y + 3pt), stroke: stroke)
  ln((x2, y - 3pt), (x2, y + 3pt), stroke: stroke)
}
#let span-v(x, y1, y2, stroke: thin) = {
  ln((x, y1), (x, y2), stroke: stroke)
  ln((x - 3pt, y1), (x + 3pt, y1), stroke: stroke)
  ln((x - 3pt, y2), (x + 3pt, y2), stroke: stroke)
}

// Axes. `xs` and `ys` are arrays of (position, label).
#let x-axis(x1, x2, y, xs: (), title: none) = {
  ln((x1, y), (x2, y), stroke: 0.8pt + ink)
  for (x, l) in xs {
    ln((x, y), (x, y + 3pt), stroke: 0.8pt + ink)
    lbl(x, y + 6pt, l, at: center + top)
  }
  if title != none { lbl((x1 + x2) / 2, y + 19pt, title, at: center + top) }
}
#let y-axis(x, y1, y2, ys: (), title: none, title-dx: 28pt) = {
  ln((x, y1), (x, y2), stroke: 0.8pt + ink)
  for (y, l) in ys {
    ln((x - 3pt, y), (x, y), stroke: 0.8pt + ink)
    lbl(x - 5pt, y, l, at: right + horizon)
  }
  if title != none { vlbl(x - title-dx, (y1 + y2) / 2, title) }
}

// 12345 -> "12 345", with thin non-breaking spaces.
#let num(n, decimals: 0) = {
  let r = calc.round(n, digits: decimals)
  let neg = r < 0
  let whole = str(int(calc.trunc(calc.abs(r))))
  let out = ""
  for (i, c) in whole.clusters().enumerate() {
    if i > 0 and calc.rem(whole.len() - i, 3) == 0 and whole.len() > 4 or (whole.len() == 4 and i == 1) { out += "\u{202f}" }
    out += c
  }
  if decimals > 0 {
    let f = str(calc.round((calc.abs(r) - calc.trunc(calc.abs(r))) * calc.pow(10, decimals)))
    out += "," + "0" * (decimals - f.len()) + f
  }
  if neg { "−" + out } else { out }
}
#let eur(n, decimals: 0) = num(n, decimals: decimals) + "\u{202f}€"

// Horizontal bars, one per row: (label, value, fill, text at the end). `lw` is the label column.
#let barras(rows, lw: 78pt, rh: 23pt, bh: 13pt, max: none, end: 46pt) = canvas(rows.len() * rh + 2pt, {
  let m = if max == none { calc.max(..rows.map(r => r.at(1))) } else { max }
  let k = (column-width - lw - end) / m
  for (i, (name, v, f, t)) in rows.enumerate() {
    let y = i * rh + rh / 2
    lbl(lw - 7pt, y, name, at: right + horizon)
    bx(lw, y - bh / 2, v * k, bh, fill: f)
    lbl(lw + v * k + 5pt, y, t, at: left + horizon, fill: if f == hatch-red { red } else if f == hatch { green } else { ink })
  }
  ln((lw, 0pt), (lw, rows.len() * rh), stroke: 0.8pt + ink)
})
// Side-by-side stacked columns. Each column: (name, ((value, label, fill, colour), ...)). Bottom part first.
#let colunas(cols, height: 130pt, max: none, gap: 26pt, pad-x: 12pt) = canvas(height + 34pt, {
  let base = height + 6pt
  let tot = cols.map(c => c.at(1).map(p => p.at(0)).sum())
  let k = height / (if max == none { calc.max(..tot) } else { max })
  let w = (column-width - 2 * pad-x - gap * (cols.len() - 1)) / cols.len()
  for (i, (name, parts)) in cols.enumerate() {
    let x = pad-x + i * (w + gap)
    let y = base
    for (v, l, f, c) in parts {
      let h = v * k
      bx(x, y - h, w, h, fill: f)
      if l != none { lbl(x + w / 2, y - h / 2, if f == none { l } else { box(fill: paper, outset: 1.8pt, l) }, fill: c, size: 8.9pt) }
      y -= h
    }
    lbl(x + w / 2, base + 5pt, name, at: center + top)
  }
  ln((0pt, base), (column-width, base), stroke: 0.8pt + ink)
})

// Two bars per row, one above the other: (label, first value, second value, text 1, text 2). The second is the green one.
#let pares(rows, lw: 78pt, bh: 12pt, gap: 13pt, max: none, end: 48pt, nomes: none, cheio: hatch) = {
  let rh = 2 * bh + 3pt + gap
  let top-y = if nomes == none { 0pt } else { 22pt }
  canvas(top-y + rows.len() * rh, {
    let m = if max == none { calc.max(..rows.map(r => calc.max(r.at(1), r.at(2)))) } else { max }
    let k = (column-width - lw - end) / m
    let tint = if cheio == hatch-red { red } else { green }
    if nomes != none {
      bx(lw, 2pt, 10pt, 8pt)
      lbl(lw + 14pt, 6pt, nomes.at(0), at: left + horizon, size: 9pt)
      bx(lw + 82pt, 2pt, 10pt, 8pt, fill: cheio)
      lbl(lw + 96pt, 6pt, nomes.at(1), at: left + horizon, size: 9pt, fill: tint)
    }
    for (i, (name, a, b, ta, tb)) in rows.enumerate() {
      let y = top-y + i * rh + gap / 2
      lbl(lw - 7pt, y + bh + 1.5pt, name, at: right + horizon)
      bx(lw, y, a * k, bh)
      lbl(lw + a * k + 5pt, y + bh / 2, ta, at: left + horizon)
      bx(lw, y + bh + 3pt, b * k, bh, fill: cheio)
      lbl(lw + b * k + 5pt, y + 1.5 * bh + 3pt, tb, at: left + horizon, fill: tint)
    }
    ln((lw, top-y), (lw, top-y + rows.len() * rh), stroke: 0.8pt + ink)
  })
}

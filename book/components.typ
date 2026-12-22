// The words of the book: chapters, rules, sums, tables, steps.
#import "theme.typ": *

#let section-no = counter("section")
#let rule-no = counter("rule")
#let two(n) = if n < 10 { "0" + str(n) } else { str(n) }

// Opens a chapter with a three-line title. The middle line is the green one.
// `numero` and `resumo` feed the contents page.
#let chapter(before, key, after, part: none, size: 41pt, numero: none, resumo: none) = {
  pagebreak(weak: true)
  section-no.update(0)
  let full = [#before #key #after]
  place(top + center, scope: "parent", float: true, dy: -title-lift, clearance: -title-lift, block(
    width: 100%,
    fill: paper,
    inset: (bottom: 16pt),
    {
      // The white block hides the column rule behind the title.
      line(length: 100%, stroke: hair)
      if part != none { v(12pt, weak: true); align(center, tracked(part, fill: green, size: 7.8pt)) }
      v(if part != none { 17pt } else { 21pt }, weak: true)
      show heading: it => {
        set text(size: size, weight: "regular", hyphenate: false, top-edge: "cap-height", bottom-edge: "baseline")
        set par(justify: false)
        set align(center)
        stack(spacing: size * 0.47, ..(before, text(style: "italic", fill: green, key), after).filter(x => x != none))
      }
      heading(level: 1, full)
      v(22pt, weak: true)
      line(length: 100%, stroke: hair)
    },
  ))
  [#metadata((title: full, before: before, key: key, after: after, part: part, numero: numero, resumo: resumo)) <chapter-start>]
}

// Splits content into words so the drop cap knows where its three lines end.
#let _words(body) = {
  let kids = if body.has("children") { body.children } else { (body,) }
  let out = ()
  for k in kids {
    if k.func() == text {
      let parts = k.text.split(" ")
      for (i, w) in parts.enumerate() {
        if i > 0 { out.push([ ]) }
        if w != "" { out.push(text(w)) }
      }
    } else { out.push(k) }
  }
  out
}

// #abertura("Q")[uase toda a gente...] sets a three-line drop cap.
#let abertura(letter, body) = layout(area => {
  let cap = text(size: 58pt, top-edge: "cap-height", bottom-edge: "baseline", letter)
  let indent = measure(cap).width + 6pt
  let words = _words(body)
  let tall(n) = measure(width: area.width - indent, words.slice(0, n).join()).height
  let limit = measure(width: area.width - indent, [x\ x\ x]).height + 1pt
  let n = words.len()
  while n > 1 and tall(n) > limit { n -= 1 }
  let done = n == words.len()
  block(below: if done { par-gap } else { leading }, grid(
    columns: (indent, 1fr),
    move(dy: 1.6pt, cap),
    { words.slice(0, n).join(); if not done { linebreak(justify: true) } },
  ))
  if not done { words.slice(n).join() }
})

#let _rule-box(kicker, body, colour: green) = block(
  width: 100%,
  breakable: false,
  above: 19pt,
  below: 21pt,
  stroke: (top: hair, bottom: hair),
  inset: (top: 9pt, bottom: 11pt, x: 3pt),
  align(center, {
    tracked(kicker, fill: colour, size: 7.8pt, tracking: 0.26em)
    v(9pt, weak: true)
    set par(justify: false, leading: 6.8pt)
    text(weight: "bold", style: "italic", hyphenate: false, body)
  }),
)

// One rule per section. They are numbered and collected at the end of the book.
#let regra(body) = {
  rule-no.step()
  [#metadata(body) <rule>]
  context _rule-box("Regra " + str(rule-no.get().first()), body)
}
#let aviso(body, titulo: "Atenção") = _rule-box(titulo, body, colour: red)

// Sums in italic, one per line. `caixa: true` puts the important one in a box.
#let conta(..lines, caixa: false) = block(width: 100%, breakable: false, above: 17pt, below: 18pt, {
  set text(size: 12.2pt, style: "italic", hyphenate: false)
  set par(justify: false, leading: 7.6pt)
  let body = align(center, lines.pos().join(linebreak()))
  if caixa { pad(x: 8pt, rect(width: 100%, stroke: hair, inset: (x: 6pt, y: 9pt), body)) } else { body }
})

#let legenda(body) = text(size: 8.7pt, style: "italic", hyphenate: false, body)

#let tabela(columns: auto, align: auto, total: false, nota: none, header, ..rows) = {
  let n = header.len()
  let cols = if columns == auto { (1fr,) + (auto,) * (n - 1) } else { columns }
  let al = if align == auto { (left,) + (right,) * (n - 1) } else { align }
  let rows = rows.pos()
  block(width: 100%, breakable: false, above: 17pt, below: 18pt, {
    set text(size: 10.2pt, hyphenate: false)
    set par(justify: false, leading: 5.4pt)
    table(
      columns: cols,
      align: (x, y) => al.at(x) + if y == 0 { bottom } else { top },
      stroke: none,
      inset: (x, y) => (
        left: if x == 0 { 3pt } else { 5pt },
        right: if x == n - 1 { 3pt } else { 5pt },
        top: if y == 0 { 5.5pt } else { 5pt },
        bottom: if y == 0 { 5.5pt } else { 4.4pt },
      ),
      fill: (_, y) => if y == 0 { gray },
      table.hline(stroke: hair),
      table.header(..header.map(c => smallcaps(c))),
      table.hline(stroke: hair),
      ..rows.slice(0, if total { -1 } else { rows.len() }).flatten(),
      ..if total { (table.hline(stroke: 0.4pt + faint), ..rows.last().map(c => strong(c))) },
      table.hline(stroke: hair),
    )
    if nota != none {
      v(5pt, weak: true)
      std.align(center, legenda(nota))
    }
  })
}

#let figura(body, nota: none, flutua: none) = {
  let it = block(width: 100%, breakable: false, above: 18pt, below: 19pt, {
    align(center, body)
    if nota != none {
      v(7pt, weak: true)
      set par(justify: false, leading: 4.6pt)
      align(center, legenda(nota))
    }
  })
  if flutua == none { it } else { place(flutua, float: true, clearance: 21pt, it) }
}

// Numbered steps with green italic numerals.
#let passos(..items) = block(above: 15pt, below: 17pt, grid(
  columns: (17pt, 1fr),
  row-gutter: 11pt,
  ..items.pos().enumerate().map(((i, it)) => (
    text(size: 12.6pt, style: "italic", fill: green, str(i + 1)),
    it,
  )).flatten(),
))

// Closes a chapter: a full-width strip of tick boxes at the foot of the page.
#let _tick(it) = grid(
  columns: (15pt, 1fr),
  box(width: 7.5pt, height: 7.5pt, stroke: 0.7pt + green),
  { set par(justify: false); it },
)
#let hoje(titulo: [Faz isto hoje], ..items) = {
  let items = items.pos()
  let half = calc.ceil(items.len() / 2)
  place(bottom + center, scope: "parent", float: true, clearance: 16pt, block(
    width: 100%,
    fill: paper,
    stroke: (top: hair, bottom: hair),
    inset: (top: 11pt, bottom: 13pt),
    {
      align(center, tracked(titulo, fill: green, size: 7.8pt, tracking: 0.26em))
      v(12pt, weak: true)
      set align(top + left)
      grid(
        columns: (1fr, 1fr),
        column-gutter: gutter,
        stack(spacing: 9.5pt, ..items.slice(0, half).map(_tick)),
        stack(spacing: 9.5pt, ..items.slice(half).map(_tick)),
      )
    },
  ))
}

// Working tables to fill in by hand. `linha` is an empty answer line.
#let linha = box(width: 1fr, height: 9pt, stroke: (bottom: 0.45pt + faint))
#let _folha(titulo, columns, header, rows) = {
  align(center, tracked(titulo, fill: green, size: 7.8pt, tracking: 0.26em))
  v(9pt, weak: true)
  set align(left)
  set text(size: 10.2pt, hyphenate: false)
  set par(justify: false, leading: 5.4pt)
  table(
    columns: if columns == auto { (1fr,) * header.len() } else { columns },
    stroke: none,
    inset: (x, y) => (x: 5pt, top: if y == 0 { 5.5pt } else { 7pt }, bottom: if y == 0 { 5.5pt } else { 3pt }),
    fill: (_, y) => if y == 0 { gray },
    table.hline(stroke: hair),
    ..header.map(c => smallcaps(c)),
    table.hline(stroke: hair),
    ..rows.flatten(),
    v(1pt),
    table.hline(stroke: hair),
  )
}
// Full width, at the foot of the page.
#let folha(titulo, columns: auto, header, ..rows) = place(
  bottom + center,
  scope: "parent",
  float: true,
  clearance: 0pt,
  block(width: 100%, fill: paper, inset: (top: 20pt), _folha(titulo, columns, header, rows.pos())),
)
// One column wide, in the flow of the text.
#let folha-coluna(titulo, columns: auto, header, ..rows) = block(
  width: 100%,
  breakable: false,
  above: 24pt,
  below: 20pt,
  _folha(titulo, columns, header, rows.pos()),
)

#let verifica(..items) = block(above: 14pt, below: 17pt, stack(spacing: 9.5pt, ..items.pos().map(_tick)))

#let fim(body) = block(above: 16pt, width: 100%, {
  set par(justify: false, leading: 4.6pt)
  align(center, legenda(body))
})

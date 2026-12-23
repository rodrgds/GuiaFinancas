// The words of the book: chapters, rules, sums, tables, steps.
#import "theme.typ": *

#let section-no = counter("section")
#let rule-no = counter("rule")
#let two(n) = if n < 10 { "0" + str(n) } else { str(n) }

// Opens a chapter with a three-line title. The middle line is the green one.
// `numero` and `resumo` feed the contents page.
// `id` is how other chapters point here: #cap("reserva").
#let chapter(before, key, after, part: none, size: 41pt, numero: none, resumo: none, id: none) = {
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
  [#metadata((title: full, before: before, key: key, after: after, part: part, numero: numero, resumo: resumo, id: id)) <chapter-start>]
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

// `ar` adds room above and below each row, for tables that own the page.
#let tabela(columns: auto, align: auto, total: false, nota: none, tamanho: 10.2pt, ar: 0pt, header, ..rows) = {
  let n = header.len()
  let cols = if columns == auto { (1fr,) + (auto,) * (n - 1) } else { columns }
  let al = if align == auto { (left,) + (right,) * (n - 1) } else { align }
  let rows = rows.pos()
  block(width: 100%, breakable: false, above: 17pt, below: 18pt, {
    set text(size: tamanho, hyphenate: false)
    set par(justify: false, leading: 5.4pt)
    table(
      columns: cols,
      align: (x, y) => al.at(x) + if y == 0 { bottom } else { top },
      stroke: none,
      inset: (x, y) => (
        left: if x == 0 { 3pt } else { 5pt },
        right: if x == n - 1 { 3pt } else { 5pt },
        top: if y == 0 { 5.5pt } else { 5pt + ar },
        bottom: if y == 0 { 5.5pt } else { 4.4pt + ar },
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

// "capítulo 3", linked. `#cap("reserva", so: true)` gives just the number.
#let cap(id, so: false) = context {
  let m = query(<chapter-start>).find(m => m.value.at("id", default: none) == id)
  let n = if m == none { text(fill: red)[?#id?] } else { str(m.value.numero) }
  let body = if so { n } else { [capítulo~#n] }
  if m == none { body } else { link(m.location(), body) }
}

// Under a chapter title: what it is worth, how long it takes, where it is done.
#let ficha(vale: none, demora: none, onde: none) = place(top + center, scope: "parent", float: true, clearance: 15pt, block(
  width: 100%,
  fill: paper,
  stroke: (bottom: hair),
  inset: (top: 0pt, bottom: 11pt),
  {
    let cells = (("Quanto vale", vale), ("Quanto demora", demora), ("Onde se faz", onde)).filter(c => c.at(1) != none)
    set par(justify: false, leading: 4.8pt)
    grid(
      columns: (1fr,) * cells.len(),
      column-gutter: 12pt,
      ..cells.map(((k, what)) => align(center, {
        tracked(k, fill: green, size: 7.2pt)
        v(7pt, weak: true)
        text(size: 11.4pt, style: "italic", hyphenate: false, what)
      })),
    )
  },
))

// A tip worth money. `euros` is the number used to rank the list at the back.
#let dica(titulo, vale: none, euros: 0, demora: none, body) = {
  [#metadata((titulo: titulo, vale: vale, euros: euros)) <dica>]
  block(width: 100%, breakable: false, above: 18pt, below: 19pt, fill: gray, inset: (x: 9pt, top: 9pt, bottom: 10pt), {
    set par(justify: false, leading: 6pt, spacing: 8pt)
    grid(
      columns: (1fr, auto),
      column-gutter: 8pt,
      align: (left + bottom, right + bottom),
      tracked([Dica] + if demora != none { [ · #demora] }, fill: green, size: 7.2pt),
      if vale != none { text(size: 14.5pt, style: "italic", fill: green, hyphenate: false, vale) },
    )
    v(8pt, weak: true)
    text(weight: "bold", hyphenate: false, titulo)
    v(6pt, weak: true)
    text(size: 10.2pt, body)
  })
}

// What only works this way in Portugal. The little flag is green and red, like the book.
#let bandeira = box(baseline: 0.6pt, stack(dir: ltr, rect(width: 4.6pt, height: 7pt, fill: green), rect(width: 6.9pt, height: 7pt, fill: red)))
#let soca(body, titulo: "Só cá") = block(width: 100%, breakable: false, above: 18pt, below: 19pt, stroke: (left: 2pt + green), inset: (left: 10pt, y: 3pt), {
  set par(justify: false, leading: 6.4pt, spacing: 9pt)
  bandeira
  h(6pt)
  tracked(titulo, fill: green, size: 7.6pt, tracking: 0.24em)
  v(8pt, weak: true)
  body
})

// The clicks, in order: #caminho[Portal das Finanças][Cidadãos][Entregar][IRS]
#let caminho(..passos) = block(width: 100%, breakable: false, above: 13pt, below: 14pt, {
  set par(justify: false, leading: 6.6pt)
  set text(size: 10.4pt, hyphenate: false)
  passos.pos().map(p => text(style: "italic", p)).join([#h(4pt)#text(fill: green, "›")#h(4pt)])
})

// A page of a public site, framed. `marcas` are (x%, y%) numbered points; `chaves` explains them.
#let ecra(ficheiro, site: none, data: none, marcas: (), chaves: (), nota: none, recorte: none) = figura(
  {
    set text(hyphenate: false)
    block(width: 100%, stroke: hair, clip: true, {
      if site != none {
        block(width: 100%, fill: gray, inset: (x: 7pt, y: 4.5pt), below: 0pt, stroke: (bottom: hair), align(left, {
          for _ in range(3) { box(baseline: -0.6pt, circle(radius: 1.9pt, stroke: 0.5pt + faint)); h(2.6pt) }
          h(4pt)
          text(size: 8.2pt, style: "italic", site)
        }))
      }
      let img = image("/assets/ecras/" + ficheiro, width: 100%)
      let shot = if recorte == none { img } else { box(width: 100%, height: recorte, clip: true, img) }
      block(above: 0pt, below: 0pt, {
        shot
        for (i, (x, y)) in marcas.enumerate() {
          place(top + left, dx: x - 7pt, dy: y - 7pt, circle(radius: 7pt, fill: red, stroke: 1pt + white, inset: 0pt, align(center + horizon, text(size: 8.6pt, fill: white, weight: "bold", top-edge: "cap-height", bottom-edge: "baseline", str(i + 1)))))
        }
      })
    })
    if chaves.len() > 0 {
      v(7pt, weak: true)
      set align(left)
      set par(justify: false, leading: 4.8pt)
      set text(size: 9.4pt)
      grid(columns: (13pt, 1fr), row-gutter: 5pt, ..chaves.enumerate().map(((i, c)) => (text(fill: red, weight: "bold", str(i + 1)), c)).flatten())
    }
  },
  nota: nota + if data != none { [ Página pública, vista em #data.] },
)

// Question and answer pairs, for the doubts everybody has.
#let perguntas(..pares) = block(above: 14pt, below: 17pt, {
  set par(justify: false)
  for (q, r) in pares.pos() {
    block(above: 12pt, below: 5.5pt, sticky: true, text(weight: "bold", style: "italic", q))
    block(above: 0pt, below: 12pt, r)
  }
})

// Opens a part: one 1900 cartoon, one sentence and the chapters inside.
#let parte(numero, titulo, ficheiro, legenda-arte, body) = {
  pagebreak(weak: true)
  [#metadata((title: none, numero: none, part: titulo)) <chapter-start>]
  page(columns: 1, header: none, footer: none, background: none, margin: (x: margin-x, top: 11mm, bottom: 11mm), {
    set par(justify: false)
    line(length: 100%, stroke: hair)
    v(12pt, weak: true)
    align(center, tracked("Parte " + numero, fill: green, size: 8.6pt))
    v(24pt, weak: true)
    align(center, text(size: 66pt, style: "italic", fill: green, top-edge: "cap-height", bottom-edge: "baseline", titulo))
    v(26pt, weak: true)
    line(length: 100%, stroke: hair)
    v(16pt, weak: true)
    align(center, block(width: 82%, { set text(size: 13pt); set par(leading: 7.4pt); body }))
    v(1fr)
    align(center, block(stroke: hair, clip: true, image("/assets/arte/" + ficheiro, height: 104mm)))
    v(8pt, weak: true)
    align(center, legenda(legenda-arte))
    v(1fr)
    line(length: 100%, stroke: hair)
    v(11pt, weak: true)
    context {
      let caps = query(<chapter-start>).filter(m => m.value.at("part", default: none) == "Parte " + numero + " · " + titulo and m.value.numero != none)
      set text(size: 10.4pt, hyphenate: false)
      grid(
        columns: (1fr, 1fr),
        column-gutter: gutter,
        row-gutter: 7pt,
        ..caps.map(m => link(m.location(), grid(columns: (18pt, 1fr, auto), column-gutter: (0pt, 6pt), text(style: "italic", fill: green, str(m.value.numero)), m.value.title, str(counter(page).at(m.location()).first())))),
      )
    }
  })
}

// A document drawn from scratch, with numbered points: a payslip, an energy bill, a loan sheet.
// Rows are (label, value) or (label, value, n), where `n` is the number of a point. A row with one item is a heading.
#let papel(titulo, canto: none, chaves: (), nota: none, ..linhas) = figura(
  {
    set text(size: 9.4pt, hyphenate: false)
    set par(justify: false, leading: 4.4pt)
    let mark(n) = box(width: 11pt, height: 11pt, baseline: 2.2pt, circle(radius: 5.5pt, fill: red, inset: 0pt, align(center + horizon, text(size: 7.6pt, fill: white, weight: "bold", top-edge: "cap-height", bottom-edge: "baseline", str(n)))))
    block(width: 100%, stroke: hair, fill: white, inset: (x: 9pt, top: 9pt, bottom: 8pt), align(left, {
      grid(columns: (1fr, auto), column-gutter: 6pt, align: (left + bottom, right + bottom), text(size: 11.4pt, weight: "bold", titulo), text(size: 8.6pt, style: "italic", canto))
      v(6pt, weak: true)
      line(length: 100%, stroke: hair)
      v(5pt, weak: true)
      grid(
        columns: (14pt, 1fr, auto),
        inset: (x: 0pt, y: 3.4pt),
        align: (left + horizon, left + horizon, right + horizon),
        ..linhas.pos().map(r => if type(r) != array or r.len() == 1 {
          (grid.cell(colspan: 3, fill: gray, inset: (x: 4pt, y: 3.6pt), tracked(if type(r) == array { r.first() } else { r }, size: 6.8pt)),)
        } else { (if r.len() > 2 { mark(r.at(2)) }, r.at(0), r.at(1)) }).flatten(),
      )
    }))
    if chaves.len() > 0 {
      v(7pt, weak: true)
      set align(left)
      set par(justify: false, leading: 4.8pt)
      grid(columns: (15pt, 1fr), row-gutter: 5pt, ..chaves.enumerate().map(((i, c)) => (text(fill: red, weight: "bold", str(i + 1)), c)).flatten())
    }
  },
  nota: nota,
)

// Words ready to copy and send.
#let guiao(titulo, body) = block(width: 100%, breakable: false, above: 18pt, below: 19pt, stroke: 0.6pt + green, inset: (x: 10pt, top: 10pt, bottom: 11pt), {
  set par(justify: false, leading: 6.2pt, spacing: 8pt)
  tracked([Copia e envia], fill: green, size: 7.2pt, tracking: 0.24em)
  v(7pt, weak: true)
  text(weight: "bold", hyphenate: false, titulo)
  v(6pt, weak: true)
  text(size: 10.4pt, style: "italic", body)
})

// A page without columns: a full-width title, a line of text and a wide table.
#let larga(before, key, after, resumo: none, intro: none, size: 36pt, body) = {
  pagebreak(weak: true)
  page(columns: 1, background: none, {
    [#metadata((title: [#before #key #after], numero: none, part: none, resumo: resumo)) <chapter-start>]
    v(-title-lift)
    line(length: 100%, stroke: hair)
    v(20pt, weak: true)
    align(center, text(size: size, top-edge: "cap-height", bottom-edge: "baseline", hyphenate: false)[#before #text(style: "italic", fill: green, key) #after])
    v(20pt, weak: true)
    line(length: 100%, stroke: hair)
    if intro != none { v(13pt, weak: true); align(center, block(width: 78%, { set par(justify: false); intro })) }
    v(14pt, weak: true)
    body
  })
}
// "p. 41", linked to the opening of a chapter.
#let pag(id) = context {
  let m = query(<chapter-start>).find(m => m.value.at("id", default: none) == id)
  if m == none { [?] } else { link(m.location(), text(fill: green, style: "italic", str(counter(page).at(m.location()).first()))) }
}
#let pags(..ids) = ids.pos().map(pag).join([, ])

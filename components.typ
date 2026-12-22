#import "theme.typ": body-fonts, display-fonts, palette, radius, space

#let part-counter = counter("book-part")
#let chapter-counter = counter("book-chapter")

#let two-digit(value) = if value < 10 {
  "0" + str(value)
} else {
  str(value)
}

#let _kind-styles = (
  note: (
    label: "NOTA",
    accent: palette.blue,
    fill: palette.blue-soft,
  ),
  action: (
    label: "FAZ AGORA",
    accent: palette.accent-dark,
    fill: palette.accent-soft,
  ),
  warning: (
    label: "ATENÇÃO",
    accent: palette.amber,
    fill: palette.amber-soft,
  ),
  danger: (
    label: "RISCO",
    accent: palette.red,
    fill: palette.red-soft,
  ),
  example: (
    label: "EXEMPLO",
    accent: palette.violet,
    fill: palette.violet-soft,
  ),
  check: (
    label: "CONFIRMA",
    accent: palette.accent,
    fill: palette.gray-soft,
  ),
)

#let pill(body, fill: palette.accent-soft, ink: palette.accent-dark) = text(
  font: display-fonts,
  size: 7.2pt,
  weight: "semibold",
  tracking: 0.06em,
  fill: ink,
  body,
)

#let callout(kind: "note", title: none, body) = {
  let style = _kind-styles.at(kind, default: _kind-styles.note)
  let label = if title == none { style.label } else { title }

  block(
    breakable: false,
    width: 100%,
    above: 18pt,
    below: 18pt,
  )[
    #set par(justify: false)
    #line(length: 18mm, stroke: 1.4pt + style.accent)
    #v(6pt)
    #text(
      font: display-fonts,
      size: 7.4pt,
      weight: "bold",
      tracking: 0.08em,
      fill: style.accent,
    )[#label]
    #v(6pt)
    #set text(size: 9.8pt, fill: palette.text)
    #set par(leading: 0.56em, spacing: 6pt)
    #body
  ]
}

#let note = callout.with(kind: "note")
#let action = callout.with(kind: "action")
#let warning = callout.with(kind: "warning")
#let danger = callout.with(kind: "danger")
#let example = callout.with(kind: "example")
#let check = callout.with(kind: "check")

#let part(title, deck: none, chapters: ()) = {
  pagebreak(weak: true)
  set page(header: none, footer: none, fill: palette.paper)
  part-counter.step()

  block(
    width: 100%,
    height: 195mm,
  )[
    #set par(justify: false)
    #context {
      let n = part-counter.get().first()
      text(
        font: display-fonts,
        size: 54pt,
        weight: "bold",
        fill: palette.accent-soft,
      )[
        #two-digit(n)
      ]
    }

    #v(14mm)
    #text(
      font: display-fonts,
      size: 8pt,
      weight: "bold",
      tracking: 0.13em,
      fill: palette.accent-dark,
    )[PARTE]
    #v(8pt)
    #heading(level: 1, outlined: true)[#title]

    #if deck != none {
      v(6mm)
      text(
        font: body-fonts,
        size: 14pt,
        weight: "regular",
        fill: palette.ink-2,
      )[#deck]
    }

    #v(1fr)
    #if chapters.len() > 0 {
      line(length: 100%, stroke: 0.8pt + palette.line)
      v(6mm)
      context {
        let first = chapter-counter.get().first()
        grid(
          columns: (auto, 1fr),
          column-gutter: 10pt,
          row-gutter: 6pt,
          ..chapters.enumerate().map(((i, item)) => (
            text(
              font: display-fonts,
              size: 8pt,
              weight: "bold",
              fill: palette.accent,
            )[#two-digit(first + i + 1)],
            text(
              font: body-fonts,
              size: 9.5pt,
              fill: palette.text,
            )[#item],
          )).flatten(),
        )
      }
    }
  ]
  pagebreak()
}

#let chapter(
  title,
  deck,
  read-time: "8 min",
  goals: (),
) = {
  pagebreak(weak: true)
  chapter-counter.step()
  heading(level: 2, outlined: true)[#title]

  grid(
    columns: (1fr, auto),
    gutter: 14pt,
    align: (left, top),
    [
      #set par(justify: false)
      #text(
        font: body-fonts,
        size: 12.2pt,
        weight: "regular",
        fill: palette.ink-2,
      )[#deck]
    ],
    [#pill([#read-time de leitura], ink: palette.muted)],
  )

  if goals.len() > 0 {
    v(10mm)
    grid(
      columns: (31mm, 1fr),
      gutter: 9mm,
      align: (left, top),
      text(
        font: display-fonts,
        size: 7.4pt,
        weight: "bold",
        tracking: 0.09em,
        fill: palette.accent-dark,
      )[NO FIM, VAIS CONSEGUIR],
      [
        #set text(size: 9.3pt)
        #set list(marker: [#text(fill: palette.accent)[•]], indent: 10pt, spacing: 3pt)
        #for goal in goals {
          [- #goal]
        }
      ],
    )
  }
  v(11mm)
}

#let lead(body) = block(
  above: 0pt,
  below: 20pt,
)[
  #set text(size: 11.2pt, fill: palette.ink-2)
  #set par(leading: 0.56em, spacing: 7pt)
  #body
]

#let metric(value, label, detail: none, accent: palette.accent) = block(
  width: 100%,
  stroke: (top: 0.8pt + palette.line),
  inset: (top: 8pt),
)[
  #text(
    font: display-fonts,
    size: 17pt,
    weight: "bold",
    fill: accent,
  )[#value]
  #v(2pt)
  #text(font: body-fonts, size: 8.6pt, weight: "bold", fill: palette.text)[#label]
  #if detail != none {
    v(3pt)
    text(font: body-fonts, size: 7.8pt, fill: palette.muted)[#detail]
  }
]

#let metric-row(..items) = grid(
  columns: (1fr,) * items.pos().len(),
  gutter: 8pt,
  ..items.pos(),
)

#let data-table(
  columns: none,
  header: none,
  rows: none,
  align: left,
  compact: false,
  note: none,
) = {
  let body-cells = rows.flatten()

  figure(
    kind: table,
    supplement: [Tabela],
    block(
      width: 100%,
    )[
      #set text(size: if compact { 8pt } else { 8.7pt })
      #set par(justify: false)
      #table(
        columns: columns,
        align: align,
        stroke: (x: none, y: 0.45pt + palette.line),
        fill: (_, y) => if y == 0 { palette.accent-soft },
        inset: (x: 7pt, y: if compact { 5pt } else { 6.5pt }),
        table.header(
          ..header.map(cell => text(
            font: display-fonts,
            size: if compact { 7.3pt } else { 7.8pt },
            weight: "bold",
            fill: palette.accent-dark,
            cell,
          )),
        ),
        ..body-cells,
      )
      #if note != none {
        v(5pt)
        text(size: 7.5pt, fill: palette.muted)[#note]
      }
    ],
  )
}

#let bar-chart(
  bars: (),
  max-value: 1,
  value-suffix: "",
  note: none,
) = {
  block(
    breakable: false,
    width: 100%,
    above: 18pt,
    below: 18pt,
  )[
    #for bar in bars {
      grid(
        columns: (31mm, 1fr, 24mm),
        gutter: 7pt,
        align: (left, center, right),
        text(size: 8.4pt, weight: "bold", fill: palette.text)[#bar.label],
        box(
          width: 100%,
          height: 8pt,
          fill: palette.gray-soft,
          radius: 99pt,
        )[
          #box(
            width: (bar.value / max-value) * 100%,
            height: 8pt,
            fill: bar.at("color", default: palette.accent),
            radius: 99pt,
          )
        ],
        text(
          font: display-fonts,
          size: 8.2pt,
          weight: "bold",
          fill: palette.ink,
        )[#bar.display#value-suffix],
      )
      v(7pt)
    }
    #if note != none {
      line(length: 100%, stroke: 0.45pt + palette.line)
      v(6pt)
      text(size: 7.5pt, fill: palette.muted)[#note]
    }
  ]
}

#let stacked-bar(items, total, note: none) = {
  block(
    width: 100%,
    above: 18pt,
    below: 18pt,
  )[
    #grid(
      columns: items.map(item => item.value / total * 1fr),
      gutter: 1pt,
      ..items.map(item => box(
        width: 100%,
        height: 17pt,
        fill: item.color,
        radius: radius.sm,
      )),
    )
    #v(8pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 12pt,
      row-gutter: 5pt,
      ..items.map(item => [
        #box(width: 7pt, height: 7pt, fill: item.color, radius: 2pt)
        #h(5pt)
        #text(size: 8pt, weight: "bold")[#item.label]
        #h(3pt)
        #text(size: 8pt, fill: palette.muted)[#item.display]
      ]),
    )
    #if note != none {
      v(7pt)
      text(size: 7.5pt, fill: palette.muted)[#note]
    }
  ]
}

#let formula-card(title, formula, body: none) = block(
  breakable: false,
  width: 100%,
  above: 20pt,
  below: 20pt,
)[
  #set par(justify: false)
  #line(length: 18mm, stroke: 1.5pt + palette.accent)
  #v(7pt)
  #grid(
    columns: (31mm, 1fr),
    gutter: 9mm,
    align: (left, top),
    text(
      font: display-fonts,
      size: 7.7pt,
      weight: "bold",
      tracking: 0.08em,
      fill: palette.accent-dark,
    )[#title],
    [
      #text(font: display-fonts, size: 13.2pt, weight: "bold", fill: palette.ink)[#formula]
      #if body != none {
        v(6pt)
        text(size: 8.8pt, fill: palette.muted)[#body]
      }
    ],
  )
]

#let checklist(title: "Lista de controlo", items: ()) = block(
  breakable: false,
  width: 100%,
  above: 20pt,
  below: 20pt,
)[
  #set par(justify: false)
  #line(length: 18mm, stroke: 1.2pt + palette.accent)
  #v(7pt)
  #text(
    font: display-fonts,
    size: 8pt,
    weight: "bold",
    tracking: 0.07em,
    fill: palette.ink,
  )[#title]
  #v(6pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 7pt,
    row-gutter: 5pt,
    ..items.map(item => (
      text(size: 10pt, fill: palette.accent)[□],
      text(size: 8.8pt, fill: palette.text)[#item],
    )).flatten(),
  )
]

#let decision-cards(cards) = grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  ..cards.map(card => block(
    width: 100%,
    stroke: (top: 1pt + card.at("accent", default: palette.accent)),
    inset: (top: 9pt),
  )[
    #set par(justify: false)
    #text(
      font: display-fonts,
      size: 8.5pt,
      weight: "bold",
      fill: card.at("accent", default: palette.accent-dark),
    )[#card.title]
    #v(4pt)
    #text(size: 8.5pt, fill: palette.text)[#card.body]
  ]),
)

#let chapter-end(essential, actions: ()) = {
  v(8mm)
  block(
    breakable: false,
    width: 100%,
    stroke: (top: 1pt + palette.ink),
    inset: (top: 11pt),
  )[
    #set par(justify: false)
    #grid(
      columns: if actions.len() > 0 { (1.05fr, 0.95fr) } else { (1fr,) },
      gutter: 15pt,
      [
        #text(
          font: display-fonts,
          size: 7.6pt,
          weight: "bold",
          tracking: 0.1em,
          fill: palette.accent-dark,
        )[O ESSENCIAL]
        #v(5pt)
        #grid(
          columns: (auto, 1fr),
          column-gutter: 6pt,
          row-gutter: 3.5pt,
          ..essential.map(item => (
            text(size: 8pt, fill: palette.accent)[•],
            text(size: 8.5pt, fill: palette.text)[#item],
          )).flatten(),
        )
      ],
      ..if actions.len() > 0 {
        (
          [
            #text(
              font: display-fonts,
              size: 7.6pt,
              weight: "bold",
              tracking: 0.08em,
              fill: palette.accent-dark,
            )[TRÊS AÇÕES]
            #v(5pt)
            #grid(
              columns: (auto, 1fr),
              column-gutter: 6pt,
              row-gutter: 3.5pt,
              ..actions.enumerate().map(((i, item)) => (
                text(
                  font: display-fonts,
                  size: 7.6pt,
                  weight: "bold",
                  fill: palette.accent,
                )[#(i + 1)],
                text(size: 8.4pt, fill: palette.text)[#item],
              )).flatten(),
            )
          ],
        )
      } else {
        ()
      },
    )
  ]
}

#let photo-card(
  path,
  kicker: "EM CONTEXTO",
  caption: none,
  tint: palette.peach-soft,
) = block(
  breakable: false,
  width: 100%,
  above: 18pt,
  below: 20pt,
)[
  #image(path, width: 100%)
  #v(7pt)
  #text(
    font: display-fonts,
    size: 7.2pt,
    weight: "bold",
    tracking: 0.09em,
    fill: palette.accent-dark,
  )[#kicker]
  #if caption != none {
    v(3pt)
    text(size: 8pt, fill: palette.muted)[#caption]
  }
]

#let decision-flow(
  first,
  second,
  third,
  fourth,
) = block(
  breakable: false,
  width: 100%,
  above: 18pt,
  below: 20pt,
)[
  #set par(justify: false)
  #grid(
    columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
    gutter: 5pt,
    align: (left, center, left, center, left, center, left),
    block(stroke: (top: 1pt + palette.line), inset: (top: 7pt))[#first],
    text(font: display-fonts, size: 12pt, weight: "bold", fill: palette.accent)[→],
    block(stroke: (top: 1pt + palette.line), inset: (top: 7pt))[#second],
    text(font: display-fonts, size: 12pt, weight: "bold", fill: palette.accent)[→],
    block(stroke: (top: 1pt + palette.line), inset: (top: 7pt))[#third],
    text(font: display-fonts, size: 12pt, weight: "bold", fill: palette.accent)[→],
    block(stroke: (top: 1pt + palette.accent), inset: (top: 7pt))[#fourth],
  )
]

#let risk-ladder(rows: ()) = block(
  breakable: false,
  width: 100%,
  above: 18pt,
  below: 20pt,
)[
  #set par(justify: false)
  #for row in rows {
    grid(
      columns: (34mm, 1fr, 22mm),
      gutter: 7pt,
      align: (left, center, right),
      text(size: 8.2pt, weight: "bold", fill: palette.text)[#row.label],
      box(width: 100%, height: 8pt, fill: palette.gray-soft, radius: 99pt)[
        #box(
          width: row.value * 1%,
          height: 8pt,
          fill: row.at("color", default: palette.accent),
          radius: 99pt,
        )
      ],
      text(font: display-fonts, size: 8pt, weight: "bold", fill: palette.ink)[#row.display],
    )
    v(7pt)
  }
]

#let status-note(body) = block(
  width: 100%,
  stroke: (top: 0.6pt + palette.line, bottom: 0.6pt + palette.line),
  inset: (y: 7pt),
  above: 10pt,
  below: 12pt,
)[
  #text(
    font: display-fonts,
    size: 7.2pt,
    weight: "bold",
    tracking: 0.08em,
    fill: palette.muted,
  )[VERIFICADO EM 30 DE JULHO DE 2026]
  #h(5pt)
  #text(size: 7.8pt, fill: palette.muted)[#body]
]

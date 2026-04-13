#let _admonition-style = (
  note: (label: "Nota", bg: rgb("#edf4ff"), border: rgb("#3b78d8")),
  tip: (label: "Dica", bg: rgb("#ecf8ef"), border: rgb("#2f8f4e")),
  warning: (label: "Atencao", bg: rgb("#fff2e8"), border: rgb("#c85d22")),
  important: (label: "Importante", bg: rgb("#fdf0f0"), border: rgb("#b33a3a")),
  caution: (label: "Cuidado", bg: rgb("#fff7de"), border: rgb("#b08200")),
)

#let _admonition(body, kind: "note", title: none) = {
  let style = _admonition-style.at(kind, default: _admonition-style.note)
  let heading = if title != none { title } else { style.label }

  block(
    breakable: true,
    fill: style.bg,
    stroke: (left: 2pt + style.border),
    radius: 4pt,
    inset: (x: 10pt, y: 8pt),
    above: 10pt,
    below: 10pt,
  )[
    #text(size: 10pt, weight: "bold", fill: style.border)[#heading]
    #v(3pt)
    #body
  ]
}

#let note(body, title: none) = _admonition(body, kind: "note", title: title)
#let info(body, title: none) = _admonition(body, kind: "note", title: title)
#let tip(body, title: none) = _admonition(body, kind: "tip", title: title)
#let warning(body, title: none) = _admonition(body, kind: "warning", title: title)
#let danger(body, title: none) = _admonition(body, kind: "important", title: title)
#let important(body, title: none) = _admonition(body, kind: "important", title: title)
#let caution(body, title: none) = _admonition(body, kind: "caution", title: title)

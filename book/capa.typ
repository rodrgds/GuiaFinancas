#import "components.typ": *
#import "figs/capa.typ": milhao

#page(columns: 1, header: none, footer: none, background: none, margin: (x: margin-x, top: 11mm, bottom: 11mm), {
  set par(justify: false)
  line(length: 100%, stroke: hair)
  v(12pt, weak: true)
  align(center, tracked([Finanças pessoais em Portugal], fill: green, size: 8.6pt))
  v(27pt, weak: true)
  {
    set text(size: 76pt, top-edge: "cap-height", bottom-edge: "baseline", hyphenate: false)
    align(center, stack(spacing: 30pt, [Da mesada], [ao #text(style: "italic", fill: green)[milhão]]))
  }
  v(34pt, weak: true)
  line(length: 100%, stroke: hair)
  v(15pt, weak: true)
  align(center, text(size: 15pt, style: "italic")[Vinte e quatro capítulos, contas pequenas e as regras de cá])
  v(1fr)
  milhao
  v(10pt, weak: true)
  align(center, legenda[
    Ilustração, não previsão. 6% ao ano, sem custos nem impostos. Com inflação de 2%, compraria o que hoje custa cerca de 451 000 €.
  ])
  v(17pt)
  line(length: 100%, stroke: hair)
  v(9pt, weak: true)
  tracked([Rodrigo Dias], size: 8.6pt)
  h(1fr)
  tracked([2.ª edição, para usar em 2027], size: 8.6pt)
})

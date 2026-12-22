#import "components.typ": *

#chapter([Como ler], [este livro], [sem perder tempo])

#abertura("E")[ste guia é para quem vive, trabalha ou estuda em Portugal e quer deixar de adivinhar. Não precisas de saber finanças. Precisas de somar, subtrair, multiplicar e dividir.]

Cada capítulo funciona sozinho. Tem contas pequenas, que podes refazer no telemóvel, e pessoas inventadas com problemas normais. Cada secção acaba com uma *regra*. Se só leres as regras, já levas metade do livro. Estão todas juntas no fim. Nos desenhos, o vermelho marca perdas, dívidas, custos e avisos.

== Por onde começar

Se tens um problema agora, vai direto a ele. Se não tens, começa no capítulo 1 e segue a ordem.

#context {
  let page-of(n) = {
    let m = query(<chapter-start>).find(m => m.value.numero == n)
    if m == none { [?] } else { link(m.location(), text(fill: green, style: "italic", [p. #counter(page).at(m.location()).first()])) }
  }
  tabela(
    columns: (1fr, auto),
    align: (left, right),
    ([O que se passa], [Vai para]),
    ([Não sei quanto me sobra], page-of(1)),
    ([O mês acaba antes do ordenado], page-of(2)),
    ([Um imprevisto deixava-me aflito], page-of(3)),
    ([Tenho prestações em atraso], page-of(4)),
    ([Não percebo o recibo de vencimento], page-of(5)),
    ([Quero começar a investir], page-of(7)),
    ([O banco propôs-me um PPR], page-of(9)),
    ([Recebi uma mensagem suspeita], page-of(11)),
  )
}

== Quem vais conhecer

São inventados, mas os problemas são os de muita gente.

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([Quem], [O que se passa]),
  ([*Marta*], [Deve mais do que tem, e dá a volta]),
  ([*Rui*], [Falha o orçamento por 10 €]),
  ([*Inês*], [Junta quatro meses de reserva]),
  ([*Tiago*], [Tem três dívidas e uma escolha]),
  ([*Joana*], [Passa recibos e nunca ganha o mesmo]),
  ([*Rita*], [Quer saber se o PPR compensa]),
)

== O que este livro não faz

Não te diz em que investir. Não promete rendimentos. Não substitui um contabilista, um advogado ou um mediador quando o teu caso é complicado.

Os exemplos são inventados e estão marcados como *exemplo ilustrativo*. As regras da lei têm um número pequeno, que te leva à fonte oficial no fim do livro.

As taxas, os prazos e os apoios mudam. Esta edição foi revista em *dezembro de 2026* e cada fonte traz a data em que foi consultada. Antes de assinares seja o que for, abre a fonte e vê se ainda é assim.

#regra[Se não consegues refazer a conta, não assines.]

#fim[Informação geral e educativa. Não é aconselhamento financeiro, fiscal ou jurídico.]

// Contents, built from the chapters themselves.
#pagebreak()
#metadata((title: [O que vais encontrar], numero: none)) <chapter-start>
#place(top + center, scope: "parent", float: true, dy: -title-lift, clearance: -title-lift, block(width: 100%, fill: paper, inset: (bottom: 16pt), {
  line(length: 100%, stroke: hair)
  v(20pt, weak: true)
  align(center, text(size: 41pt, top-edge: "cap-height", bottom-edge: "baseline")[O que vais #text(fill: green, style: "italic")[encontrar]])
  v(22pt, weak: true)
  line(length: 100%, stroke: hair)
}))
#context {
  let last = none
  for m in query(<chapter-start>).filter(m => m.value.numero != none) {
    let c = m.value
    if c.part != none and c.part != last {
      if last != none and c.numero == 7 { colbreak() }
      block(above: 22pt, below: 13pt, sticky: true, tracked(c.part, fill: green, size: 7.8pt))
      last = c.part
    }
    block(breakable: false, above: 13pt, below: 13pt, link(m.location(), grid(
      columns: (24pt, 1fr, auto),
      column-gutter: (0pt, 10pt),
      text(size: 15.8pt, style: "italic", fill: green, two(c.numero)),
      {
        set par(justify: false, leading: 5.6pt)
        text(size: 13pt, c.title)
        v(6pt, weak: true)
        text(size: 10pt, style: "italic", c.resumo)
      },
      text(size: 13pt, str(counter(page).at(m.location()).first())),
    )))
  }
}

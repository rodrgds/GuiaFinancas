#import "../components.typ": *

#let blank = line(length: 92%, stroke: 0.5pt + rgb("#9BA9A5"))

#chapter(
  [Ferramentas e fontes],
  [Usa as folhas de trabalho, confirma os termos e abre as fontes antes de decidir.],
  read-time: "5 min",
  goals: (
    [Registar os dados que sustentam uma decisão.],
    [Comparar produtos com os mesmos critérios.],
    [Voltar à fonte oficial quando uma regra mudar.],
  ),
)

=== Modelos práticos

==== Diagnóstico numa página

#data-table(
  columns: (1.35fr, 1fr, 1.65fr),
  header: ([Dado], [Valor], [Onde confirmar]),
  rows: (
    ([Dinheiro disponível], [#blank], [Contas, depósitos e numerário]),
    ([Dívida total], [#blank], [Extratos e mapa de responsabilidades de crédito]),
    ([Rendimento líquido mensal], [#blank], [Recibos e outros rendimentos]),
    ([Despesa essencial mensal], [#blank], [Movimentos dos últimos meses]),
    ([Despesa anual por reservar], [#blank], [Contratos, impostos e calendário]),
    ([Valor mensal para o objetivo], [#blank], [Orçamento do próximo mês]),
  ),
  compact: true,
)

==== Comparação de produtos

#data-table(
  columns: (1.25fr, 1fr, 1fr, 1fr),
  header: ([Critério], [Opção A], [Opção B], [Opção C]),
  rows: (
    ([Objetivo e prazo], [#blank], [#blank], [#blank]),
    ([Capital garantido?], [#blank], [#blank], [#blank]),
    ([Perda possível], [#blank], [#blank], [#blank]),
    ([Custo total anual], [#blank], [#blank], [#blank]),
    ([Acesso ao dinheiro], [#blank], [#blank], [#blank]),
    ([Imposto], [#blank], [#blank], [#blank]),
    ([Entidade e supervisor], [#blank], [#blank], [#blank]),
  ),
  compact: true,
)

==== Registo de decisões

#data-table(
  columns: (0.85fr, 1.25fr, 1.3fr, 1.1fr),
  header: ([Data], [Decisão], [Razão e fonte], [Rever em]),
  rows: (
    ([#blank], [#blank], [#blank], [#blank]),
    ([#blank], [#blank], [#blank], [#blank]),
    ([#blank], [#blank], [#blank], [#blank]),
    ([#blank], [#blank], [#blank], [#blank]),
  ),
  compact: true,
)

=== Glossário curto

#data-table(
  columns: (1fr, 3fr),
  header: ([Termo], [Significado]),
  rows: (
    ([Capital], [Dinheiro entregue, investido ou ainda em dívida, antes do rendimento ou dos juros.]),
    ([Juro], [Preço que pagas por usar dinheiro ou rendimento que recebes por emprestar dinheiro.]),
    ([TAEG], [Custo anual do crédito expresso em percentagem, com juros, comissões, impostos e seguros exigidos.]),
    ([MTIC], [Total que pagas pelo crédito se cumprires o contrato até ao fim nas condições previstas.]),
    ([Liquidez], [Facilidade e prazo para converter um ativo em dinheiro disponível.]),
    ([Volatilidade], [Variação do preço ao longo do tempo.]),
    ([Diversificação], [Distribuição do dinheiro por vários ativos ou emitentes.]),
    ([Mais-valia], [Diferença positiva entre o valor de venda e o custo considerado pelas regras fiscais.]),
    ([Englobamento], [Opção, ou obrigação em certos casos, de juntar alguns rendimentos aos restantes rendimentos sujeitos às taxas gerais do IRS.]),
  ),
  compact: true,
)

#pagebreak()

=== Fontes verificadas

As citações ligam cada regra ou dado à fonte consultada. Abre a ligação e confirma a data, o âmbito e as exceções antes de decidir. Dá prioridade ao Diário da República, à Autoridade Tributária, aos supervisores e aos portais públicos.

#status-note[
As fontes abaixo foram revistas para esta edição. As páginas oficiais podem mudar de endereço ou conteúdo após essa data.
]

#{
  set text(size: 8pt)
  set par(justify: false, leading: 0.48em, spacing: 0.42em)
  show regex("https?://\\S+"): _ => text(
    size: 8pt,
    weight: "bold",
    fill: palette.accent-dark,
  )[abrir fonte]
  block[
    #bibliography("../references.bib", style: "ieee", title: none)
  ]
}

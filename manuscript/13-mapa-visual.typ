#import "../components.typ": *
#import "../theme.typ": palette

#chapter(
  [O mapa do teu dinheiro],
  [Uma leitura visual para saber onde estás, o que proteger e qual é a próxima decisão.],
  read-time: "6 min",
  goals: (
    [Ligar diagnóstico, orçamento, proteção e investimento.],
    [Dar prioridade ao dinheiro com prazo mais curto.],
    [Rever a ordem quando a vida ou o rendimento mudarem.],
  ),
)

#lead[
  As decisões financeiras ficam mais simples quando seguem uma ordem. Primeiro vês os números. Depois dás uma função ao mês, proteges o que pode correr mal e só então escolhes o risco que consegues suportar.
]

#figure(
  image("../assets/diagrams/decision-flow.png", width: 100%),
  caption: [Fluxo de decisão · diagrama Mermaid com a ordem de leitura do livro.],
)

=== A prioridade nasce do prazo

O dinheiro que pode ser necessário em breve não deve depender de um preço que varia. O dinheiro para um objetivo distante pode aceitar mais variação, mas só se a perda não ameaçar o orçamento.

#risk-ladder(
  rows: (
    (label: [Despesa próxima], value: 24, display: [acesso], color: palette.blue),
    (label: [Reserva], value: 42, display: [estabilidade], color: palette.accent),
    (label: [Objetivo distante], value: 70, display: [tempo], color: palette.violet),
    (label: [Investimento], value: 92, display: [variação], color: palette.amber),
  ),
)

#photo-card(
  "assets/images/credito-divida.jpeg",
  kicker: "UM MAPA, NÃO UMA PROMESSA",
  caption: [O objetivo não é acertar todas as previsões: é tornar visível o custo de uma decisão antes de a tomares.],
  tint: palette.peach-soft,
)

#pagebreak()

=== Usa o mapa numa revisão curta

No início de cada mês, confirma quatro perguntas:

- O que mudou no rendimento, nas despesas ou nas pessoas a cargo?
- Que pagamento ou objetivo tem a data mais próxima?
- Que risco poderia criar uma dívida ou uma perda difícil de reparar?
- Qual é a única ação que melhora o próximo mês?

#callout(kind: "action", title: [A próxima revisão])[
  Abre o orçamento, a reserva e os contratos. Escolhe uma ação com data. Se a resposta depender de uma regra, abre a fonte oficial citada no capítulo correspondente.
]

#chapter-end(
  (
    [O prazo e o custo são mais úteis do que uma lista longa de produtos.],
    [Protege primeiro o dinheiro que paga necessidades e compromissos.],
    [Uma revisão curta mantém o plano ligado à vida real.],
  ),
  actions: (
    [Escolher a data mais próxima do teu calendário financeiro.],
    [Rever o produto que guarda a tua reserva.],
    [Marcar a próxima revisão mensal.],
  ),
)

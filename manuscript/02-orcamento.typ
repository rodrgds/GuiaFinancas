#import "../components.typ": *
#import "../theme.typ": palette

#chapter(
  [Fazer um orçamento que funcione],
  [Atribui uma função ao rendimento antes de o gastar e corrige o plano com dados reais.],
  read-time: "10 min",
  goals: (
    [Ligar despesas mensais e anuais.],
    [Tratar rendimento irregular sem contar com o melhor mês.],
    [Comparar o previsto com o valor pago.],
  ),
) <cap-orcamento>

#lead[
  O orçamento deve mostrar o ano inteiro, mesmo que o revejas todos os meses. Identifica primeiro os rendimentos e as despesas. Se as despesas superarem o rendimento, elimina primeiro o défice mensal @todoscontam-orcamento.
]

#photo-card(
  "assets/images/orcamentacao-gestao-dinheiro.jpeg",
  kicker: "VER O MÊS INTEIRO",
  caption: [Uma fotografia editorial para marcar a passagem do saldo intuitivo para um plano visível.],
)

=== Liga o mês ao ano

Começa pelo valor líquido que entra na conta. Depois divide as despesas em quatro grupos:

- *obrigações:* renda, prestações, impostos e contratos;
- *necessidades variáveis:* alimentação, energia, transporte e saúde;
- *despesas futuras:* seguros, manutenção, propinas, reserva e objetivos;
- *escolhas:* lazer, subscrições e compras que podes adiar.

Divide cada despesa anual pelos meses que faltam. Um seguro de 360 € pago dentro de doze meses exige que reserves 30 € por mês. Esse valor não pertence à reserva para imprevistos: já conheces a despesa.

#callout(kind: "warning", title: [FIXO NÃO SIGNIFICA ESSENCIAL])[
  Uma subscrição pode ter o mesmo preço todos os meses e continuar a ser dispensável. A alimentação é essencial, mas o valor varia.
]

=== Usa os teus números

Uma regra por percentagens pode servir para iniciar uma análise. Não constitui um limite legal e pode falhar quando a renda é alta, o rendimento é baixo ou existe uma despesa de saúde.

Usa o histórico. Se gastaste entre 240 € e 290 € em alimentação, não registes 180 € apenas para obter um saldo positivo. Deixa também um pequeno valor sem destino. Esse valor evita que um desvio de poucos euros cause um descoberto.

=== Exemplo: atribuir 1 620 €

#stacked-bar(
  (
    (label: [Habitação e contas], display: [770 €], value: 770, color: palette.ink-2),
    (label: [Necessidades variáveis], display: [340 €], value: 340, color: palette.blue),
    (label: [Despesas anuais], display: [65 €], value: 65, color: palette.violet),
    (label: [Reserva e objetivo], display: [150 €], value: 150, color: palette.accent),
    (label: [Escolhas], display: [240 €], value: 240, color: palette.amber),
    (label: [Margem], display: [55 €], value: 55, color: palette.lime),
  ),
  1620,
  note: [Exemplo fictício. As categorias somam 1 620 €. A distribuição não é uma recomendação.],
)

No fim do mês, o Rui compara o plano com os pagamentos:

#data-table(
  columns: (1fr, 24mm, 24mm, 24mm),
  header: ([Grupo], [Previsto], [Real], [Diferença]),
  rows: (
    ([Habitação e contas], [770 €], [780 €], [+10 €]),
    ([Necessidades variáveis], [340 €], [365 €], [+25 €]),
    ([Despesas anuais], [65 €], [65 €], [0 €]),
    ([Reserva e objetivo], [150 €], [150 €], [0 €]),
    ([Escolhas], [240 €], [270 €], [+30 €]),
    ([Margem], [55 €], [−10 €], [−65 €]),
  ),
  align: (left, right, right, right),
  compact: true,
)

O Rui gastou mais 65 € do que previa. No mês seguinte, aumenta as duas categorias que subestimou e reduz escolhas. Não retira, sem análise, o valor da reserva para esconder o desvio.

=== Quando o rendimento varia

Escolhe um valor em que possas confiar, como o rendimento regular mais baixo dos últimos meses. Não uses o melhor mês.

Quando receberes mais, decide antes de gastar. Se trabalhas por conta própria, separa primeiro impostos e contribuições. Esse dinheiro não está disponível para consumo.

Revê o orçamento uma vez por semana no início. A revisão pode durar dez minutos: verifica saldo, pagamentos até à semana seguinte e diferença por categoria.

#checklist(
  title: [Revisão do mês],
  items: (
    [Registei todas as entradas líquidas.],
    [Dividi as despesas anuais pelos meses.],
    [Incluí débitos diretos e subscrições.],
    [Deixei margem para pequenos desvios.],
    [Comparei o previsto com o valor pago.],
  ),
)

#chapter-end(
  (
    [O orçamento mensal inclui uma parte das despesas anuais.],
    [Percentagens conhecidas são referências, não regras.],
    [O plano melhora quando comparas o previsto com o real.],
  ),
  actions: (
    [Criar quatro grupos de despesas.],
    [Automatizar a transferência para uma despesa futura.],
    [Marcar uma revisão semanal de dez minutos.],
  ),
)

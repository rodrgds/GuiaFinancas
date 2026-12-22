#import "../components.typ": *

#chapter(
  [Saber onde estás],
  [Reúne o que recebes, gastas, tens e deves. Depois escolhe uma prioridade.],
  read-time: "9 min",
  goals: (
    [Calcular o saldo mensal e o património líquido.],
    [Detetar despesas que ficaram fora do mês.],
    [Dar valor e data ao próximo objetivo.],
  ),
) <cap-diagnostico>

#lead[
  Uma meta sem números não permite decidir. Usa movimentos bancários, recibos de vencimento, faturas e contratos. Faz as contas com uma data concreta.
]

=== Reúne quatro grupos

Consulta, pelo menos, os últimos três meses. Se esse período não mostrar férias, propinas, seguros ou outras despesas raras, usa os últimos doze.

#data-table(
  columns: (25mm, 1fr, 1fr),
  header: ([Grupo], [Inclui], [Não confundas com]),
  rows: (
    ([Rendimentos], [Salário líquido, bolsa, pensão, trabalho pontual], [Limite do cartão ou crédito aprovado]),
    ([Despesas], [Habitação, contas, alimentação, transporte, saúde, lazer], [Uma transferência entre contas tuas]),
    ([Bens], [Dinheiro, depósitos e investimentos ao valor da data], [Rendimento futuro]),
    ([Dívidas], [Cartões, crédito pessoal, automóvel, habitação e atrasos], [Prestação mensal isolada]),
  ),
  compact: true,
)

O mapa de responsabilidades de crédito do Banco de Portugal é gratuito. Mostra os créditos comunicados em teu nome, estejam ou não em atraso @bportugal-crc. Compara-o com os teus contratos.

=== Calcula dois valores

#formula-card(
  [SALDO MENSAL],
  [rendimentos recebidos − despesas pagas],
  body: [Mostra se, após os pagamentos do mês, ficou dinheiro disponível ou tiveste de usar saldo anterior ou crédito.],
)

#formula-card(
  [PATRIMÓNIO LÍQUIDO],
  [valor atual dos bens − saldo das dívidas],
  body: [Mede a posição numa data. Usa o mesmo critério em cada revisão.],
)

Um património líquido negativo pode surgir no início da vida adulta ou após uma compra financiada. O valor serve para acompanhar a tua evolução. Não serve para te comparar com outra pessoa.

=== Dá ordem aos objetivos

Trata primeiro as obrigações com data próxima: habitação, alimentação, serviços essenciais, impostos e prestações. Depois, trata atrasos, cria uma reserva e prepara despesas conhecidas.

Para transformar um objetivo numa conta, usa:

#formula-card(
  [VALOR MENSAL DO OBJETIVO],
  [(valor necessário − valor já guardado) ÷ meses disponíveis],
  body: [Se o saldo não for suficiente, muda o valor, o prazo ou outra despesa.],
)

#pagebreak()

=== Exemplo: a situação da Marta

A Marta recebe 1 580 € líquidos. Tem 2 700 € em contas e deve 4 200 € num crédito pessoal.

#data-table(
  columns: (1fr, 30mm, 26mm),
  header: ([Elemento], [Conta], [Resultado]),
  rows: (
    ([Património líquido], [2 700 € − 4 200 €], [−1 500 €]),
    ([Habitação e contas], [], [650 €]),
    ([Alimentação, transporte e saúde], [], [380 €]),
    ([Prestação do crédito], [], [180 €]),
    ([Compras e lazer], [], [170 €]),
    ([Despesas anuais repartidas], [960 € ÷ 12], [80 €]),
    ([Saldo mensal], [1 580 € − 1 460 €], [120 €]),
  ),
  align: (left, right, right),
  compact: true,
)

A Marta terá de pagar um seguro de 480 € dentro de oito meses. Precisa de separar 60 € por mês. O saldo de 120 € permite fazê-lo e deixa 60 € para outra prioridade.

#callout(kind: "action")[
  Descarrega os movimentos dos últimos três meses. Lista rendimentos, despesas, bens e dívidas. Calcula os dois valores e escolhe um objetivo com montante e data.
]

#chapter-end(
  (
    [Usa valores reais e inclui despesas que só surgem uma ou duas vezes por ano.],
    [O saldo mede o mês; o património líquido mede a posição numa data.],
    [Um objetivo precisa de valor, prazo e uma quantia mensal possível.],
  ),
  actions: (
    [Obter o mapa de responsabilidades de crédito.],
    [Calcular o saldo médio dos últimos três meses.],
    [Marcar a próxima revisão no calendário.],
  ),
)

#import "../components.typ": *
#import "../theme.typ": palette

#chapter(
  [Plano de 30 dias],
  [Transforma a leitura num sistema curto, com datas, valores e revisão.],
  read-time: "7 min",
  goals: (
    [Escolher uma prioridade para os próximos 30 dias.],
    [Executar uma tarefa por semana.],
    [Criar uma revisão mensal e outra anual.],
  ),
)

#lead[
Não tentes mudar tudo no mesmo dia. Escolhe primeiro o problema com a data mais próxima ou o custo mais alto. Define uma ação, uma data e um valor. No fim do mês, mede o resultado e escolhe o passo seguinte.
]

=== Escolhe a primeira prioridade

#decision-cards((
  (
    title: [Saldo negativo ou atraso],
    body: [Revê o orçamento, corta novas despesas não essenciais e contacta o credor.],
    fill: palette.red-soft,
    accent: palette.red,
  ),
  (
    title: [Sem reserva],
    body: [Define um primeiro valor e uma transferência automática no dia do rendimento.],
    fill: palette.blue-soft,
    accent: palette.blue,
  ),
  (
    title: [Crédito com TAEG elevada],
    body: [Compara a TAEG, confirma comissões e usa o saldo mensal disponível para reduzir a dívida escolhida.],
    fill: palette.amber-soft,
    accent: palette.amber,
  ),
  (
    title: [Condições para investir],
    body: [Define prazo, risco e custo máximo antes de escolher um investimento.],
    fill: palette.accent-soft,
    accent: palette.accent-dark,
  ),
))

#callout(kind: "action", title: [Escreve uma frase])[
“Até [data], vou [ação], no valor de [valor] €, e vou confirmar o resultado em [mês].”
]

=== Faz uma tarefa por semana

#data-table(
  columns: (0.75fr, 1.35fr, 1.65fr),
  header: ([Prazo], [Objetivo], [Tarefa]),
  rows: (
    ([Dias 1–7], [Ver os números], [Juntar saldos, dívidas, rendimentos e despesas anuais.]),
    ([Dias 8–14], [Atribuir valores ao mês], [Dar um limite a cada categoria e agendar transferências.]),
    ([Dias 15–21], [Reduzir risco], [Rever seguros, acessos, contratos e a dívida mais cara.]),
    ([Dias 22–30], [Criar a rotina], [Comparar o previsto com o real e marcar a próxima revisão.]),
  ),
  compact: true,
)

Reserva vinte minutos por semana. Se uma tarefa exige mais tempo, parte-a em dois resultados claros. “Tratar do seguro” é vago. “Pedir as condições e três preços até sexta-feira” permite confirmar se cumpriste.

=== Mede cinco números

#data-table(
  columns: (1.25fr, 1.35fr, 1.2fr),
  header: ([Número], [Conta], [Uso]),
  rows: (
    ([Saldo mensal], [Rendimentos − despesas], [Confirmar que o rendimento cobre o plano do mês]),
    ([Taxa de poupança], [Poupança ÷ rendimento líquido], [Comparar meses com rendimentos distintos]),
    ([Reserva], [Valor disponível ÷ despesas essenciais], [Ver o tempo que consegues cobrir]),
    ([Dívida], [Capital ainda em falta], [Medir a redução real]),
    ([Custo de investir], [Custos anuais ÷ valor médio], [Comparar opções e anos]),
  ),
  compact: true,
  note: [Usa sempre a mesma definição em cada revisão. Uma tendência é mais útil do que um mês isolado.],
)

Não transformes a medição numa tarefa diária. Atualiza o saldo e a dívida uma vez por mês. Revê os custos e os produtos uma vez por ano, ou quando muda o contrato.

=== Marca três revisões

#checklist(
  title: "Rotina mínima",
  items: (
    [Mensal: comparar orçamento e movimentos; corrigir o mês seguinte.],
    [Trimestral: rever reserva, dívida, objetivos e transferências automáticas.],
    [Anual: confirmar seguros, custos, beneficiários, impostos e documentos.],
    [Sempre que muda o agregado: rever proteção, orçamento e objetivos.],
    [Sempre que muda uma regra: abrir a fonte oficial citada neste livro.],
  ),
)

#pagebreak()

=== Confirma apoios e contratos

Os apoios dependem do teu caso e mudam. O Porta 65 Jovem aceita candidaturas em contínuo e publica as condições no portal oficial @porta65. A DGES explica as bolsas de estudo do ensino superior @dges-bolsas. A ERSE disponibiliza um simulador para comparar ofertas de eletricidade e gás @erse-simulador.

Não contes com um apoio antes da decisão. Confirma os requisitos, entrega o pedido e guarda o comprovativo.

#chapter-end(
  (
    [Uma prioridade com data e valor é mais fácil de executar e medir.],
    [Uma tarefa por semana basta para criar uma rotina útil em 30 dias.],
    [Revê o plano por mês, por trimestre e quando a tua vida muda.],
  ),
  actions: (
    [Escolhe agora uma prioridade e escreve a data final.],
    [Marca quatro blocos de vinte minutos no calendário.],
    [Agenda a primeira revisão mensal.],
  ),
)

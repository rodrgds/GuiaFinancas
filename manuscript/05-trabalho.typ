#import "../components.typ": *

#chapter(
  [Trabalho, impostos e apoios],
  [Lê os descontos, reserva impostos e testa apoios sem contar com dinheiro por aprovar.],
  read-time: "8 min",
  goals: (
    [Distinguir salário bruto de salário líquido.],
    [Separar IRS, IVA e Segurança Social numa prestação de serviços.],
    [Testar apoios públicos sem os tratar como rendimento certo.],
  ),
)

#lead[
O trabalho afeta as tuas finanças em três pontos: o que recebes, o que entregas ao Estado e os custos que suportas. Num contrato de trabalho, a entidade empregadora trata de grande parte do processo. Numa prestação de serviços, emites os documentos, reservas os impostos e cumpres os prazos. Compara sempre o valor anual líquido.
]

=== Lê o recibo de vencimento

O salário *bruto* é o total antes dos descontos. Inclui o vencimento base e, quando existam, horas extra, turnos, prémios ou subsídios. O salário *líquido* é o montante que recebes depois da retenção de IRS, da contribuição para a Segurança Social e de outros descontos.

Confere o recibo todos os meses. Verifica o período, os dias pagos, cada parcela e cada desconto. Compara o líquido com a entrada na conta e guarda o documento. O contrato deve indicar, entre outros dados, a função, a retribuição, o horário e o seguro de acidentes de trabalho @gov-trabalho.

#data-table(
  columns: (1.1fr, 1.5fr, 1.9fr),
  header: ([Linha], [O que mostra], [O que confirmar]),
  rows: (
    ([Vencimento base], [Valor fixo antes de extras], [Se coincide com o contrato e o período pago]),
    ([Outros abonos], [Horas, turnos, prémios e subsídios], [Quantidade, valor e possível efeito fiscal]),
    ([IRS], [Adiantamento do imposto anual], [Se a situação pessoal está atualizada]),
    ([Segurança Social], [Contribuição indicada no recibo], [Se a base e o desconto parecem corretos]),
    ([Líquido], [Valor após os descontos], [Se foi o montante que entrou na conta]),
  ),
  compact: true,
  note: [A retenção de IRS não é o imposto final. A declaração anual faz o acerto.],
)

Dois salários brutos iguais podem dar líquidos diferentes. Compara propostas pelo rendimento líquido anual, horário, custo de deslocação, benefícios com valor real e estabilidade do vínculo.

=== Contrato ou prestação de serviços

Num contrato de trabalho, a entidade empregadora paga a remuneração, desconta IRS e Segurança Social e contrata o seguro de acidentes de trabalho. O trabalhador pode ter férias pagas e subsídios nos termos aplicáveis.

Numa prestação de serviços, o valor cobrado é receita da atividade, não um salário líquido. O prestador suporta impostos, contribuições, seguro, equipamento, períodos sem faturação e outros custos @gov-trabalho @gov-independentes.

Não compares um ordenado bruto com uma avença do mesmo valor. Estima a faturação anual e retira IVA cobrado, IRS, Segurança Social, custos da atividade e semanas sem pagamento. Não uses uma percentagem fixa: o resultado depende do regime fiscal, do volume de negócios e da tua situação.

=== Emite o documento certo

Emite *fatura-recibo* quando prestas o serviço e recebes no mesmo momento. Se o cliente pagar mais tarde, emite primeiro a *fatura* e, após o pagamento, o *recibo* que a liquida @at-faturas @gov-independentes. A fatura prova o valor devido; o recibo prova o pagamento.

Se cobrares IVA, esse montante não é rendimento teu: terás de o entregar ao Estado. A retenção de IRS, quando existe, é um adiantamento feito pelo cliente. Se não houver retenção, ainda podes ter IRS a pagar. A contribuição para a Segurança Social é outra obrigação. Mantém estes três valores separados do dinheiro disponível.

#callout(kind: "warning", title: [Prazo mensal da Segurança Social])[
O trabalhador independente deve pagar a contribuição entre os dias *10 e 20 de cada mês*, relativa ao mês anterior @gov-contribuicoes. Consulta a Segurança Social Direta antes de pagar. O valor, as isenções e as regras podem mudar.
]

=== Cria um calendário fiscal

A declaração de IRS entregue num ano refere-se, em regra, aos rendimentos do ano anterior. As datas e as obrigações podem mudar. Confirma o calendário no Portal das Finanças.

#data-table(
  columns: (1fr, 2fr, 1.5fr),
  header: ([Momento], [Tarefa], [Efeito]),
  rows: (
    ([Início do ano], [Atualizar o agregado, se necessário, e validar faturas], [Pode alterar deduções e o acerto]),
    ([Antes da entrega], [Consultar despesas e corrigir o que a lei permita], [Evita perder uma dedução válida]),
    ([Prazo do IRS], [Entregar a declaração e guardar o comprovativo], [Pode dar reembolso ou imposto a pagar]),
    ([Após a liquidação], [Ler a demonstração, confirmar o IBAN e pagar ou reclamar], [Fecha o acerto do ano]),
  ),
  compact: true,
  note: [Confirma no Portal das Finanças as datas do ano em causa.],
)

=== Testa apoios antes de contar com eles

O Porta 65 Jovem pode pagar parte da renda a quem cumpra as regras em vigor. Idades, rendas aceites, documentos e cálculo podem mudar. Testa a situação no portal e só inclui o apoio no orçamento após a decisão @porta65.

As bolsas da DGES destinam-se a estudantes que reúnam as condições do ano letivo. A candidatura faz-se na plataforma indicada pela DGES. Confirma o prazo, reúne os dados do agregado e fala com os serviços de ação social da instituição @dges-bolsas.

#callout(kind: "note", title: [Um apoio ainda não aprovado])[
Não o registes como rendimento certo. Guarda a simulação, prepara os documentos e acompanha o pedido. Ajusta o orçamento quando souberes o valor, a data de início e a duração.
]

#checklist(
  title: "Fecho do mês",
  items: (
    [Comparei o recibo com o contrato e com a conta bancária.],
    [Emiti o documento certo para cada pagamento.],
    [Separei IVA, IRS e Segurança Social do dinheiro que posso gastar.],
    [Preparei a contribuição para pagar entre os dias 10 e 20.],
    [Registei os prazos de IRS e dos apoios aplicáveis.],
  ),
)

#chapter-end(
  (
    [Bruto é o valor antes dos descontos; líquido é o que fica depois.],
    [Numa prestação de serviços, faturação não é rendimento disponível.],
    [Simulações e candidaturas não garantem um apoio.],
  ),
  actions: (
    [Revê o último recibo ou documento de faturação.],
    [Separa IVA, IRS e Segurança Social.],
    [Confirma no portal oficial o próximo prazo.],
  ),
)

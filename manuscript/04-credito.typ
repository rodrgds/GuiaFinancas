#import "../components.typ": *

#chapter(
  [Usar crédito e reduzir dívida],
  [Compara o custo total, testa a prestação no orçamento e trata cedo qualquer atraso.],
  read-time: "12 min",
  goals: (
    [Ler TAN, TAEG e MTIC sem os confundir.],
    [Perceber o efeito do prazo no custo.],
    [Definir uma ordem para reduzir dívida.],
  ),
) <cap-credito>

#lead[
  O crédito paga uma despesa atual com rendimento futuro. A prestação não mostra todo o custo. Antes de assinares, compara propostas equivalentes e testa o contrato num mês menos favorável.
]

=== Reúne cada contrato

Regista saldo em dívida, prestação, TAN, TAEG, prazo, garantia, data de pagamento, custo de reembolso antecipado e valores em atraso. Confirma a lista no mapa gratuito da Central de Responsabilidades de Crédito @bportugal-crc.

=== Lê os três indicadores

#data-table(
  columns: (22mm, 1fr, 1fr),
  header: ([Sigla], [O que mostra], [Como usar]),
  rows: (
    ([TAN], [Juro nominal do empréstimo], [Perceber a taxa aplicada ao capital]),
    ([TAEG], [Juros e outros encargos relevantes numa taxa anual], [Comparar propostas com montante e prazo iguais]),
    ([MTIC], [Capital e custos pagos durante todo o contrato], [Comparar o valor total em euros]),
  ),
  compact: true,
)

A TAEG inclui, entre outros elementos aplicáveis, juros, comissões, impostos e seguros exigidos. O MTIC soma o empréstimo e os custos. O Banco de Portugal recomenda ambos para comparar crédito aos consumidores @bportugal-credito.

Antes de celebrares um crédito ao consumo, recebes a Ficha de Informação Normalizada (FIN); no crédito à habitação, recebes a Ficha de Informação Normalizada Europeia (FINE). Guarda a ficha da proposta e o contrato @bportugal-contratar-consumo @bportugal-contratar-habitacao.

=== Uma prestação menor pode custar mais

O exemplo seguinte usa um empréstimo de 10 000 €, TAN fixa de 8 % e prestações mensais constantes. Não inclui comissões, impostos ou seguros; por isso, não representa uma proposta real.

#data-table(
  columns: (1fr, 30mm, 31mm, 31mm),
  header: ([Prazo], [Prestação], [Total pago], [Juros]),
  rows: (
    ([36 meses], [313,36 €], [11 281,09 €], [1 281,09 €]),
    ([60 meses], [202,76 €], [12 165,84 €], [2 165,84 €]),
    ([84 meses], [155,86 €], [13 092,42 €], [3 092,42 €]),
  ),
  align: (left, right, right, right),
  compact: true,
  note: [Cálculo ilustrativo com amortização mensal. Confirma sempre a TAEG e o MTIC da proposta.],
)

O prazo de 84 meses baixa a prestação em 157,50 € face a 36 meses, mas acrescenta 1 811,33 € ao total de juros.

=== Testa o orçamento completo

A taxa de esforço divide as prestações pelo rendimento líquido. Ajuda a comparar situações, mas uma percentagem isolada não prova que consegues pagar o crédito nesse mês.

#formula-card(
  [TESTE DO ORÇAMENTO],
  [rendimento − essenciais − prestações − despesas anuais − reserva − nova prestação],
  body: [Repete o teste com menos rendimento ou mais despesas.],
)

Uma instituição pode aprovar o crédito e o teu orçamento continuar negativo. Avalia ainda o que acontece se a taxa subir num contrato variável.

#pagebreak()

=== Reduz dívida com uma regra clara

Cumpre primeiro os pagamentos devidos e trata qualquer atraso. Depois escolhe um método:

- dirigir o valor adicional à dívida com TAEG mais alta tende a reduzir mais o custo total;
- começar pelo saldo mais baixo elimina um contrato mais cedo, mas pode custar mais.

Antes de reembolsar, pede o valor exato e a comissão aplicável. Numa consolidação, compara o novo MTIC com o total que falta pagar; não decidas apenas pela prestação.

#callout(kind: "danger", title: [SE JÁ EXISTE ATRASO])[
  Contacta a instituição por escrito. A Rede de Apoio ao Cliente Bancário presta informação e apoio gratuitos a pessoas com dificuldades no crédito @bportugal-race. Não uses novo crédito para adiar o problema sem comparar o custo e o prazo.
]

#checklist(
  title: [Antes de assinar],
  items: (
    [Comparei propostas com o mesmo montante e prazo.],
    [Li a TAEG, o MTIC e os produtos exigidos.],
    [Testei a prestação no orçamento completo.],
    [Simulei uma subida de custos ou quebra de rendimento.],
    [Guardei a ficha normalizada e o contrato.],
  ),
)

#chapter-end(
  (
    [Compara TAEG e MTIC em propostas equivalentes.],
    [Um prazo maior pode baixar a prestação e aumentar o total pago.],
    [Trata atrasos cedo e pede apoio antes de contratar mais dívida.],
  ),
  actions: (
    [Obter o mapa de responsabilidades.],
    [Ordenar dívidas por TAEG e saldo.],
    [Pedir por escrito o custo de uma amortização.],
  ),
)

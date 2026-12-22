#import "../components.typ": *
#import "../theme.typ": palette

#chapter(
  [Antes de investir],
  [Confirma a base, define o prazo e calcula quanto podes perder antes de escolher um produto.],
  read-time: "10 min",
  goals: (
    [Verificar se o orçamento, a reserva e a dívida permitem investir.],
    [Separar a capacidade para perder da reação a uma perda.],
    [Medir o efeito da inflação e dos custos.],
  ),
) <cap-antes-investir>

#lead[
Investir é aceitar condições e riscos. O retorno é o resultado do investimento e pode ser positivo ou negativo. Investir não corrige um orçamento negativo, uma despesa próxima ou uma dívida com custo alto. Primeiro, confirma se o dinheiro pode ficar aplicado durante o prazo previsto e se uma perda não afeta despesas essenciais.
]

=== Confirma a base

Uma gestão equilibrada inclui poupança regular, uma reserva para despesas imprevistas e produtos adequados aos objetivos e aos riscos que aceitas @todoscontam-poupar.

#data-table(
  columns: (30mm, 1fr, 1fr),
  header: ([Condição], [Confirma], [Se ainda não cumpres]),
  rows: (
    ([Orçamento], [O rendimento paga despesas, valores anuais e prestações sem novo crédito], [Corrige o saldo e acompanha três meses reais]),
    ([Reserva], [Consegues pagar um imprevisto ou uma quebra temporária de rendimento], [Define um primeiro valor e mantém-no acessível]),
    ([Dívida com TAEG elevada], [Conheces a TAEG e o custo do reembolso antecipado], [Compara o custo certo da dívida com um retorno que não é garantido]),
  ),
  compact: true,
  note: [Não existe um valor universal. Ajusta a decisão ao rendimento, às pessoas a cargo e às despesas que não podes adiar.],
)

Um saldo positivo num só mês não chega. Inclui seguros, impostos, manutenção, propinas e outras despesas que surgem poucas vezes por ano.

A reserva deve ficar disponível no prazo em que poderias precisar dela. Dinheiro sujeito a fortes variações de preço ou a limites de resgate não serve para pagar uma urgência com data incerta.

Trata também a dívida com custo alto. Amortizar evita os juros previstos no contrato, descontadas eventuais comissões. Um investimento oferece apenas um resultado possível. Não uses crédito para investir.

#callout(kind: "warning", title: [Não invistas dinheiro já comprometido])[
Renda, impostos, prestações, propinas e uma compra prevista para breve precisam de um valor estável e acessível. O prazo do objetivo limita o risco que podes aceitar.
]

=== Dá valor e data ao objetivo

Escreve o montante, a data e a finalidade. “Investir para o futuro” não permite escolher um prazo nem avaliar o resultado.

Um objetivo próximo deixa pouco tempo para recuperar de uma queda. Um objetivo distante permite esperar mais, mas não elimina perdas. Revê o prazo sempre que a data ou o valor mudar.

Distingue duas perguntas:

- *Capacidade para perder:* que perda não afetaria a habitação, a alimentação, a saúde, as prestações, a reserva ou outro objetivo?
- *Reação a uma perda:* conseguirias manter o plano se o valor baixasse, sem vender apenas por receio?

A primeira resposta vem dos teus números. A segunda vem do teu comportamento. Se uma queda possível te levaria a vender logo, reduz o risco antes de investir.

#callout(kind: "check", title: [Teste direto])[
Imagina que 10 000 € passam a valer 7 000 €. Que despesas terias de adiar? O que farias? Se precisarias do dinheiro ou venderias sem analisar, essa aplicação não serve a tua situação atual.
]

=== Conta com a subida dos preços

A inflação reduz o que uma quantia permite comprar. Por isso, distingue o valor que vês na conta do que esse valor permite pagar.

Se uma aplicação subir 4 % e os preços subirem 3 %, o ganho após a inflação fica próximo de 1 % antes de impostos e custos. É uma conta curta para perceber a ordem de grandeza, não um cálculo completo.

Uma garantia de capital protege o valor nominal nas condições do produto. Não garante o poder de compra. Um produto com preço variável pode superar a inflação, ficar abaixo dela ou perder valor.

=== Diversifica com um fim

Diversificar é distribuir o dinheiro por vários emitentes, empresas, setores, países ou tipos de ativo. Reduz o efeito de um problema isolado, mas não impede uma perda geral do mercado.

Ter muitas aplicações não prova que exista diversificação. Dois fundos que seguem o mesmo índice podem deter quase os mesmos ativos. Várias ações do mesmo setor dependem de riscos parecidos. Confirma o conteúdo de cada produto.

=== Trata o retorno como uma hipótese

Um retorno esperado é um cenário para comparar decisões. Não é uma promessa. O resultado pode ficar acima ou abaixo e pode ser negativo.

Resultados passados descrevem um período anterior. Não garantem o período seguinte. Uma simulação depende da taxa, dos reforços, do prazo, dos custos, dos impostos e da inflação.

A CMVM disponibiliza simuladores para comparar custos de ações, obrigações e fundos @cmvm-custos. Usa a mesma hipótese de retorno e o mesmo prazo em todas as opções.

=== Mede o efeito dos custos

Inclui comissões de subscrição, compra, venda, guarda, gestão, câmbio, transferência e resgate. Confirma também a comissão mínima, que representa uma percentagem maior em ordens pequenas.

#bar-chart(
  bars: (
    (label: [Sem custo], value: 26533, display: [26 533 €], color: palette.ink-2),
    (label: [Custo 0,25 %], value: 25237, display: [25 237 €], color: palette.accent),
    (label: [Custo 1,50 %], value: 19611, display: [19 611 €], color: palette.blue),
    (label: [Custo 2,50 %], value: 15991, display: [15 991 €], color: palette.amber),
  ),
  max-value: 27000,
  note: [Exemplo: 10 000 € durante 20 anos, retorno bruto constante de 5 % ao ano e custo aplicado ao saldo uma vez por ano. Sem reforços, impostos ou inflação. Não é uma previsão.],
)

Entre um custo anual de 0,25 % e um de 2,50 %, a diferença final neste cenário é 9 246 €. O retorno bruto foi igual. Só o custo mudou.

#callout(kind: "note", title: [O gráfico não prevê o mercado])[
O cálculo usa valores constantes para isolar o efeito dos custos. Na prática, o retorno varia e pode ser negativo.
]

#pagebreak()

=== Lê antes de aceitar

Antes de subscrever, lê os objetivos, os ativos, os riscos, os custos, o prazo recomendado e as condições de saída. Os fundos publicam informação destinada a apoiar a decisão @todoscontam-informacao.

Guarda a versão que recebeste e o preçário em vigor nessa data. Não decidas apenas pela publicidade, pela aplicação ou por uma nota resumida.

#checklist(
  title: "Antes de transferir dinheiro",
  items: (
    [O orçamento tem saldo positivo com despesas anuais incluídas.],
    [A reserva está separada e acessível.],
    [Comparei o investimento com o custo da dívida.],
    [Defini montante, finalidade e data.],
    [Sei quanto posso perder sem afetar despesas essenciais.],
    [Compreendo quando e a que preço posso sair.],
    [Somei todos os custos e li o documento do produto.],
  ),
)

#chapter-end(
  (
    [Orçamento, reserva e dívida vêm antes do investimento.],
    [Prazo, capacidade financeira e reação a perdas limitam o risco aceitável.],
    [O retorno não é garantido; a inflação e os custos mudam o resultado.],
  ),
  actions: (
    [Escreve o objetivo com valor e data.],
    [Define a perda máxima que suportas em euros.],
    [Compara o custo anual total de duas opções equivalentes.],
  ),
)

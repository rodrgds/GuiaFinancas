#import "../components.typ": *
#import "../figs/07.typ" as fig

#chapter([O que fazer antes de], [investir], [o primeiro euro], part: [Parte III · Investir], numero: 7, resumo: [Base segura, inflação, juro composto, quedas e o peso dos custos.])

#abertura("I")[nvestir não resolve um mês apertado nem paga um cartão de crédito caro. Antes de escolheres um fundo ou uma ação, tens de saber se o dinheiro pode mesmo ficar parado durante anos. Se uma queda de preço te obrigar a vender para pagar a renda, o erro aconteceu antes da compra.]

Por isso começamos pela base. Só depois vêm as quatro contas que qualquer investidor devia saber fazer: inflação, tempo, quedas e custos.

== Trata da base primeiro

Uma gestão equilibrada junta poupança regular, reserva para imprevistos e produtos certos para o prazo que tens @todoscontam-poupar. Só faz sentido investir quando quatro peças estão no sítio.

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([Peça], [O que confirmar]),
  ([*Orçamento*], [Três meses de saldo positivo, com despesas anuais]),
  ([*Reserva*], [Valor separado e acessível para urgências]),
  ([*Dívida cara*], [TAEG conhecida e comparada com ganhos incertos]),
  ([*Prazo*], [Data clara para usar o dinheiro]),
)

Um mês bom não prova folga: mete na conta seguros, IUC, propinas e gastos anuais. A reserva fica fora de produtos que oscilam ou travam o levantamento.

#aviso[Não invistas dinheiro comprometido com renda, impostos, prestações ou uma compra próxima. Quanto mais curto for o prazo, menos risco podes aceitar.]

Com dívida de juros altos, amortizar poupa juros certos, descontadas eventuais comissões. Um investimento oferece só um resultado possível. E nunca uses crédito para investir.

#regra[Primeiro o orçamento, a reserva e a dívida cara. Só investe o dinheiro de que não vais precisar nos próximos anos.]

== Os preços sobem mesmo quando o dinheiro dorme

Deixar tudo na conta à ordem parece seguro porque o número nunca desce. Mas a *inflação*, a subida geral dos preços, tira força a cada euro.

Imagina 10 000 € parados durante vinte anos, com os preços a subir 2% por ano. No fim vês os mesmos 10 000 € no ecrã, mas esse dinheiro só compra o que hoje custa 6 730 €.

#figura(fig.inflacao, flutua: top, nota: [Exemplo ilustrativo. 10 000 € com inflação de 2% ao ano durante 20 anos.])

Se uma aplicação render 4% num ano e os preços subirem 3%, o ganho real fica perto de 1%, antes de custos e impostos. Uma garantia de capital protege o número no contrato, não o que ele compra no supermercado.

#regra[Olha para o que o dinheiro compra, não só para o número na conta. Uma garantia de capital não trava a inflação.]

== O tempo é que faz a diferença

Quando um ganho fica investido e também passa a render, tens *juro composto*. Parece lento nos primeiros anos e ganha força com o tempo.

Faz a conta com 10 000 € durante vinte anos, usando uma hipótese de 5% ao ano, sem reforços, custos nem impostos. Se os ganhos não rendessem, terias 20 000 €. Com os ganhos a renderem também, chegas a 26 533 €: mais 6 533 € sem meteres nem mais um euro.

#figura(fig.juro-composto, flutua: top, nota: [Exemplo ilustrativo. 5% ao ano é uma hipótese para a conta, não uma previsão.])

5% é só uma hipótese para a conta, nunca uma previsão. O *retorno*, o resultado de um investimento, varia todos os anos e pode ser negativo. O que rendeu no passado não promete o ano seguinte.

#regra[Trata qualquer taxa de retorno como hipótese de conta. O tempo ajuda o juro composto, mas não garante ganhos.]

== As quedas doem mais do que parecem

Perder e recuperar não jogam na mesma escala. Se tens 10 000 € e perdes 50%, ficas com 5 000 €. Para voltares aos 10 000 €, tens de ganhar 5 000 € sobre os 5 000 € que sobram: uma subida de 100%.

Com quedas menores a conta é mais branda: perder 10% exige subir 11%, e perder 30% exige subir 43%.

#figura(fig.recuperar, flutua: top, nota: [Perder 30% deixa 7 000 € de cada 10 000 €; voltar aos 10 000 € exige subir 43%.])

Faz o teste em euros antes de investir. Imagina os teus 10 000 € reduzidos a 7 000 € numa terça-feira qualquer:

- *Capacidade para perder:* essa perda faz-te falhar despesas, prestações ou outro objetivo?
- *Reação à perda:* aguentas ver 7 000 € sem venderes logo por medo?

Se falhares numa das duas, baixa o risco antes de comprar.

#regra[Mede o risco em euros antes de comprar. Se uma queda de 30% te obriga a vender ou te tira o sono, baixa o risco.]

== Os custos comem o que o mercado te deu

O retorno ninguém sabe; os custos sabes hoje. Soma subscrição, compra, venda, guarda, gestão anual, câmbio, transferência, resgate e comissões mínimas.

Volta aos 10 000 € em vinte anos com a hipótese de 5% ao ano antes de custos (não é previsão, sem impostos nem inflação). Sem custos: 26 533 €. A 0,25%: 25 237 €. A 1,5%: 19 611 €. A 2,5%: 15 991 €.

#conta([25 237 € − 15 991 € = 9 246 € em custos], caixa: true)

#figura(fig.custos, nota: [Exemplo ilustrativo. 10 000 € durante 20 anos, hipótese de 5% ao ano antes de custos, sem impostos nem inflação.])

Pagar 2,5% em vez de 0,25% come 9 246 €. Usa os simuladores da CMVM com o mesmo prazo e a mesma hipótese para comparar custos @cmvm-custos. Antes de aceitares, lê o documento oficial do produto e guarda o preçário @todoscontam-informacao.

#regra[Não controlas o retorno, mas controlas os custos. Soma todas as comissões e lê o documento oficial antes de transferir dinheiro.]

#hoje(
  [Confirma três meses positivos com despesas anuais.],
  [Separa a reserva de imprevistos dos investimentos.],
  [Compara a TAEG das tuas dívidas caras.],
  [Escreve objetivo, data e perda máxima em euros.],
  [Compara o custo anual de duas opções iguais.],
)

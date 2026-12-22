#import "../components.typ": *
#import "../figs/05.typ" as fig

#chapter([Como ler o teu], [salário], [até ao último cêntimo], part: [Parte II · Proteger], numero: 5, resumo: [Do bruto ao líquido, o que sobra numa fatura e o calendário do IRS.])

#abertura("O")[lhas para a proposta e vês 1 500 € por mês. No fim do mês, entram 1 215 € na conta. Ninguém te tirou 285 € sem razão, mas quase ninguém explica para onde foram.]

Vamos seguir o dinheiro do bruto até à tua conta, num contrato ou por conta própria. Depois marcamos as datas do IRS e vemos quando podes contar com um apoio público.

== O que vai do bruto ao líquido

O *salário bruto* é o total antes dos descontos, incluindo base, horas extra, prémios ou subsídios. O *salário líquido* é o que entra na conta depois da Segurança Social e da retenção de IRS.

Pega num contrato de 1 500 € brutos. Descontas 11% para a Segurança Social, ou seja, 165 € @gov-contribuicoes-empresa. Para este exemplo, inventemos uma *retenção na fonte* de IRS de 120 €. Contas feitas, chegam 1 215 € à conta.

A empresa paga mais do que o bruto. Sobre os mesmos 1 500 €, entrega 23,75% à Segurança Social no regime geral, isto é, 356,25 € @gov-contribuicoes-empresa. O teu posto custa 1 856,25 € por mês.

#figura(fig.bruto-liquido, flutua: top, nota: [Exemplo ilustrativo com IRS inventado. 1 500 − 165 − 120 = 1 215 €; 1 500 + 356,25 = 1 856,25 €])

A retenção de IRS funciona como um adiantamento mensal. O acerto faz-se na declaração anual: se adiantaste a mais, recebes reembolso; se adiantaste a menos, pagas a diferença.

O contrato de trabalho deve indicar a função, a retribuição, o horário e o seguro de acidentes de trabalho @gov-trabalho. Dá direito a férias pagas e aos subsídios aplicáveis @gov-trabalho. Confere o recibo todos os meses contra o contrato e o extrato.

#regra[Não compares propostas pelo bruto do mês. Olha para o líquido anual, as férias pagas, o horário e os custos de deslocação.]

== Uma fatura não é um ordenado

Por conta própria, suportas impostos, Segurança Social, seguro, equipamento e semanas sem faturar @gov-trabalho @gov-independentes. Uma avença de 2 000 € vale menos do que um ordenado de 2 000 €.

Voltemos à Joana, do capítulo 2. Este mês, ela fatura 2 000 € de serviço a uma empresa. Soma 23% de *IVA* (460 €) e o total sobe para 2 460 €.

Como a atividade está na tabela do artigo 151.º, a empresa retém 23% de IRS, ou seja, 460 € @at-cirs-101. O cliente paga 2 460 € menos 460 € retidos. Na conta da Joana caem 2 000 €.

#conta([2 000 − 460 (IVA) − 299,60 (SS) = 1 240,40 €], caixa: true)

Desses 2 000 €, 460 € são IVA a entregar ao Estado. Depois vem a Segurança Social: 21,4% sobre 70% do serviço @ss-independentes. Em 2 000 €, 70% são 1 400 €; 21,4% disso são 299,60 €. Sobram 1 240,40 €.

#figura(fig.fatura, nota: [Exemplo ilustrativo. 2 000 − 460 − 299,60 = 1 240,40 €, arredondados ao euro no desenho.])

Esta conta tem simplificações: supõe um mês igual aos três anteriores para calcular a Segurança Social @ss-independentes, não tira despesas da atividade e o IRS final só se sabe na declaração anual.

#aviso[Muda o IVA e a Segurança Social para outra conta no dia em que recebes. Gastar esse dinheiro hoje cria uma dívida às Finanças amanhã.]

No arranque há duas folgas. Até 15 000 € por ano pode haver isenção de IVA @at-civa-53. E, se é a primeira vez que abres atividade, tens 12 meses sem contribuições para a Segurança Social, a não ser que peças para começar antes @ss-independentes. Depois, entregas uma declaração em janeiro, abril, julho e outubro @ss-independentes e pagas entre os dias 10 e 20 do mês seguinte @gov-contribuicoes.

#regra[Numa prestação de serviços, tira IVA, Segurança Social e uma margem para IRS antes de contares o que é teu.]

== Passa o papel certo

O documento a emitir depende de quando o cliente paga @at-faturas @gov-independentes. A *fatura* mostra o valor devido; o *recibo* prova o pagamento.

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([Documento], [Quando emitir]),
  ([*Fatura-recibo*], [Prestas o serviço e recebes logo]),
  ([*Fatura*], [Prestas agora, recebes mais tarde]),
  ([*Recibo*], [Quando entra o pagamento da fatura]),
)

Não passes fatura-recibo à espera de receber na semana seguinte. Se o cliente se atrasar, declaraste dinheiro que não entrou. Passa primeiro a fatura e o recibo só quando o valor cair na conta @at-faturas.

#regra[Passa fatura-recibo só quando o dinheiro já entrou. Se o cliente paga depois, emite fatura primeiro e recibo no fim.]

== Marca quatro datas no IRS

O IRS entregue num ano acerta os rendimentos do ano anterior. O de 2026 entrega-se em 2027.

#figura(fig.calendario-irs, nota: [Calendário do IRS de 2026, entregue em 2027. Confirma sempre as datas no Portal das Finanças.])

#passos(
  [Até ao fim de fevereiro, valida as faturas no e-Fatura @at-cirs-78b.],
  [Até 31 de março, consulta e reclama as deduções @at-cirs-78b.],
  [De 1 de abril a 30 de junho, entrega a declaração @at-cirs-60.],
  [Até 31 de julho sai a liquidação @at-cirs-77; até 31 de agosto pagas @at-cirs-97 ou recebes o reembolso @at-cirs-96.],
)

Uma fatura por validar pode ficar fora das tuas deduções. Cinco minutos por mês evitam uma tarde de pressa em fevereiro.

#regra[Põe as quatro datas do IRS na agenda em janeiro. Valida as faturas todos os meses, não no último dia.]

== Só conta com apoios aprovados

Os apoios públicos mudam de regras e têm prazos próprios. O *Porta 65 Jovem* pode pagar parte da renda a quem cumpra os critérios em vigor @porta65.

As *bolsas de estudo* do ensino superior estão agora a cargo do IES (Instituto para o Ensino Superior), que substituiu a DGES, e acumulam com a nova Bolsa de Incentivo, de 1 075 € em prestação única, para quem entra no superior no 1.º escalão do abono de família @ies-bolsas. Fala com os serviços de ação social da tua escola se tiveres dúvidas.

Um apoio por aprovar não entra no orçamento. Trata-o como zero até receberes a decisão com valor e data.

#regra[Um apoio por aprovar não paga rendas. Só entra no orçamento quando tiveres a decisão, com valor e data.]

#folha-coluna(
  [O teu recibo],
  columns: (1fr, 0.8fr),
  ([Linha], [Euros]),
  ([Salário bruto], linha),
  ([− Segurança Social (11%)], linha),
  ([− Retenção de IRS], linha),
  ([− Outros descontos], linha),
  ([*= Líquido*], linha),
  ([Entrou na conta], linha),
)

#hoje(
  [Confere o último recibo contra o contrato.],
  [Separa IVA e Segurança Social noutra conta.],
  [Marca o dia 10 para pagar a Segurança Social.],
  [Agenda as quatro datas do IRS.],
  [Simula apoios oficiais, sem os pôr no orçamento.],
)

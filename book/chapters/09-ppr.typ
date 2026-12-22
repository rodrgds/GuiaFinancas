#import "../components.typ": *
#import "../figs/09.typ" as fig

#chapter([Como usar um], [PPR], [pelas razões certas], part: [Parte III · Investir], numero: 9, resumo: [As três formas de PPR, dedução no IRS, custos escondidos e regras de resgate.])

#abertura("M")[uita gente abre um PPR em dezembro só para pagar menos IRS em abril. O desconto no imposto é real, mas pode ficar caro se o produto cobrar comissões altas ou se precisares do dinheiro antes do tempo. O nome PPR não garante lucro nem segurança.]

Um PPR pode ser uma boa ideia. Para saberes se é para ti, precisas de quatro respostas: que tipo é, quanto deduzes, quanto custa e como sais.

== O mesmo nome esconde três produtos

Um *PPR* (plano poupança-reforma) junta um regime fiscal próprio a produtos muito diferentes. Pode assumir três formas: seguro do ramo Vida, fundo de pensões ou fundo de investimento mobiliário @dr-ppr @asf-ppr-formas. A forma decide quem gere o dinheiro, quem vigia a entidade e que documentos tens de ler.

#figura(fig.ppr-formas, flutua: top, nota: [A ASF supervisiona seguros e fundos de pensões; a CMVM supervisiona fundos de investimento.])

Não assumas que o capital está protegido só porque diz PPR na capa. Só há garantia de capital quando o contrato a escreve preto no branco. E lembra-te do capítulo 7: garantir o número no contrato não protege contra a subida dos preços.

Nos PPR investidos em ações e obrigações, o saldo sobe e desce com o mercado. Antes de escolheres, usa a plataforma da ASF para comparar seguros PPR e fundos de pensões PPR @asf-ppr-comparador. Os fundos de investimento mobiliário não entram nesse comparador; esses comparas diretamente pelos documentos da gestora e pela CMVM.

#regra[PPR é um rótulo fiscal, não um nível de risco. Confirma a forma, o supervisor, os ativos e se existe garantia no contrato.]

== A dedução no IRS tem teto e condições

Podes deduzir à *coleta* do IRS (o imposto calculado antes dos descontos) 20% do que entregares num PPR durante o ano @at-ppr-21. O limite máximo depende da tua idade no dia 1 de janeiro desse ano. Entregas feitas depois de passares à reforma já não dão esta dedução @at-ppr-21.

#figura(fig.ppr-deducao, nota: [Limite anual de dedução (20%) e entrega necessária para o atingir.])

Vê o caso da Rita. Ela tinha 34 anos no dia 1 de janeiro e pôs 150 € por mês no PPR. No fim do ano entregou 1 800 € (150 € × 12). Como deduz 20%, chegou a 360 € (1 800 € × 20%). O teto da idade dela era 400 €, mas para lá chegar precisava de entregar 2 000 €.

Há dois travões que muita gente esquece. Primeiro, só recebes a dedução se tiveres IRS suficiente a pagar: quem não tem coleta não recebe dinheiro a mais do Estado. Segundo, a lei junta o PPR com outras despesas no limite global das deduções à coleta @at-cirs-78. Se já encheste esse teto com saúde, educação ou rendas, o PPR pode dar-te menos do que esperavas, ou até zero.

#regra[Confirma na simulação do IRS se ainda tens margem no limite global das deduções. Sem coleta disponível, a dedução do PPR não rende.]

== Comissões altas comem o benefício fiscal

Um benefício à entrada não compensa um produto caro durante anos. Confirma sempre as comissões de entrega, gestão anual, depósito, transferência e resgate.

Faz uma conta ilustrativa com 2 000 € investidos durante dez anos, usando a hipótese de 5% brutos ao ano (uma hipótese para comparar custos, nunca uma previsão, sem contar impostos). Num PPR com 0,5% de custo anual, os 2 000 € chegam a 3 099 €. Num PPR igual com 2% de custo anual, ficam em 2 662 €.

#conta([3 099 € − 2 662 € = 437 € perdidos em custos], caixa: true)

Em apenas dez anos, a diferença de comissões (437 €) comeu por inteiro a dedução máxima de 400 € de quem tem menos de 35 anos. Em vinte anos o estrago mais do que duplica. Se o benefício fiscal te empurrar para um PPR caro ou fraco, o negócio fica pior do que investir sem benefício.

#regra[Compara o custo total anual antes de olhares para o desconto no IRS. Uma comissão alta apaga o benefício fiscal em poucos anos.]

== Sair antes do tempo sai caro

*Resgatar* é levantar parte ou todo o dinheiro do PPR. A lei permite resgatar sem penalização fiscal em casos concretos: reforma por velhice, ter pelo menos 60 anos, desemprego de longa duração, incapacidade permanente para o trabalho, doença grave ou pagamento de prestações de crédito à habitação própria e permanente @asf-ppr-resgate.

Mesmo nestes casos, a data de cada entrega conta: só manténs a dedução das entregas com pelo menos cinco anos, salvo em caso de morte @at-ppr-21. Com doença grave, incapacidade ou desemprego de longa duração podes conseguir levantar antes @asf-ppr-resgate, mas confirma primeiro se tens de devolver deduções. O imposto sobre os ganhos também muda conforme cumpres ou não a lei @at-ppr-21.

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([Resgate], [Imposto sobre o ganho e penalização]),
  ([*Dentro da lei*], [Taxa efetiva de 8% no levantamento único ou até 10 anos]),
  ([*Fora da lei*], [21,5% até 5 anos; 17,2% após 5; 8,6% após 8 (se 35% na 1.ª metade)]),
  ([*Devolução*], [Fora da lei, devolves as deduções mais 10% por cada ano ou fração]),
)

#aviso[Não metas a reserva de emergência num PPR. Se precisares do dinheiro fora das condições legais, devolves as deduções com acréscimo de 10% por cada ano ou fração @at-ppr-21.]

Se levantares o dinheiro em forma de pensão regular durante mais de dez anos, conta como rendimento de pensões @at-ppr-21. Fora das condições legais, além do imposto mais alto e da devolução das deduções com multa, o contrato pode cobrar comissão de resgate.

#regra[Só uses a dedução do PPR para dinheiro que podes deixar até à reforma ou a outra condição legal. O resgate antecipado devolve o desconto com multa.]

#colbreak()
#folha-coluna(
  [Dois PPR, lado a lado],
  columns: (1.5fr, 0.9fr, 0.9fr),
  ([Pergunta], [PPR A], [PPR B]),
  ([Seguro ou fundo?], linha, linha),
  ([Capital garantido?], linha, linha),
  ([Custo por ano], linha, linha),
  ([Comissão à entrada], linha, linha),
  ([Comissão à saída], linha, linha),
  ([Quem supervisiona], linha, linha),
)
#folha-coluna(
  [A tua dedução],
  columns: (1.5fr, 0.8fr),
  ([Conta], [Euros]),
  ([Entreguei este ano], linha),
  ([× 20%], linha),
  ([Limite da minha idade], linha),
  ([*Deduzo o menor dos dois*], linha),
)

#hoje(
  [Define o prazo antes de abrires um PPR.],
  [Verifica no IRS a tua margem de dedução.],
  [Compara três PPR no portal da ASF.],
  [Soma comissões de entrega, gestão e saída.],
  [Guarda contratos, entregas e IRS numa pasta anual.],
)

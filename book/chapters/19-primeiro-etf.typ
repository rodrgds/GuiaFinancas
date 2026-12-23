#import "../components.typ": *
#import "../figs/19.typ" as fig

#chapter([Como comprar], [o primeiro ETF], [sem carregar no botão errado], part: "Parte IV · Investir", numero: 19, id: "etf", resumo: [A folha do fundo, a corretora, os cliques e o que fazer quando cair.])
#ficha(vale: [179 € por ano], demora: [uma hora], onde: [na app da corretora])

#abertura("P")[rocuras “fundo mundial” na app e aparecem doze nomes quase iguais, em três bolsas e duas moedas. Por baixo, um botão verde a dizer “comprar”. A Inês fechou a app e foi jantar.]

Voltou no dia seguinte com um plano: 100 € por mês, dinheiro para daqui a trinta anos. Faltava saber em que nome carregar.

== Lê a folha, não o nome

O nome parece uma palavra-passe, mas lê-se aos bocados:

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([No nome], [Quer dizer]),
  ([FTSE All-World], [o índice que o fundo copia]),
  ([UCITS], [cumpre as regras europeias]),
  ([USD], [moeda das contas, não a do preço]),
  ([Acc], [os dividendos ficam no fundo]),
  ([Dist], [os dividendos caem na tua conta]),
)

O resto está na folha do fundo. Encontra-la pelo *ISIN*, o número que é igual em todas as corretoras.

#fig.kid

#dica([Entre Acc e Dist, escolhe pelo imposto], vale: [56 € por ano], euros: 56, demora: [1 min])[Os dividendos que caem na conta pagam 28% todos os anos @at-cirs-71. Com 10 000 € e 2% de dividendos, são 56 € por ano. Num fundo Acc, só pagas quando venderes.]

Comprar em euros poupa-te o câmbio, que custa 0,25% na DEGIRO @degiro-precario-2026 e 0,5% na XTB @xtb-taxas-2026. Não te livra do dólar: as empresas americanas continuam lá dentro.

#soca[Os vídeos falam de VOO, VTI e SCHD. São fundos americanos, sem a folha que a Europa exige, e em regra as corretoras não os vendem a particulares de cá. Procura o equivalente com UCITS no nome.]

== Escolhe onde compras

Vão por ordem alfabética, sem pódio. Os preços são para um ETF em euros.

#tabela(
  columns: (1fr, auto, auto, auto),
  align: (left, right, right, left),
  nota: [Preçários vistos a 23 de dezembro de 2026. O do ActivoBank é de abril de 2025: a 1.ª ordem do mês é grátis, mas a guarda custa 3,69 € por mês.],
  ([Corretora], [Ordem de 100 €], [Plano], [Conta]),
  ([ActivoBank @activobank-precario-titulos], [0 ou 5,20 €], [não tem], [cá]),
  ([DEGIRO @degiro-precario-2026], [1 a 3 €], [não tem], [Alemanha]),
  ([Interactive Brokers @ibkr-commissions-europe], [1,25 a 3 €], [1,25 €], [Irlanda]),
  ([Lightyear @lightyear-pricing-reg], [0 €], [0 €], [Estónia]),
  ([Revolut @revolut-trading-fees], [varia], [0 €], [Lituânia]),
  ([Trade Republic @traderepublic-ficha-pt], [1 €], [0 €], [cá]),
  ([Trading 212 @trading212-interest-transfer], [0 €], [0 €], [Alemanha]),
  ([XTB @xtb-taxas-2026], [0 €], [0 €], [cá]),
)

“Cá” é um banco português ou uma sucursal em Portugal. Se a conta está lá fora, declaras que existe no Anexo J do IRS, mesmo sem ganhares nada @at-estrangeiro. O #cap("impostos") mostra onde.

Quem vigia cada uma? Procura o nome na lista da CMVM antes de mandares dinheiro @gov-cmvm-intermediarios:

#caminho([gov.pt], [Serviços], [Consultar informação sobre intermediários financeiros])

Vê também quanto custa sair. Se te arrependeres da corretora, transfere em vez de vender: assim não pagas já o imposto. As frações não vão.

#tabela(
  columns: (1fr, auto),
  nota: [Só aquelas em que encontrámos o preço. ActivoBank sem IVA.],
  ([Mudar para outra], [Por fundo]),
  ([ActivoBank @activobank-precario-titulos], [48,50 € ou mais]),
  ([DEGIRO @degiro-precario-2026], [20 € ou mais]),
  ([Revolut @revolut-trading-fees], [35 dólares]),
  ([Trading 212 @trading212-interest-transfer], [0 €]),
  ([XTB @xtb-transferencia-acoes], [25 €]),
)

#dica([Escolhe um plano sem comissão], vale: [179 € por ano], euros: 179, demora: [20 min])[Em janeiro de 2024, um banco português cobrava 12,48 € por ordem e até 29,52 € por ano de guarda @bancobest-ic-acoes. Com 100 € por mês, são 179 € em 1 200 €: quase 15%. Num plano sem comissão pagas zero.]

== Os cliques, por ordem

#passos(
  [*Abre a conta* com o cartão de cidadão e o NIF. Demora menos do que escolher um filme.],
  [*Manda 10 €* de uma conta em teu nome. Quando chegarem, manda o resto.],
  [*Procura pelo ISIN.* Confirma UCITS, Acc e euros.],
  [*Escolhe “ordem limitada”.* Dizes o máximo que pagas por unidade. A ordem “a mercado” aceita o preço que houver.],
  [*Compra com a bolsa aberta*, num dia útil. À noite, a ordem fica à espera.],
  [*Liga o plano mensal* para o dia a seguir ao ordenado. A partir daqui, não fazes nada.],
)

Se a unidade custa 150 € e tu tens 100 €, há duas saídas. Umas corretoras vendem frações: ficas com dois terços de uma unidade. Nas outras, juntas dois meses e compras uma inteira.

O ecrã da ordem muda de app para app, mas pede sempre o mesmo:

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([Campo], [O que pões]),
  ([Título], [o ISIN que copiaste da folha]),
  ([Bolsa], [uma em euros, como Xetra ou Amesterdão]),
  ([Tipo], [limitada]),
  ([Preço], [o que vês agora, ou uns cêntimos acima]),
  ([Validade], [hoje]),
  ([Custos], [lê o total antes de confirmares]),
)

#aviso[Se ao lado do nome aparecer “CFD” ou “x5”, não é o fundo: é uma aposta a crédito sobre o preço dele.]

== O custo escolhes tu

Ninguém sabe quanto vai render. O custo está escrito na folha. Põe 100 € por mês durante trinta anos no mesmo mercado, com dois preços diferentes:

#figura(fig.dois-custos, flutua: top, nota: [Exemplo ilustrativo. 7% por ano antes de custos, sem impostos.])

São *31 185 €* e nunca recebes a fatura: saem do preço do fundo, um bocadinho por dia. Para comparares, um ETF que segue o FTSE All-World cobrava 0,14% em novembro de 2026 @vanguard-vwce-factsheet.

#regra[Lê os custos correntes antes de comprares. Num fundo do mundo inteiro, mais de 0,3% por ano pede uma boa explicação.]

== De uma vez ou aos poucos

Recebeste 3 000 € e não sabes se metes tudo hoje ou 1 000 € por mês. A Vanguard, que vende fundos, fez a conta com os mercados de 1976 a 2022 @vanguard-cost-averaging.

#figura(fig.de-uma-vez, flutua: top)

De uma vez ganha mais vezes. Mas dividir também ganhou a ficar parado, em 69 de cada 100 casos @vanguard-cost-averaging. Se dividir te deixa dormir, divide e marca já as três datas.

A Inês não tem essa dúvida: investe quando recebe. É isto que os 100 € fazem em trinta anos.

#figura(fig.cem-por-mes, flutua: top, nota: [Exemplo ilustrativo, sem custos nem impostos. 5% e 7% são hipóteses.])

Agora o balde de água fria. Se os preços subirem 2% por ano, esse dinheiro vai comprar menos do que parece:

#tabela(
  columns: (1fr, auto, auto, auto),
  nota: [Exemplo ilustrativo, a 5% por ano.],
  ([Anos], [Puseste], [Vês na app], [Vale hoje]),
  ([10], [12 000 €], [15 436 €], [12 663 €]),
  ([20], [24 000 €], [40 580 €], [27 309 €]),
  ([30], [36 000 €], [81 538 €], [45 015 €]),
)

== O que compraste mesmo

Um índice mundial não divide o dinheiro em partes iguais. Quem vale mais pesa mais. De cada 100 €, 63 € vão para os Estados Unidos e 25 € para dez empresas @vanguard-vwce-factsheet. É o mundo, com sotaque americano.

#figura(fig.por-dentro, flutua: top, nota: [FTSE All-World, 30 de novembro de 2026.])

E vai cair. Entre outubro de 2007 e março de 2009, as ações mundiais perderam 57,46%, em dólares @msci-world-factsheet.

#figura(fig.queda, nota: [A mesma queda, aplicada a 10 000 €.])

Para voltar ao mesmo sítio não bastam 57%:

#conta([4 254 € + 135% = 10 000 €], caixa: true)

A Inês já decidiu o que faz nesse dia (#cap("antes")). O plano compra na mesma e os 100 € levam mais unidades.

#regra[No dia da queda, não mexas no plano. Se precisares desse dinheiro em breve, ele não devia estar aqui.]

#perguntas(
  ([E um ETF do S&P 500?], [São cerca de 500 empresas, todas americanas. O mundial já traz as maiores delas e junta-lhes as de outros países.]),
  ([E se a corretora falir?], [Os ETF são teus, não dela. Se faltar algum, há um fundo de compensação: nas alemãs, paga 90% até 20 000 € @trading212-protection. Não cobre quedas da bolsa.]),
  ([Posso parar o plano?], [Podes, na app, sem multa. O que já compraste continua investido.]),
  ([Quanto pago quando vender?], [28% do ganho, e menos se esperares: 19,6% ao fim de oito anos @at-maisvalias-43. O #cap("impostos") faz a conta toda.]),
)

#hoje(
  [Abre a folha de um ETF mundial.],
  [Confirma UCITS, Acc, custo e euros.],
  [Procura a corretora na lista da CMVM.],
  [Manda 10 € de teste.],
  [Liga o plano para o dia do ordenado.],
  [Guarda o comprovativo da primeira compra.],
)

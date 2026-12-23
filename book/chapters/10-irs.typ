#import "../components.typ": *
#import "../figs/10.typ" as fig

#chapter([Como pagar], [o IRS certo], [e nem um euro a mais], part: "Parte II · Ganhar", numero: 10, id: "irs", resumo: [Escalões, IRS em conjunto, faturas que descontam, o teto das deduções e as datas de 2027.])
#ficha(vale: [1 072 € num ano], demora: [uma hora, em março], onde: [Portal das Finanças])

#abertura("T")[odos os anos, a Marta e o Rui entregavam o IRS cada um por si. Não são casados e acharam que tinha de ser assim. Vivem juntos há seis anos, por isso podiam escolher. Em 2026, essa escolha vale 1 072 €.]

Este capítulo trata do IRS de quem tem salário. Se tens até 35 anos, lê primeiro o #cap("irsjovem"). Se passas recibos verdes, o teu é o #cap("recibos").

== O imposto paga-se às fatias

A Marta ganha 3 000 € brutos, 14 vezes por ano: 42 000 €. Antes de haver imposto, abate o que pagou à Segurança Social, 4 620 €. Quem desconta menos de 4 587 € abate esse valor na mesma, em 2026 @at-cirs-25. Sobram 37 380 €, o *rendimento coletável*.

Esse valor corta-se em fatias, os *escalões*, e cada fatia paga a sua taxa @at-cirs-68. Em 2027 os limites sobem quase 4% @ar-oe-2027.

Se um aumento te passa para o escalão seguinte, só os euros acima da linha pagam a taxa nova. Ninguém fica a perder por ganhar mais 50 €, diga o que disser o colega do café.

#tabela(
  columns: (1fr, 1fr, auto),
  align: (right, right, right),
  nota: [Limite de cada fatia. Há mais três, até 48%. Os valores de 2027 foram aprovados no Parlamento e esperavam publicação em 23 de dezembro de 2026.],
  ([2026, até], [2027, até], [Taxa]),
  ([8 342 €], [8 666 €], [12,2%]),
  ([12 587 €], [13 075 €], [15,2%]),
  ([17 838 €], [18 530 €], [20,7%]),
  ([23 089 €], [23 985 €], [23,6%]),
  ([29 397 €], [30 538 €], [30,6%]),
  ([43 090 €], [44 762 €], [34,6%]),
)

Somadas as fatias, a Marta chega a 8 682 €. É a *coleta*. Só aqui entram as faturas: as *deduções* abatem à coleta, euro por euro.

== Juntos pagam menos 1 072 €

O Rui ganha o salário mínimo de 2026 e não paga IRS @at-cirs-70. A Marta paga 8 432 €. Se entregarem juntos, as Finanças somam os dois rendimentos, dividem por dois, calculam o imposto e multiplicam por dois @at-cirs-69. Parte do salário da Marta desce para as fatias baixas que o Rui deixou vazias.

#figura(fig.junto-separado, flutua: top, nota: [IRS de 2026, só com 250 € de deduções cada um. A Clara fica fora da conta. Ao cêntimo, a diferença é 1 072,42 €.])

Vale para casados e para quem vive em *união de facto* há mais de dois anos @at-cirs-59 @pgdl-uniao-facto. A prova mais simples é terem os dois a mesma morada fiscal durante esse tempo. Mudem-na no dia em que vão viver juntos.

Têm de o escolher os dois, e a escolha só dura um ano @at-cirs-59. Se deixarem passar 30 de junho sem confirmar o IRS automático, ele segue sozinho em separado @at-cirs-58a.

#dica([Simula o IRS em conjunto e em separado], vale: [1 072 € por ano], euros: 1072, demora: [5 min])[No Portal das Finanças, autentiquem-se os dois e comparem “separada” com “conjunta”. Quanto mais diferentes os salários, maior o ganho. Se um dos dois ganha pouco acima do salário mínimo, pode ser ao contrário.]

== As faturas que te devolvem dinheiro

Pede fatura com o teu número de contribuinte. Uma parte do que gastas volta no IRS.

#tabela(
  columns: (1.5fr, 0.7fr, 1fr),
  align: (left, right, right),
  nota: [Máximos por casa, menos as gerais, que são por pessoa. Quem cria os filhos sozinho abate 45% das gerais, até 335 €.],
  ([Despesa], [Abate], [Máximo]),
  ([Gerais @at-cirs-78b], [35%], [250 €]),
  ([Saúde @at-cirs-78c], [15%], [1 000 €]),
  ([Educação @at-cirs-78d], [30%], [800 €]),
  ([Renda, 2026 @at-cirs-78e], [15%], [900 €]),
  ([Renda, 2027 @at-cirs-78e], [15%], [1 000 €]),
  ([Lares @at-cirs-84], [25%], [403,75 €]),
  ([IVA de setores @at-cirs-78f], [15 a 100%], [250 €]),
)

As gerais enchem-se com 714 € de compras: supermercado, luz, roupa. O IVA pede mais atenção. O passe mensal devolve o IVA todo e o ginásio 30%. Restaurantes, cabeleireiro, oficina e, desde 2026, livros e espetáculos devolvem 15% @at-cirs-78f.

#ecra("efatura.jpg", site: "faturas.portaldasfinancas.gov.pt", data: [23 de dezembro de 2026], marcas: ((29mm, 46.8mm),), chaves: ([Entra aqui. Depois: Adquirente, Resolver Pendências.],))

As faturas *pendentes* são as que o sistema não soube arrumar. Enquanto lá estiverem, não contam. Na farmácia e na ótica, o que tem IVA a 23% só é saúde com receita médica @at-cirs-78c. Associa a receita à fatura: 400 € valem 60 €.

#dica([Tens a mãe ou o avô a viver contigo?], vale: [635 € por ano], euros: 635, demora: [5 min])[Se não recebe mais do que a pensão mínima, 341,08 € por mês em 2026 @dr-ias-2026, abates 635 € @at-cirs-78a. Se forem dois, são 525 € por cada um. Têm de ter a tua morada, e entregas a declaração à mão, com o NIF no quadro 7B do rosto.]

== O teto de que ninguém te avisa

Saúde, educação, renda, lares, IVA e PPR partilham um só teto @at-cirs-78. Quanto mais ganhas, mais baixo fica. De fora ficam só as despesas gerais e os filhos ou pais a cargo.

#figura(fig.teto, flutua: top, nota: [Regras de 2026. 1 000 + 1 500 × (80 000 − 37 380) ÷ (80 000 − 8 342) = 1 892 €])

Imagina alguém de 34 anos com o salário da Marta, a entregar sozinho. Tem 900 € da renda, 180 € de saúde, 600 € de um curso e 150 € de IVA: 1 830 €. O teto é 1 892 €.

Se em dezembro puser 2 000 € num PPR à espera de 400 €, recebe 62 €. Os outros 338 € desaparecem. Quando é que um PPR compensa mesmo assim? Está no #cap("ppr").

#regra[Antes do PPR de dezembro, soma as deduções que já tens. Se estás no teto, o PPR não te devolve nada este ano.]

== As datas que mandam em 2027

#figura(fig.calendario-irs, flutua: top, nota: [IRS dos rendimentos de 2026.])

#passos(
  [*Até 1 de março*, valida as faturas e confirma o agregado @at-cirs-58a. O prazo normal, 28 de fevereiro, calha a um domingo.],
  [*Até 15 de março*, sai a lista das deduções @at-cirs-78b.],
  [*De 16 a 31 de março*, reclamas das gerais e do IVA @at-cirs-78b. O resto corrige-se no Anexo H @at-cirs-78g.],
  [*De 1 de abril a 30 de junho*, entregas @at-cirs-60.],
  [*Até 31 de agosto*, pagas ou recebes @at-cirs-97 @at-cirs-96.],
)

Podes dar 1% do teu IRS a uma instituição sem gastar um cêntimo: sai da parte do Estado @at-cirs-152. Marca só a caixa do IRS. A do IVA, ao lado, sai do teu reembolso.

#soca[Reembolso grande não é prémio, é imposto que adiantaste a mais. Em novembro de 2026 os descontos caíram para metade @dr-retencao-nov-2026. O reembolso de 2027 pode vir mais curto sem o teu imposto ter subido.]

#dica([Declara a quota do sindicato], vale: [83 € por ano], euros: 83, demora: [5 min])[Conta a dobrar, até 1% do salário bruto @at-cirs-25. Uma quota de 200 € abate 400 € ao rendimento. No escalão dos 20,7% são 82,80 €. Se pagas por débito direto, confirma no Anexo A, quadro 4A.]

#regra[Nunca entregues à primeira. Simula, muda uma coisa de cada vez e só depois carrega em submeter.]

#hoje(
  [Valida as faturas pendentes no e-Fatura.],
  [Associa as receitas médicas às faturas a 23%.],
  [Confirma que têm a mesma morada fiscal.],
  [Soma as deduções antes de reforçares o PPR.],
  [Marca 1 de março e 30 de junho na agenda.],
)

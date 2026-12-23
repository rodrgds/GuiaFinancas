#import "../components.typ": *
#import "../figs/20.typ" as fig

#chapter([Como usar um], [PPR], [pelas razões certas], part: "Parte IV · Investir", numero: 20, id: "ppr", resumo: [O que te devolvem no IRS, o que custa sair e como fugir de um PPR caro.])
#ficha(vale: [até 400 € por ano], demora: [meia hora], onde: [no comparador da ASF])

#abertura("E")[m dezembro, todos os bancos se lembram da tua reforma. O anúncio diz que o Estado te devolve 400 €. É verdade para algumas pessoas. Para outras, o PPR devolve zero e fica a cobrar comissões durante trinta anos.]

Passaram cinco anos. A Inês fez 30 e consegue pôr 2 000 € por ano para a reforma. Antes de assinar, pegou na calculadora.

== O nome diz pouco

Um *PPR* (plano poupança-reforma) é um regime de impostos colado a um de três produtos @asf-ppr-formas. Só tens capital garantido se o contrato o disser.

#figura(fig.ppr-formas, nota: [Em baixo, quem vigia cada um.])

== O que te devolvem, e quando

O Estado desconta 20% do que entregaste no IRS que pagas no ano seguinte, até um máximo que depende da idade @at-ppr-21.

#tabela(
  columns: (1fr, auto, auto),
  nota: [Regras de 2026, sem alterações no orçamento de 2027.],
  ([Idade a 1 de janeiro], [Recebes até], [Se entregares]),
  ([Menos de 35], [400 €], [2 000 €]),
  ([35 a 50], [350 €], [1 750 €]),
  ([Mais de 50], [300 €], [1 500 €]),
)

Há dois travões que o anúncio não diz:

- *Tens de ter IRS para pagar.* Ninguém recebe mais do que o imposto que lhe calhou. Aos 25 anos, com o IRS Jovem a isentar 100% do salário @at-cirs-12b, um PPR devolvia à Inês zero. Aos 30 ainda tem metade isenta, por isso simula primeiro.
- *Tens de ter espaço no teto.* O PPR partilha um limite com a saúde, a renda, a escola e as faturas @at-cirs-78. Se já o encheste, não sobra nada. A conta está no #cap("irs").

#dica([Simula o IRS antes de pores dinheiro num PPR], vale: [até 400 € por ano], euros: 400, demora: [15 min])[Na declaração do ano passado, vê a coleta e soma as deduções. Simula com e sem 2 000 € no Anexo H, quadro 6-B. Se o imposto não mexer, o PPR não te devolve nada.]

== Declarar ou não declarar

Quase ninguém te diz que podes ter um PPR e não o pôr no IRS. Perdes a devolução e ganhas liberdade.

#tabela(
  columns: (1fr, auto, auto),
  align: (left, left, left),
  nota: [Imposto só sobre o ganho. \* Depois de oito anos.],
  ([], [Declaras], [Não declaras]),
  ([À entrada], [até 400 €], [nada]),
  ([Sais num caso da lei], [8%], [8%]),
  ([Sais por outra razão \*], [8,6% e multa], [8,6%]),
)

Os casos da lei são a reforma, os 60 anos, doença grave, incapacidade, desemprego de longa duração ou prestações da casa @asf-ppr-resgate. Em regra, conta só o que entregaste há mais de cinco anos @at-ppr-21.

Fora disso, o ganho paga 21,5%. Baixa para 17,2% depois de cinco anos e para 8,6% depois de oito, se 35% das entregas foram na primeira metade do contrato @at-ppr-21 @at-cirs-5. A multa é só para quem declarou: devolves o que recebeste, mais 10% por ano. Se foram 400 € há cinco anos:

#conta([400 € + 5 × 40 € = 600 € a devolver])

Se não vais receber nada, apaga o PPR do Anexo H antes de entregares o IRS. Senão ficas preso às regras sem ganhar nada com isso.

#regra[Declara o PPR só se ele te baixar o imposto. Se não baixar, apaga-o do Anexo H e ficas livre.]

== PPR ou ETF

A Inês fez a conta até aos 50 anos: 2 000 € por ano, o mesmo mercado, só mudam os custos e os impostos. Os reembolsos do IRS, 400 € até aos 34 anos e 350 € depois, vão para o ETF.

#figura(fig.ppr-etf, flutua: top, nota: [Exemplo ilustrativo. 7% por ano antes de custos, já depois dos impostos, a sair num caso da lei.])

O PPR barato acaba 13 824 € à frente do ETF. O caro também ganha, mas só por *3 829 €*. E essa vantagem vive toda na parte às riscas. Se gastares os reembolsos, ou não tiveres IRS para os receber, o PPR caro fica 9 467 € atrás.

#regra[Um PPR vale pelo reembolso que investes e pelo custo baixo. Nestas contas, sem reembolso, perde para o ETF acima de 0,8% por ano.]

== O teu PPR é caro?

A ASF, que vigia os seguros e os fundos de pensões, tem um comparador público @asf-ppr-comparador. Os PPR que são fundos de investimento não aparecem lá: nesses, lê os custos correntes na folha, como no #cap("etf").

#ecra("asf-ppr.jpg", site: "fat.asf.com.pt/web/site-asf/plataforma-ppr", data: [23 de dezembro de 2026], marcas: ((78mm, 13.4mm),), chaves: ([Chegas aqui por Supervisão, Plataforma de comparação. Compara a comissão por ano, não o rendimento do ano passado.],))

Se o teu é caro, não o resgates: *transfere-o*. O dinheiro vai direto de uma entidade para a outra, com as datas das tuas entregas @dr-ppr. Não conta como saída, por isso não há multa.

#dica([Muda de PPR sem sair do PPR], vale: [250 € por ano], euros: 250, demora: [30 min])[Com 20 000 € investidos, passar de 2% para 0,75% de custo são 250 € por ano. Pede a transferência à entidade nova, é ela que trata do resto. Pergunta antes quanto cobra a antiga.]

#guiao([Para a entidade nova])[Olá. Quero transferir para aí o meu PPR, que está em [entidade], contrato [número]. Não quero resgatar. Enviem-me a proposta, o custo total por ano e a comissão que a entidade atual pode cobrar pela transferência.]

== Pagar a casa com o PPR

Cinco anos depois de cada entrega, podes usar esse dinheiro nas prestações do crédito da casa onde vives @asf-ppr-resgate. Pagas 8% sobre o ganho e ficas com o que o IRS te devolveu @at-ppr-21.

Imagina que os 2 000 € que a Inês entregou aos 30 valem 2 700 € aos 35. O imposto são 56 € (8% de 700 €). Num ETF com os mesmos cinco anos seriam 157 € (22,4%) @at-maisvalias-43. E os 400 € do IRS já cá cantam.

Só dá para prestações. Abater a dívida de uma vez sem penalização acabou no fim de 2024 @df-ppr-fim-excecional.

#soca[Há PPR em nome de crianças. Não te descontam nada no IRS, porque a dedução é de quem tem o PPR em seu nome @at-ppr-21. Se é para o futuro delas, faz as contas no #cap("familia").]

#perguntas(
  ([Somos dois. O limite é a dobrar?], [É um por pessoa @at-ppr-21. A Marta e o Rui, com menos de 35, podem ir até 400 € cada um, se os dois tiverem IRS para pagar.]),
  ([Posso ter vários PPR?], [Podes, mas o limite no IRS é um só para todos.]),
  ([O meu tem capital garantido. É mau?], [Não, se vais usar o dinheiro em breve. Se faltam trinta anos, vê o que a inflação lhe faz (#cap("antes")).]),
)

#hoje(
  [Procura quanto custa o teu PPR por ano.],
  [Vê quanto pagaste de IRS no ano passado.],
  [Simula o IRS com e sem PPR.],
  [Compara três PPR no site da ASF.],
  [Pede a transferência se o teu for caro.],
)

#import "../components.typ": *
#import "../figs/21.typ" as fig

#chapter([Como tratar dos], [impostos], [sobre investimentos], part: "Parte IV · Investir", numero: 21, id: "impostos", resumo: [Mais-valias, exclusão por prazo, englobamento, Anexo J, cripto e intermediários.])
#ficha(vale: [840 € em 10 000 € de lucro], demora: [10 minutos, antes de vender], onde: [na corretora e no IRS])

#abertura("V")[ender é carregar num botão. O imposto chega no ano seguinte e depende de coisas que o botão não mostra: a data em que compraste, o país da corretora e o resto do teu IRS.]

A Inês aprendeu isto com a mãe. A Teresa comprou dez unidades do mesmo fundo em 2018, 2021, 2024 e 2026. Em 2027 quer vender vinte para trocar as janelas de casa. Se ainda não vendeste nada, lê só a secção do Anexo J.

== O imposto encolhe com os anos

O lucro de uma venda chama-se *mais-valia*: preço de venda, menos preço de compra, menos comissões @at-cirs-51. Paga 28% @at-cirs-72. Nos títulos cotados em bolsa e nos fundos abertos, que incluem os ETF, uma parte do lucro deixa de contar ao fim de dois anos @at-maisvalias-43.

#figura(fig.exclusao, flutua: top, nota: [Parte do lucro que conta para o imposto. 28% × 70% = 19,6%])

Num lucro de 10 000 €, quem vende até aos dois anos paga 2 800 €. Quem espera pelos oito paga 1 960 €.

#dica([Vê a data de compra antes de carregares em vender], vale: [280 €], euros: 280, demora: [2 min])[Num lucro de 10 000 €, vender aos 7 anos e 11 meses custa 2 240 € de imposto. Um mês depois custa 1 960 €. Se o dinheiro pode esperar, esse mês vale 280 €. O preço é que pode mexer entretanto.]

== Saem primeiro as mais antigas

A Teresa não escolhe que unidades vende. Para as Finanças, saem sempre as que comprou há mais tempo @at-maisvalias-43. Cada compra leva a sua data e o seu preço.

#figura(fig.fifo, flutua: top, nota: [Exemplo ilustrativo. A Teresa vende 20 das 40 unidades.])

Vende as vinte a 130 € cada uma, sem comissões. As de 2018 já passaram os oito anos. As de 2021 passaram os cinco.

#tabela(
  columns: (1fr, auto, auto, auto),
  align: (left, right, right, right),
  total: true,
  ([Compra], [Lucro], [Conta], [Tributado]),
  ([2018, a 60 €], [700 €], [70%], [490 €]),
  ([2021, a 80 €], [500 €], [80%], [400 €]),
  ([Total], [1 200 €], [], [890 €]),
)

#conta([890 € × 28% = 249,20 €], [sem o desconto dos anos: 336 €], caixa: true)

Se compras todos os meses, é igual: uma linha por cada compra que saiu. A corretora dá-te a lista no relatório anual.

A fila faz-se em cada corretora, à parte das outras @at-maisvalias-43. Quem tem o mesmo fundo em duas pode vender na que lhe dá menos imposto.

== O Anexo J não morde

A corretora estrangeira não preenche o IRS por ti. Tudo o que se passa lá fora vai ao *Anexo J* @at-estrangeiro.

O quadro 11 é o que toda a gente esquece. Entram lá as contas de dinheiro ou de títulos no estrangeiro, mesmo que não tenham rendido nada. Contam também aquelas em que só tens autorização para mexer @at-estrangeiro.

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  nota: [Anexos da declaração de IRS, o Modelo 3 @dr-portaria-104-2026.],
  ([Anexo], [O que lá pões]),
  ([*J*, quadro 8], [Juros e dividendos de fora]),
  ([*J*, quadro 9], [Vendas em corretora de fora]),
  ([*J*, quadro 11], [Todas as contas de fora]),
  ([*G*], [Vendas em corretora de cá]),
  ([*G1*], [Cripto com 365 dias ou mais]),
  ([*E*], [Juros de cá, se os juntares ao salário]),
)

Se o IBAN não começa por PT, a conta vai lá parar. Se começa, confirma onde estão os títulos. A Revolut, por exemplo, tem banco com IBAN português e guarda os investimentos numa empresa da Lituânia @revolut-trading-fees.

#regra[Tens conta num banco ou corretora de fora? Quadro 11 do Anexo J, todos os anos, mesmo que lá só estejam cinco euros.]

A corretora também cobra o seu imposto privado: o câmbio. Com 0,5% à ida e à volta, 2 000 € encolhem 19,95 €.

#figura(fig.cambio, flutua: top, nota: [Exemplo ilustrativo. 2 000 × 0,995 × 0,995 = 1 980,05 €])

Em dezembro de 2026 cobravam 0,25% na DEGIRO @degiro-precario-2026, 0,35% na Lightyear @lightyear-pricing-reg e 0,5% na XTB @xtb-taxas-2026. Muitos fundos têm uma versão negociada em euros. Escolhe essa e a comissão desaparece. O risco do dólar fica.

== Uma perda também vale dinheiro

As perdas de um ano abatem aos lucros do mesmo ano @at-maisvalias-43. Se sobrar perda, podes usá-la nos cinco anos seguintes, mas só se escolheres o *englobamento*: juntar esses resultados ao resto do teu IRS @at-cirs-55. Quem não puser essa cruz perde a perda.

O desconto dos anos também encolhe os prejuízos. Uma perda com oito anos só conta 70% @at-maisvalias-43. Até aos dois anos conta inteira.

#dica([Guarda as perdas da bolsa para os anos seguintes], vale: [até 560 €], euros: 560, demora: [15 min])[Vendeste com 2 000 € de prejuízo? Diz “sim” ao englobamento no Anexo G, quadro 15, ou no Anexo J, quadro 9.2. Podes poupar até 28% × 2 000 = 560 € em lucros futuros. No ano em que a usares, volta a simular.]

#soca[Na América, quem vende a perder tem de esperar 30 dias para recomprar, senão a perda não conta. O nosso Código do IRS não tem essa regra @at-cirs-55. Mas, se recomprares, o relógio dos dois, cinco e oito anos volta ao zero.]

== Juntar ao salário pode sair mais barato

Em vez dos 28%, podes pagar a taxa do teu escalão @at-cirs-72. Em 2026, quem tem rendimento coletável até 23 089 € está nos 23,6% ou abaixo @at-cirs-68. Como se chega a esse valor está no #cap("irs").

A Teresa ganha 1 500 € brutos e fica nos 20,7%. Se juntar os 890 €, paga 184,23 € em vez de 249,20 €. São 65 € por uma cruz.

Há um preço: tens de juntar tudo o que for da mesma categoria nesse ano @at-cirs-22. Juros e dividendos são uma, vendas são outra. E há quem não escolha. Se vendes com menos de 365 dias e estás no último escalão, juntas à força @at-cirs-72. Em 2026 começa nos 86 634 € @at-cirs-68. Para 2027 estão aprovados 89 995 € @ar-oe-2027.

#dica([Recupera imposto dos juros se ganhas pouco], vale: [158 € em 1 000 € de juros], euros: 158, demora: [20 min])[O banco já te tirou 28% @at-cirs-71. No 1.º escalão devias pagar 12,2% @at-cirs-68. Pede a declaração de juros ao banco em janeiro, põe todos no Anexo E e diz “sim” ao englobamento.]

#regra[Simula sempre com e sem englobamento antes de entregares. São dois cliques, e o portal faz a conta por ti.]

#perguntas(
  ([Comprei e não vendi. Declaro alguma coisa?], [O lucro não, porque só há mais-valia quando vendes @at-cirs-10. A conta no estrangeiro, sim.]),
  ([Quero mudar de corretora. Vendo tudo?], [Pede antes a transferência dos títulos. Não pagas imposto e guardas a data de compra @at-maisvalias-43. Em 2026 custava 20 € por posição na DEGIRO @degiro-precario-2026 e 25 € por título na XTB @xtb-transferencia-acoes.]),
  ([Já me tiraram imposto lá fora. Pago outra vez?], [Declara os dividendos por inteiro, antes desse imposto. A lei prevê um crédito para não pagares duas vezes @at-cirs-22.]),
  ([E as criptomoedas?], [Com 365 dias ou mais, o lucro fica em regra fora do imposto @at-cirs-10. Antes disso paga 28% @at-cirs-72.]),
)

#hoje(
  [Procura a data da tua compra mais antiga.],
  [Descarrega o relatório anual da corretora.],
  [Faz a lista das contas com IBAN estrangeiro.],
  [Vê quanto te cobram pelo câmbio.],
  [Simula o IRS com e sem englobamento.],
)

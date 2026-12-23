#import "../components.typ": *
#import "../figs/03.typ" as fig

#chapter([Como criar uma], [reserva], [antes de precisares dela], part: "Parte I · Organizar", numero: 3, id: "reserva", resumo: [Quantos meses guardar, onde pôr o dinheiro a render e como não o deixar preso.])
#ficha(vale: [72 € líquidos em 4 000 €], demora: [20 minutos], onde: [CTT, banco ou AforroNet])

#abertura("U")[ma avaria no carro, um dentista caro ou um despedimento chegam sem marcar hora. Sem dinheiro de lado, acabas no cartão de crédito. A *reserva de emergência* existe para pagares o golpe sem pedir dinheiro emprestado.]

As despesas anuais já têm lugar no #cap("orcamento"). Aqui entra só o que é necessário e sem data, numa almofada construída com poupança regular @todoscontam-poupar.

== Quantos meses tens de guardar

Não guardes o salário inteiro. Soma só o essencial num mês de aperto: casa e contas básicas, comida, transportes, saúde e prestações mínimas.

#conta([alvo = despesas essenciais × meses], caixa: true)

O número de meses depende da estabilidade do teu rendimento. Em Portugal, o subsídio de desemprego demora a cair, tem teto de 1 342,83 € por mês (em 2026) e nunca passa de 75% do líquido de referência @ss-desemprego (#cap("apoios")).

#tabela(
  columns: (1fr, auto),
  align: (left, right),
  nota: [Referência prática. Sobe o alvo se tens pessoas a cargo.],
  ([A tua situação], [Alvo]),
  ([Contrato sem termo, dois salários], [3 meses]),
  ([Um só salário ou filhos a cargo], [4 a 6 meses]),
  ([Recibos verdes ou renda instável], [6 ou mais]),
)

A Inês tem 25 anos, vive no Porto e depende de um salário. Os essenciais somam 1 025 € por mês (com a prestação do mestrado). Escolheu quatro meses: 4 100 €.

Como já tem 2 700 € no banco, faltam 1 400 €. A transferir 120 € no dia do salário, junta 1 440 € num ano e chega a 4 140 € ao fim de doze meses.

#figura(fig.ines-escada, flutua: top, nota: [Exemplo ilustrativo. 2 700 € iniciais + 12 × 120 € = 4 140 €, acima dos 4 100 € de alvo.])

#regra[Calcula o alvo pelos gastos essenciais, não pelo salário. Se assustar, fecha primeiro um mês e automatiza o resto.]

== Onde pôr a reserva a render

A reserva existe para estar inteira quando precisas dela, com *liquidez* (acesso rápido ao dinheiro sem perder capital).

Deixa um mês à ordem sem comissões (#cap("banco")) para uma urgência amanhã. O resto pode render sem risco. Em outubro de 2026, os novos depósitos a prazo pagavam em média 2,00% brutos @rankia-depositos-out2026; confirma sempre se permitem resgate antecipado.

Os *Certificados de Aforro Série F* têm capital garantido pelo Estado e taxa bruta de 2,500% em dezembro de 2026 @igcp-taxas-dezembro. Esse é o teto da taxa base, mas somam-se prémios de permanência a partir do 2.º ano @igcp-serie-f.

Em Portugal, os juros pagam 28% de IRS retido na fonte @at-cirs-71. Assim, 2,500% brutos dão 1,80% líquidos. Em 4 000 € num ano, recebes 0 € à ordem, 58 € num depósito a 2,00% e 72 € nos Certificados de Aforro.

#figura(fig.rende, flutua: top, nota: [Exemplo ilustrativo: 4 000 € num ano após 28% de IRS (depósito médio de 2,00% em out. 2026; Série F a 2,500% em dez. 2026).])

#soca[Os Certificados de Aforro são dívida pública portuguesa com capital garantido pelo Estado @igcp-serie-f. Rendem o mesmo a quem põe 100 € e a quem põe 50 000 €, coisa que o teu banco não faz. Os livros traduzidos nem os mencionam.]

== O truque dos três meses nos Certificados

A Série F tem uma regra: cada subscrição fica presa três meses, até ao primeiro vencimento de juros @igcp-serie-f. Depois disso podes resgatar tudo ou parte, e o dinheiro cai no IBAN até ao 7.º dia @igcp-serie-f.

Para não ficares preso, cria uma escada. A Inês deixou 1 025 € à ordem e pôs os outros 1 675 € em três fatias mensais (550 €, 550 € e 575 €). A partir do 4.º mês tem sempre uma parte livre e reforça 120 € por mês (o mínimo é 10 €) @igcp-serie-f.

#passos(
  [Abre a conta Aforro nos CTT, num Espaço Cidadão ou pelo BiG, com Cartão de Cidadão, NIF e comprovativo de IBAN @igcp-serie-f.],
  [Pede logo acesso ao AforroNet para fazer reforços online em cinco minutos, pagos por DUC @igcp-serie-f.],
)

#ecra(
  "igcp.jpg",
  site: "igcp.pt",
  data: [23 de dezembro de 2026],
  marcas: ((49mm, 10mm), (25mm, 43mm)),
  chaves: (
    [Acesso ao AforroNet, para reforços e resgates online.],
    [Ficha técnica oficial da Série F com taxas, limites e prazos.],
  ),
)

#dica([Tira a reserva da conta à ordem], vale: [72 € líquidos por ano], euros: 72, demora: [20 min])[Por cada 4 000 € parados a 0%, perdes 72 € líquidos por ano face à Série F a 2,500% (dezembro de 2026) @igcp-taxas-dezembro. Abre conta nos CTT ou Espaço Cidadão e reforça online no AforroNet.]

== Contas remuneradas: o que confirmar

Várias plataformas digitais pagam juros sobre saldo parado. Em dezembro de 2026, a Lightyear anunciava 2,55% em poupanças @lightyear-pricing-reg. A Trade Republic pagava taxa variável do BCE com IBAN português (PT50) e retenção automática de 28%, via sucursal aberta em julho de 2026 @traderepublic-sucursal-pt @traderepublic-ficha-pt. A Trading 212 pagava juros diários em euros até 100 000 € @trading212-interest-transfer.

Antes de pores lá a reserva, confirma três coisas:

- *Quem garante:* um depósito bancário difere de um fundo de mercado monetário (na app aparece como *QMMF*), que é um investimento.
- *Retém IRS cá?* Sem retenção, declaras juros e IBAN estrangeiro no Quadro 11 do Anexo J @at-estrangeiro (#cap("impostos")).
- *Prazo de volta:* confirma se o dinheiro cai na tua conta no próprio dia.

#regra[Na reserva, pergunta primeiro quem garante o dinheiro e em quantos dias volta. A taxa de juro vem só depois.]

== O que está mesmo garantido

Em regra, o *Fundo de Garantia de Depósitos* protege depósitos elegíveis até 100 000 € por pessoa e por banco @bportugal-garantia. Quem deixa 150 000 € no mesmo banco fica com 50 000 € de fora; divididos por dois bancos (75 000 € em cada um), ficam todos cobertos.

#figura(fig.garantia, flutua: top, nota: [Exemplo ilustrativo. 100 000 € de limite por pessoa e por banco.])

Esta garantia não cobre ações, obrigações nem fundos @bportugal-garantia. Também não trava a *inflação* (subida geral dos preços), mas a reserva serve para te segurar amanhã, não para ganhar à bolsa.

#regra[Nunca metas a reserva em ações ou fundos que oscilam. Se o mercado cair no dia em que perdes o emprego, vendes com prejuízo.]

#perguntas(
  ([Junto a reserva antes de pagar dívidas caras?], [Fecha primeiro um mês de essenciais, ataca as dívidas caras (#cap("credito")) e só depois completa a reserva. No #cap("antes"), a Inês compara as duas ordens e poupa 113 €.]),
)

#hoje(
  [Soma um mês das tuas despesas essenciais.],
  [Deixa um mês à ordem sem comissões.],
  [Abre conta Aforro nos CTT ou Espaço Cidadão.],
  [Divide a primeira entrada por três meses.],
  [Programa o reforço no dia do salário.],
)

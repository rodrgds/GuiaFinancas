#import "../components.typ": *
#import "../figs/13.typ" as fig

#chapter([Como pagar], [a casa], [sem a pagar duas vezes], part: "Parte III · Viver", numero: 13, id: "habitacao", resumo: [Ler a proposta do banco, escolher a taxa, tirar o seguro de lá e amortizar da maneira que poupa mais juros.])
#ficha(vale: [7 539 € numa só amortização], demora: [15 minutos], onde: [no teu banco])

#abertura("A")[ Marta e o Rui pedem 198 000 € para a casa de Setúbal. Se nada mudar em 35 anos, devolvem 379 270 €. A diferença são 181 270 €, quase outra casa. Uma parte é inevitável. A outra decide-se em meia dúzia de conversas com o banco.]

Ainda estás a decidir se compras? Começa no #cap("casa"). Já tens crédito? Salta para a terceira secção.

== Lê duas linhas da ficha

Pede a *FINE* a três bancos, na mesma semana, com o mesmo montante e o mesmo prazo. É a ficha com o custo do crédito, com as mesmas linhas em todos os bancos @bportugal-contratar-habitacao.

A *TAN* é só o juro. Numa taxa variável, soma a *Euribor*, que muda com o mercado, e o *spread*, que é a margem do banco. A 22 de dezembro de 2026, a Euribor a 6 meses estava em 3,162% @euribor-rates-dez2026.

A *TAEG* junta juros, seguros, comissões e impostos numa percentagem por ano. O *MTIC* é a mesma coisa em euros, até ao último dia. Um spread baixo com um seguro caro parece ótimo no anúncio e perde nestas duas linhas.

#fig.fine

Depois de receberes a proposta, a lei não te deixa aceitá-la nos primeiros sete dias @pgd-dl-74a-2017. Se alguém tem pressa, não és tu.

#regra[Pede a FINE com e sem os produtos do banco. Compara a TAEG e o MTIC, nunca o spread sozinho.]

== Um ponto custa 116 € por mês

Vê o que acontece a um crédito de 200 000 € a 35 anos quando a taxa passa de 3% para 4% e depois para 5%.

#figura(fig.tres-taxas, flutua: top, nota: [Total de juros em 35 anos, se a taxa nunca mudasse.])

De 3% para 4% são mais 116 € por mês e quase 49 000 € em juros. Ninguém adivinha a Euribor. O que podes saber hoje é se aguentas o segundo número.

#tabela(
  columns: (auto, 1fr, 1fr),
  align: (left, left, left),
  ([Taxa], [Como funciona], [Para quem]),
  ([*Variável*], [Muda com a Euribor. Amortizar fica grátis em 2027.], [Aguenta mais 120 € por mês e quer amortizar.]),
  ([*Mista*], [Fixa nos primeiros anos, depois variável.], [Tem o orçamento apertado agora, com filhos na creche.]),
  ([*Fixa*], [Igual até ao fim. Amortizar custa até 2%.], [Não aguentava uma subida e não conta amortizar.]),
)

Os bancos não devem passar dos 45% do rendimento líquido em prestações, já a contar com uma subida dos juros @bportugal-rec-1-2026. Para a Marta e o Rui, isso são 1 305 € por mês. Esse limite protege o sono do banco. Para o teu, testa a prestação num mês mau: #cap("credito").

Até aos 35 anos, o prazo pode ir aos 40 @bportugal-rec-1-2026. Com esses 5 anos a mais, a Marta e o Rui pagavam menos 50 € por mês e mais 27 167 € de juros. Ficaram nos 35.

#soca[Os americanos fixam a taxa por 30 anos e trocam de crédito quando os juros descem. Cá, o normal é variável ou mista. E os juros de créditos assinados depois de 2011 não abatem no IRS @at-cirs-78e.]

== Traz o seguro de vida de fora

O banco pode exigir seguro de vida, mas tem de aceitar o de outra seguradora com cobertura equivalente @bportugal-vida-habitacao @pgd-dl-74a-2017. Um intermediário do ramo fala em poupar entre 35% e 60% @doutorfinancas-seguro-vida. O que podes perder é o desconto no spread, e é aí que se faz a conta.

#dica([Pede três preços de seguro de vida fora do banco], vale: [297 € por ano], euros: 297, demora: [uma hora])[Em 180 000 € a 30 anos, trocar um seguro de 70 € por um de 35 € poupa 35 € por mês. Se o spread subir 0,10 pontos, a prestação sobe 10 €. Ficam quase 25 € por mês.]

Nem sempre compensa. Na ficha da Marta e do Rui, sair com tudo sobe o spread meio ponto. São mais 60 € por mês, e o seguro inteiro custa 45 €. Ficam no banco e voltam a fazer a conta todos os anos, porque o seguro encarece com a idade.

Ao comparar, confirma que a invalidez coberta é a mesma. As siglas *IAD* e *ITP* parecem primas e pagam em situações muito diferentes: vê o #cap("seguros"). Só cancelas a apólice antiga quando o banco aceitar a nova por escrito.

== Ao amortizar, corta no prazo

No início, quase tudo o que pagas são juros. Num crédito de 200 000 € a 35 anos e a 4%, a primeira prestação tem 667 € de juros e 219 € de casa. Só ao fim de quase 18 anos é que a casa passa à frente.

#figura(fig.onde-vai, flutua: top, nota: [Exemplo ilustrativo. 200 000 € a 35 anos, com taxa de 4%.])

*Amortizar* é entregar dinheiro a mais para baixar a dívida. Cada euro que entregas cedo deixa de pagar juros durante décadas. O banco pergunta-te, ou devia perguntar, se queres baixar a prestação ou o prazo.

#figura(fig.amortizar, nota: [Juros poupados com 5 000 €. Faltam 200 000 €, 30 anos, taxa de 4%.])

#dica([Ao amortizar, pede para baixar o prazo], vale: [7 539 €], euros: 7539, demora: [15 min])[Com os mesmos 5 000 €, baixar a prestação poupa 3 593 € em juros. Baixar o prazo poupa 11 133 € e tira-te 17 meses de crédito. Escreve “redução do prazo” no pedido e avisa sete dias úteis antes da prestação @pgd-dl-74a-2017.]

Se o banco complicar, aceita a prestação mais baixa. São menos 24 € por mês. Junta-os e amortiza 286 € todos os anos: chegas quase ao mesmo sítio.

Até ao fim de 2026, o banco pode cobrar até 0,5% na taxa variável @pgd-dl-74a-2017. O Orçamento para 2027 proíbe essa comissão a partir de janeiro. Foi promulgado a 23 de dezembro e falta sair em Diário da República @ar-oe-2027. Com taxa fixa, ou na parte fixa da mista, continua a poder ir aos 2%.

#regra[Amortiza só depois de teres a reserva feita. Dinheiro que entra na casa não volta a sair quando o carro avaria.]

== Baixa a prestação que já tens

Leva ao teu banco a FINE de outro. Menos 0,30 pontos no spread, em 180 000 € a 30 anos, são 30 € por mês, ou 365 € por ano. O banco não pode cobrar nada por analisar o pedido @pgd-dl-74a-2017.

#guiao([Para o teu gestor de conta])[Olá. Tenho convosco o crédito à habitação n.º \[número\], com spread de \[1,20\]%. Outro banco propõe-me \[0,90\]%, e envio a FINE em anexo. Que spread me fazem, e com que produtos associados? Agradeço resposta por escrito até \[data\]. Se não chegarmos lá, avanço com a transferência.]

Se disserem que não, muda. O banco antigo tem 10 dias úteis para passar os dados ao novo, e os seguros que tens continuam válidos @pgd-dl-74a-2017.

#perguntas(
  ([Amortizo ou invisto?], [Amortizar a 3,8% é ganhar 3,8% sem risco nem imposto. Um depósito tinha de render 5,3% para dar o mesmo depois dos 28% @at-cirs-71. Bolsa é outra conversa: #cap("antes").]),
  ([Posso usar o PPR?], [Para pagar prestações da casa onde vives, sim, com entregas feitas há pelo menos cinco anos @asf-ppr-resgate. Para amortizar, já não: a exceção acabou no fim de 2024 @df-ppr-fim-excecional. Vê o #cap("ppr").]),
  ([E se não conseguir pagar?], [Fala com o banco antes de falhares. Se já há atraso, ele tem de te pôr no *PERSI*, um processo gratuito para negociar a dívida. Enquanto durar, não te pode levar a tribunal @pgd-dl-227-2012.]),
)

#hoje(
  [Procura na FINE o spread e os produtos associados.],
  [Pede três preços de seguro de vida.],
  [Pergunta ao banco quanto custa tirar o seguro.],
  [Escreve “redução do prazo” na próxima amortização.],
  [Envia a mensagem ao gestor de conta.],
)

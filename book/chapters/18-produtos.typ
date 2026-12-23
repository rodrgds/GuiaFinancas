#import "../components.typ": *
#import "../figs/18.typ" as fig

#chapter([Como escolher], [investimentos], [que consegues explicar], part: "Parte IV · Investir", numero: 18, id: "produtos", resumo: [Do Aforro à cripto: o que podes perder, quando podes sair e o que podes ignorar.])
#ficha(vale: [até 72 € por ano em 5 000 €], demora: [meia hora], onde: [no AforroNet])

#abertura("H")[á centenas de produtos à venda e quase todos cabem em cinco degraus. Se souberes em que degrau estás, já sabes o que podes perder. O resto é o nome bonito que o banco lhe pôs.]

A Inês pagou o mestrado e encheu a reserva. Tem 300 € livres por mês e quer saber para onde podem ir.

== Do mais calmo ao mais bravo

#figura(fig.escada-risco, nota: [A altura mostra a ordem, não é uma medida exata.])

- *Depósito:* emprestas ao banco. Tens garantia até 100 000 € por pessoa e por banco @bportugal-garantia.
- *Certificados:* emprestas ao Estado português, que garante o capital.
- *Obrigação:* emprestas a uma empresa ou a um Estado. Se venderes antes do fim, podes perder @todoscontam-obrigacoes.
- *Ação:* ficas dono de uma fatia de uma empresa. Se ela corre mal, a fatia também @todoscontam-acoes.
- *Fundo:* um saco com muitas ações ou obrigações, comprado com o dinheiro de muita gente.
- *Cripto:* não há empresa, juro nem Estado por trás. Podes perder tudo e não há fundo que te compense @esma-cripto.

== O Estado pede-te emprestado

Para capital garantido, o Estado tem dois produtos só para particulares. As regras estão nas fichas do IGCP, a agência que gere a dívida pública @igcp-serie-f @igcp-tesouro-5. Nos dois, os 28% de IRS sobre os juros já vêm descontados @at-cirs-71.

#tabela(
  columns: (auto, 1fr, 1fr),
  align: (left, left, left),
  nota: [Fichas do IGCP, dezembro de 2026. Taxas antes do IRS.],
  ([], [Aforro Série F], [Tesouro Série 5]),
  ([Prazo], [15 anos], [10 anos]),
  ([Taxa], [Euribor a 3 meses até 2,5%, mais prémio], [Fixa, de 2,35% a 3,35%]),
  ([Juros], [De 3 em 3 meses, somam ao que tens], [Uma vez por ano, caem na conta]),
  ([Mínimo], [100 €], [1 000 €]),
  ([Podes sair], [Ao fim de 3 meses], [Ao fim de 1 ano]),
)

#figura(fig.aforro-tesouro, flutua: top, nota: [Taxa bruta de cada ano. O Aforro supõe a taxa base sempre nos 2,5%.])

Em dezembro de 2026, a taxa base do Aforro está no máximo, 2,5% @igcp-taxas-dezembro. Se lá ficar, o Aforro paga mais em todos os anos. Com 5 000 € durante dez anos, depois do imposto:

#conta([Aforro: 1 158 € de juros], [Tesouro: 976 € de juros])

São *182 €* a favor do Aforro. Mas a taxa dele mexe e a do Tesouro não. Se a base descer abaixo de 2,2%, o Tesouro passa a pagar mais todos os anos. Um aposta que os juros aguentam, o outro protege-te se descerem. Podes ter os dois.

#dica([Não resgates a Série E], vale: [até 72 € por ano], euros: 72, demora: [2 min])[Compraste Aforro entre o fim de 2017 e junho de 2023? É a Série E, que já não se vende. Paga até 3,5%, mais 1 ponto a partir do 6.º ano @igcp-serie-e. Trocar 5 000 € dela por Série F custa-te até 72 € limpos por ano. Se precisares de dinheiro, tira da F.]

#soca[Aforro e Tesouro só existem cá, e nenhum livro estrangeiro tos explica. Ter os dois não é dividir o risco: o devedor é sempre o Estado português.]

== Um fundo do mundo chega

Um *índice* é uma lista de empresas com regras fixas. Um *ETF* é um fundo que copia essa lista e se compra na bolsa, como uma ação. Em vez de adivinhares a empresa certa, ficas com um bocadinho de todas.

Dois índices mundiais aparecem em quase todas as apps:

#tabela(
  columns: (1fr, auto, auto),
  nota: [Dados de 30 de novembro de 2026.],
  ([], [MSCI World], [FTSE All-World]),
  ([Empresas], [1 249], [4 196]),
  ([Países emergentes], [não], [sim]),
  ([Peso dos EUA], [73%], [63%]),
  ([As 10 maiores], [26%], [25%]),
)

Os números vêm das fichas oficiais @msci-world-factsheet @vanguard-vwce-factsheet. Repara nos Estados Unidos. Se juntares um fundo americano a um MSCI World, em partes iguais, ficas com 86% do dinheiro num só país.

#figura(fig.sobreposicao, flutua: top, nota: [Dois nomes, quase as mesmas empresas.])

#regra[Conta empresas diferentes, não fundos. Um segundo fundo só entra se trouxer alguma coisa que o primeiro não tem.]

== Mantém a proporção

A Inês dividiu os 300 € por prazos: 200 € em Aforro, para a entrada de uma casa, e 100 € num fundo do mundo, para daqui a trinta anos.

A divisão que escolheres vai fugir-te. Imagina 60% e 40%, com 10 000 €. As ações sobem 50% e, sem fazeres nada, passas a ter 69% em ações. Ficaste mais arriscado enquanto dormias.

#figura(fig.reequilibrar, flutua: top, nota: [Exemplo ilustrativo. 60% de 13 000 € são 7 800 €.])

*Reequilibrar* é voltar aos 60 e 40. Faz-se uma vez por ano, num dia marcado, e obriga-te a vender o que subiu. Como ninguém tem vontade, marca-se.

#dica([Reequilibra com dinheiro novo], vale: [112 € no exemplo], euros: 112, demora: [10 min])[Vender 1 200 € de ações com um terço de ganho custa 112 € de imposto (400 € × 28%). Se em vez disso puseres os próximos 2 000 € só na parte calma, voltas aos 60 e 40 sem vender nada.]

== O que podes deixar passar

Nada disto é proibido. Só não faz falta para começar.

- *Ações soltas:* uma empresa pode falir, 4 000 ao mesmo tempo é mais difícil. Se gostas, usa dinheiro que não te estraga o ano.
- *Cripto:* a mesma medida. E confirma que a plataforma tem autorização na União Europeia @esma-cripto.
- *CFD:* apostas a crédito no preço. A 23 de dezembro de 2026, o aviso obrigatório da XTB dizia que 79% das contas de particulares perdem dinheiro com eles @xtb-taxas-2026.
- *Produtos “complexos” do banco:* prometem o melhor de dois mundos em doze páginas. Antes de responderes, manda isto.

#guiao([Para o gestor de conta])[Olá. Obrigado pela proposta. Antes de decidir, preciso por escrito do KID (a folha oficial do produto), do custo total por ano em euros para 1 000 €, do que recebo no pior cenário e do que pago se sair ao fim de um ano.]

#regra[Só compras o que consegues explicar a um amigo: quem fica com o dinheiro, quanto podes perder e quando podes sair.]

#perguntas(
  ([A parte calma tem de ser em obrigações?], [Não. Certificados e depósitos também servem, e não caem.]),
)

#hoje(
  [Põe cada poupança tua num dos cinco degraus.],
  [Vê a taxa do mês em igcp.pt.],
  [Procura fundos repetidos na tua app.],
  [Escreve a tua proporção: ações e parte calma.],
  [Marca um dia por ano para a acertar.],
)

#import "../components.typ": *
#import "../figs/06.typ" as fig

#chapter([Como usar], [crédito], [sem ficares preso], part: "Parte I · Organizar", numero: 6, id: "credito", resumo: [Ler o custo real antes de assinar, fugir às armadilhas do cartão e sair de várias dívidas por ordem.])
#ficha(vale: [até 1 811 € em juros], demora: [15 minutos], onde: [na FIN e na app do banco])

#abertura("P")[edir dinheiro emprestado é pagar hoje com o salário de amanhã. Há créditos que fazem sentido, como comprar casa. O estrago começa quando compras um telemóvel “a 0%” ou um carro a dez anos a olhar só para a prestação.]

Um crédito lê-se em cinco minutos quando sabes onde está a armadilha. Depois testa-se no teu mês, e para quem já tem dívidas há uma ordem que poupa juros.

== O cartão e o “0%” da loja

Um cartão pago a 100% no fim do mês não cobra juros. O problema é pagar 5% ou 10% do saldo, ou viver em *descoberto* (conta a negativo). No 4.º trimestre de 2026 e no 1.º trimestre de 2027, a TAEG máxima legal para cartões e descobertos está nos 18,5% @bportugal-credito.

Manter 1 500 € em dívida rotativa durante um ano custa entre 250 € e 280 € só em juros e impostos, quase sem baixar o capital.

#dica([Muda o cartão de crédito para 100% hoje], vale: [250 a 280 € por ano], euros: 265, demora: [2 min])[Na app do banco, procura no cartão a *modalidade* ou *percentagem de pagamento* e escolhe 100% no fim do mês. Se pagas a 5% ou 10% do saldo, evitas pagar até 18,5% de TAEG sobre cada compra @bportugal-credito.]

A segunda armadilha está nas lojas: comprar “a 0%”. A *TAN* (Taxa Anual Nominal, só o juro) pode ser 0%. Mas o contrato traz muitas vezes comissão, seguro ou um cartão que cobra perto do limite legal fora da promoção.

Antes de assinares crédito ao consumo, exige a *FIN* (Ficha de Informação Normalizada) @bportugal-contratar-consumo. Na habitação chama-se *FINE* @bportugal-contratar-habitacao. Olha para três siglas @bportugal-credito. A TAN é só o juro. A *TAEG* (Taxa Anual de Encargos Efetiva Global) soma comissões, seguros e impostos. O *MTIC* (Montante Total Imputado ao Consumidor) dá a fatura total em euros.

#figura(fig.tan-taeg-mtic, flutua: top, nota: [Cada indicador inclui o anterior. O MTIC mostra a fatura completa em euros.])

#soca[Nos vídeos americanos mandam usar cartão de crédito para subir o *credit score*. Cá isso não existe. Os bancos consultam o mapa de responsabilidades de crédito do Banco de Portugal, que regista dívidas ativas e atrasos @bportugal-crc. Um cartão com limite alto até te prejudica quando pedes o crédito da casa.]

== O prazo comprido sai caro

Esticar o prazo é o truque mais velho dos stands e dos balcões. A prestação baixa, a dívida parece leve e o total de juros dispara.

Vê 10 000 € com TAN fixa de 8%, sem comissões nem seguros. A 36 meses pagas 313 € por mês e 1 281 € de juros. A 60 meses baixas para 203 €, mas pagas 2 166 € de juros. A 84 meses pagas 156 € por mês e 3 092 € de juros.

#figura(fig.prazo-custo, flutua: top, nota: [Exemplo ilustrativo: 10 000 € a TAN fixa de 8%, sem comissões nem seguros, valores arredondados ao euro.])

Passar de 36 para 84 meses alivia o mês em 157 €, mas acrescenta 1 811 € em juros. Num carro financiado a dez anos, 20 000 € a 10% custam 11 716 € só em juros (#cap("carro")), num bem que perde valor todos os meses.

#regra[Nunca compares créditos pela prestação nem pela TAN. Usa a TAEG e o MTIC com o mesmo valor e o mesmo prazo.]

== O crédito de hoje corta a casa de amanhã

Os bancos medem a *taxa de esforço* (peso das prestações no rendimento líquido). Desde agosto de 2026, o Banco de Portugal recomenda que não passe de 45%, já com margem para subida de juros @bportugal-rec-1-2026.

Cada prestação pequena rouba esse espaço. Na casa da Marta e do Rui (2 900 € líquidos), 45% são 1 305 €. Uma prestação automóvel de 300 € come esse limite logo à partida. A 30 anos e 4%, esses 300 € tiram cerca de 63 000 € ao crédito da casa, ou 53 000 € no teste de subida de juros (#cap("habitacao")).

Testa sempre a prestação no teu mês real:

#conta([sobra = rendimento − essenciais − anuais − reserva − prestações], caixa: true)

Se só sobra dinheiro num mês perfeito, o crédito é grande demais.

#regra[Antes de pedir crédito à habitação, fecha cartões parados e evita prestações novas. Cada euro em dívida encolhe a casa que podes comprar.]

== Como sair de várias dívidas por ordem

Quem não tem dívidas ao consumo pode saltar esta secção. Se tens várias, tira o mapa de crédito no Banco de Portugal (#cap("inicio")) para não deixares nenhuma de fora @bportugal-crc. Paga sempre os mínimos de todas e manda o extra para uma só.

O Tiago chegou a dever 7 800 € em três contratos e conseguia pagar 400 € por mês. Os mínimos somavam 200 €, pelo que sobravam 200 € mensais para atacar uma dívida de cada vez.

#tabela(
  columns: (1fr, auto, auto, auto),
  align: (left, right, right, right),
  nota: [Exemplo ilustrativo. Valores em euros.],
  ([Dívida], [Saldo], [Taxa], [Mín.]),
  ([Cartão], [3 000], [15%], [60]),
  ([Loja], [800], [9%], [40]),
  ([Pessoal], [4 000], [8%], [100]),
)

O Tiago tem dois caminhos. Atacar a taxa mais alta (o cartão a 15%) custa 727 € de juros e fecha o primeiro contrato ao mês 13. Atacar o saldo mais pequeno (a loja de 800 €) fecha uma dívida ao mês 4, por 762 € de juros. Em ambos fica livre ao mês 22.

#figura(fig.ordem-dividas, flutua: top, nota: [Exemplo ilustrativo: 400 €/mês no total. Diferença entre os dois métodos: 35 € em juros.])

A diferença são 35 €. A taxa mais alta poupa mais; o saldo mais pequeno dá alívio nove meses antes. O pior é pagar à sorte. Se o Tiago deixasse o cartão para o fim, pagava 919 € de juros, 192 € a mais.

Antes de uma *amortização* (devolver capital antes do prazo), pede ao banco por escrito o saldo exato e a eventual comissão. Numa consolidação, compara sempre o novo MTIC com tudo o que falta pagar hoje.

#aviso[Se já tens prestações em atraso, escreve ao banco hoje. A Rede de Apoio ao Cliente Bancário (RACE) presta informação e apoio gratuitos @bportugal-race. Não uses novo crédito para tapar um atraso sem comparares o novo MTIC com o que falta pagar.]

#regra[Paga os mínimos de todas as dívidas e concentra o dinheiro extra numa só, pela taxa mais alta ou pelo saldo mais pequeno.]

#hoje(
  [Muda o cartão de crédito para 100%.],
  [Pede o mapa de crédito no Banco de Portugal.],
  [Cancela cartões de crédito que não usas.],
  [Exige a FIN antes de assinar na loja.],
  [Ordena as dívidas por taxa ou por saldo.],
)

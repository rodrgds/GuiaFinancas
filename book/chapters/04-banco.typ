#import "../components.typ": *
#import "../figs/04.typ" as fig

#chapter([Como ter um], [banco de graça], [e que faz o que deve], part: "Parte I · Organizar", numero: 4, id: "banco", resumo: [Quanto custa a tua conta, como passar para 0 € ou 4 € e os direitos que te protegem.])
#ficha(vale: [até 100 € por ano], demora: [20 minutos], onde: [no teu banco])

#abertura("O")[lha para o extrato do mês passado. É quase certo que lá está uma linha de cinco a oito euros que não te comprou nada. Chama-se *comissão de manutenção*, e ainda leva 4% de imposto do selo em cima.]

A Marta e o Rui, em Setúbal, tinham duas contas individuais em bancos tradicionais. Ela pagava 4,95 € por mês na Caixa Geral de Depósitos; ele pagava 5,30 € no Santander. Com o imposto do selo, iam 127,92 € por ano só para guardar o ordenado.

== Quanto custa a tua conta

Nos preçários, o valor aparece quase sempre sem os 4% de *imposto do selo*. Uma conta de 8 € por mês custa na verdade 8,32 €, ou seja, 99,84 € por ano.

Para veres quanto pagas, abre os movimentos dos últimos doze meses na app e procura “comissão” ou “manutenção”. Depois compara todos os bancos no *Comparador de Comissões* do Banco de Portugal, que é gratuito @bportugal-comparador-comissoes.

#figura(fig.comissoes, flutua: top, nota: [Custo anual com 4% de imposto do selo. Preçários consultados em dezembro de 2026.])

A tabela mostra contas comuns de seis bancos em Portugal, por ordem alfabética, já com imposto do selo.

#tabela(
  columns: (1fr, auto),
  align: (left, right),
  nota: [Preçários de dezembro de 2026 (Millennium desde 1 de fevereiro de 2027). Sem descontos.],
  ([Banco e conta], [Ano (c/ 4% IS)]),
  ([ActivoBank, conta à ordem @activobank-precario-2027], [0,00 €]),
  ([BPI, Conta Base @bpi-precario-2026], [67,60 €]),
  ([CGD, Conta Extracto @cgd-precario-2026], [61,78 €]),
  ([Millennium bcp, Cliente Frequente @millennium-precario-2027], [99,84 €]),
  ([Novobanco, Conta 100% @novobanco-precario-2026], [98,59 €]),
  ([Santander, Conta Base @santander-precario-2026], [66,14 €]),
)

Alguns bancos dão desconto se domiciliares o ordenado e usares cartão de crédito. Mesmo com bonificação máxima, ficas nos 56 a 62 € por ano @novobanco-precario-2026 @millennium-precario-2027. A Marta e o Rui pagavam 61,78 € mais 66,14 €, ao todo *127,92 €* por ano.

== Serviços mínimos: o mesmo banco por 4 €

Se gostas do teu banco, não precisas de sair. Todos os bancos comerciais em Portugal oferecem *serviços mínimos bancários*. É uma conta à ordem com o preço limitado por lei a 1% do *IAS*, o indexante usado nos apoios sociais. Em 2026, esse teto é de 5,37 € por ano @dr-ias-2026.

Na prática, BPI, CGD e Santander cobram 0,34 € por mês, o que dá *4,24 € por ano* com imposto do selo @bpi-precario-2026 @cgd-precario-2026 @santander-precario-2026. Na CGD fica a 0 € para quem recebe menos do que o salário mínimo @cgd-precario-2026.

A conta inclui cartão de débito, caixas automáticos, débitos diretos, MB WAY e 48 transferências entre bancos por ano pela internet @dr-smb-2023. Convertes a conta que já tens sem custos e ficas com o mesmo *IBAN*, o número da conta @dr-smb-2023.

#figura(fig.que-conta, flutua: top, nota: [Se abrires uma segunda conta à ordem, perdes o direito aos serviços mínimos.])

Há uma condição: só podes ter *uma conta à ordem* em Portugal. A exceção é para quem tem 65 anos ou mais, ou invalidez igual ou superior a 60% @dr-smb-2023. Se usas várias contas para organizar o mês (#cap("orcamento")), passa à secção seguinte.

#soca[Os livros de fora mandam-te saltar de banco em banco atrás de bónus. Cá, a lei dá-te uma conta por quatro euros no banco onde já estás. Ao balcão raramente se fala disto, por isso leva o pedido escrito.]

A Marta e o Rui converteram as duas contas para serviços mínimos. Passaram de 127,92 € para *8,49 €* por ano, menos *119,43 €* sem mudar um único débito direto. E mantêm as três contas: na dela caem os ordenados, a dele serve o dia a dia. O dinheiro de guardar vai para uma conta poupança, que não é conta à ordem.

#dica([Converte a conta para serviços mínimos], vale: [até 96 € por ano], euros: 96, demora: [15 min])[Se só tens uma conta à ordem e pagas até 99,84 € num pacote, pede a conversão para serviços mínimos a 4,24 € por ano. Poupas até 95,60 € por conta com o mesmo IBAN.]

#guiao([Para o teu banco])[Olá. Só tenho esta conta à ordem em Portugal e quero convertê-la numa conta de Serviços Mínimos Bancários, mantendo o mesmo IBAN. Podem indicar o que preciso de assinar e em que data entra em vigor? Obrigado.]

#regra[Nunca pagues mais de cinco euros por ano por uma conta à ordem. Converte para serviços mínimos ou muda para uma conta a zero.]

== Mudar de banco sem dor

Se precisas de mais do que uma conta, uma conta digital sem manutenção resolve o caso a 0 € por ano @activobank-precario-2027. Não tens de ligar à luz, à água e ao ginásio para trocar o IBAN um a um.

Pede o *serviço de mudança de conta* no banco novo. É gratuito por lei @bportugal-mudanca-conta. O banco de destino trata de passar débitos diretos, transferências fixas e saldo, e fecha a conta antiga @bportugal-mudanca-conta.

Se escolheres um banco noutro país da União Europeia, nenhuma empresa ou empregador cá te pode recusar o IBAN. A *discriminação de IBAN* é ilegal no espaço europeu e reclama-se no Livro de Reclamações ou ao Banco de Portugal @bportugal-iban-faq @livro-reclamacoes. Não te esqueças de declarar a conta estrangeira no Anexo J do IRS (#cap("impostos")) @at-estrangeiro.

== Dinheiro que se move depressa

No *MB WAY*, a lei proíbe comissões até 30 € por envio, 150 € por mês ou 25 envios por mês @dr-mbway-2020. Acima disso, o teto legal é 0,2% em débito ou 0,3% em crédito @dr-mbway-2020.

Para valores maiores, usa *transferências imediatas*. Chegam em segundos e custam o mesmo que uma transferência normal @bportugal-vop. Acabar com a desculpa do “mandei na sexta, só cai na terça” foi o maior favor da União Europeia aos jantares de grupo.

Antes de confirmares, o banco faz a *verificação de beneficiário*: mostra se o nome que escreveste bate certo com o dono da conta @bportugal-vop. Se não bater, trava logo e confirma (#cap("burlas")).

#regra[Usa transferências imediatas quando passares os limites gratuitos do MB WAY. Chegam em segundos e evitam comissões.]

== Débitos diretos: manda tu na conta

Um *débito direto* autoriza uma empresa a cobrar na conta, mas o controlo fica do teu lado. Se um ginásio ou operadora cobrar a mais ou depois de cancelares, tens *oito semanas* para pedir devolução ao banco, sem explicações @pgdl-pagamentos-2018.

O banco tem dez dias úteis para devolver tudo @pgdl-pagamentos-2018. Se nem sequer autorizaste o débito, o prazo sobe para *treze meses* @pgdl-pagamentos-2018. Na app também podes pôr limite máximo por débito ou bloquear a autorização.

#dica([Reverte um débito direto indevido na app], vale: [40 a 150 €], euros: 60, demora: [2 min])[Abre Pagamentos e depois Débitos Diretos na app do banco. Tens oito semanas para pedir devolução sem justificação e o dinheiro volta em até dez dias úteis.]

#aviso[Devolver um débito direto recupera o dinheiro, mas não cancela o contrato. Envia sempre o cancelamento por escrito para não ficares com dívida em aberto.]

#perguntas(
  ([E se o banco exigir conta paga no crédito à habitação?], [Compara o que poupas no spread com o custo anual da conta. Às vezes compensa pagar a conta só enquanto tiveres o crédito (#cap("habitacao")).]),
  ([Posso abrir conta no estrangeiro tendo serviços mínimos?], [Não se for outra conta à ordem. Arriscas perder os serviços mínimos e voltar à comissão normal @dr-smb-2023.]),
)

#hoje(
  [Soma as comissões do banco no último ano.],
  [Compara contas no Comparador de Comissões.],
  [Pede serviços mínimos ou abre conta a 0 €.],
  [Usa o serviço de mudança se trocares.],
  [Revê os teus débitos diretos na app.],
)

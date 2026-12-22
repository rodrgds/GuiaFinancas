#import "../components.typ": *
#import "../figs/01.typ" as fig

#chapter([Como saber], [onde estás], [com o teu dinheiro], part: [Parte I · Organizar], numero: 1, resumo: [Dois números: o que te sobra por mês e o que tens ao todo.])

#abertura("S")[abes quanto ganhas. Mas sabes quanto gastaste no mês passado? A diferença entre os dois é o que tens para poupar, para pagar dívidas ou para deixar de te preocupar. Quase ninguém a sabe de cor.]

Este capítulo dá-te dois números: quanto te sobra por mês e quanto tens ao todo. Precisas de uma hora, do extrato do banco e de alguma honestidade. Todas as contas são de somar e subtrair.

== Junta os papéis

Vai buscar os movimentos dos últimos *três meses*. Se neles não aparecerem férias, propinas ou seguros, usa os últimos doze. Depois separa tudo em quatro grupos.

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([Grupo], [O que entra]),
  ([*Recebes*], [Salário líquido, bolsa, pensão, biscates]),
  ([*Gastas*], [Casa, contas, comida, transportes, lazer]),
  ([*Tens*], [Contas, depósitos e investimentos, ao valor de hoje]),
  ([*Deves*], [Cartão, crédito pessoal, carro, casa, atrasos]),
)

Há três enganos comuns. O limite do cartão não é dinheiro teu. Passar dinheiro da conta à ordem para a poupança não é um gasto. E uma dívida não é a prestação do mês, é *tudo o que falta pagar*.

Não te lembras de todos os créditos? O Banco de Portugal tem uma lista. Chama-se mapa de responsabilidades de crédito, é gratuito e mostra o que os bancos comunicaram em teu nome, com ou sem atraso @bportugal-crc.

#regra[Se não está no extrato, na fatura ou no contrato, é um palpite. Faz as contas com papéis, não com a memória.]

== O que sobra no mês

O primeiro número é o *saldo mensal*. Diz-te se o mês se pagou a si próprio ou se foste buscar dinheiro a outro lado.

#conta([saldo = o que recebes − o que gastas])

A Marta recebe 1 580 € líquidos. Gasta 650 € em casa e contas, 380 € em comida, transportes e saúde, 180 € na prestação do crédito e 170 € em compras e lazer.

Falta uma parte que quase nunca aparece na conta do mês: o que só se paga uma vez por ano. A Marta soma seguros, IUC e prendas e chega a 960 €. A dividir por doze, são 80 € por mês.

#figura(fig.marta-mes, flutua: top, nota: [Exemplo ilustrativo. 1 580 − 1 460 = 120 €])

Sem os 80 €, a Marta julgava que lhe sobravam 200 €. Sobram 120 €. A diferença é a razão de tantos meses “bons” acabarem mal quando chega o seguro.

#regra[Divide por doze tudo o que pagas uma vez por ano e mete-o no mês. Um gasto raro continua a ser um gasto.]

== O que tens ao todo

O segundo número é o *património líquido*. Imagina que hoje vendias tudo e pagavas todas as dívidas. É o que ficava.

#conta([património líquido = o que tens − o que deves])

A Marta tem 2 700 € no banco e deve 4 200 € do crédito pessoal. O resultado é negativo.

#figura(fig.marta-patrimonio, nota: [Exemplo ilustrativo. 2 700 − 4 200 = −1 500 €])

Um valor negativo não é um chumbo. É normal no início da vida adulta ou logo a seguir a uma compra a crédito. O que interessa é a direção: se o número sobe de seis em seis meses, estás a andar bem.

Usa sempre o mesmo critério. Se hoje contas o carro pelo que valeria numa venda, faz igual da próxima vez. Senão, estás a medir a régua e não a mesa.

#regra[O saldo diz como correu o mês. O património diz para onde vais. Compara-te contigo há seis meses, nunca com o vizinho.]

== Dá um número ao objetivo

“Quero poupar mais” não é um plano, porque nunca sabes se já lá chegaste. Um objetivo precisa de *valor* e de *data*. Com os dois, a conta faz-se sozinha.

#conta([por mês = (valor − o que já tens) ÷ meses], caixa: true)

O computador da Marta está a dar as últimas. Um novo custa 480 € e ela quer comprá-lo daqui a oito meses, sem crédito. Ainda não guardou nada: 480 ÷ 8 = *60 € por mês*. Cabe nos 120 € que lhe sobram e ainda deixa 60 € para outra coisa.

#figura(fig.marta-computador, nota: [Exemplo ilustrativo. 8 × 60 = 480 €])

E se não coubesse? Então só há três saídas: baixar o valor, adiar a data ou cortar noutra despesa. Fingir que cabe não é uma delas.

Quando há vários objetivos, a ordem importa:

#passos(
  [O que tem data e consequências: casa, comida, luz, impostos e prestações.],
  [O que já está em atraso.],
  [Uma primeira reserva para imprevistos.],
  [As despesas grandes que já sabes que vêm aí.],
  [As dívidas caras e, depois, a reserva completa.],
  [Tudo o resto, incluindo investir.],
)

#regra[Um objetivo sem valor e sem data é um desejo. Escreve os dois e divide pelos meses que faltam.]

== Volta a medir

Um número sozinho diz pouco. Dois números com datas diferentes contam uma história. Marca no calendário uma revisão para daqui a *seis meses* e faz as mesmas contas.

A Marta fez isso. Guardou os 120 € todos os meses e continuou a pagar os 180 € do crédito, que tem uma taxa de 8% ao ano. Uma linha sobe, a outra desce.

#figura(fig.marta-seis-meses, nota: [Exemplo ilustrativo. Ao fim de 6 meses: 3 420 − 3 273 = 147 €])

Em seis meses passou de −1 500 € para *147 €*. Não recebeu nenhum aumento nem teve sorte. Fez a mesma coisa seis vezes.

#regra[Mede de seis em seis meses, da mesma maneira. Escreve o resultado ao lado do anterior.]

#hoje(
  [Descarrega os movimentos dos últimos três meses.],
  [Pede o mapa de responsabilidades de crédito.],
  [Calcula o teu saldo, já com as despesas anuais divididas por doze.],
  [Calcula o teu património líquido e escreve a data ao lado.],
  [Escolhe um objetivo. Só um, com valor e data.],
)

#folha(
  [A tua folha],
  columns: (1.2fr, 0.8fr, 1.2fr, 0.8fr),
  ([Este mês], [Euros], [Ao todo], [Euros]),
  ([Recebo], linha, [Contas e depósitos], linha),
  ([Casa e contas], linha, [Investimentos], linha),
  ([Comida, transportes, saúde], linha, [Outros bens], linha),
  ([Prestações], linha, [*Tenho*], linha),
  ([Lazer e compras], linha, [Cartões e crédito pessoal], linha),
  ([Despesas anuais ÷ 12], linha, [Casa e carro, o que falta pagar], linha),
  ([*Saldo*], linha, [*Património líquido*], linha),
)

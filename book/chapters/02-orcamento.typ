#import "../components.typ": *
#import "../figs/02.typ" as fig

#chapter([Como fazer um], [orçamento], [que aguenta o mês], part: [Parte I · Organizar], numero: 2, resumo: [Dar destino ao dinheiro antes de o gastar e corrigir o plano com o extrato.])

#abertura("F")[azer um orçamento parece fácil no papel. Depois chega o dia vinte, aparece um seguro de que já não te lembravas e a conta deixa de bater certo. O problema raramente é falta de disciplina. Quase sempre é um plano feito para um mês que não existe.]

Um orçamento que funciona liga o mês ao ano, aguenta pequenos desvios e não rebenta quando o rendimento varia. É esse que vamos montar.

== Liga o mês ao ano

Um *orçamento* decide para onde vai o teu dinheiro antes de o gastares. Deve cobrir o ano inteiro, mesmo que o revejas todos os meses. Se gastas mais do que ganhas, o primeiro passo é fechar esse défice @todoscontam-orcamento.

Parte do valor líquido que entra na conta e separa tudo em quatro grupos:

- *obrigações:* renda, prestações, impostos e contratos;
- *necessidades variáveis:* comida, luz, água, transportes e saúde;
- *despesas futuras:* seguros, revisões, propinas, reserva e objetivos;
- *escolhas:* jantares, subscrições e compras que podem esperar.

Fixo não quer dizer essencial. Uma subscrição de música custa o mesmo todos os meses e continua a ser dispensável. A comida varia todas as semanas e não a podes cortar a zero.

O segredo está no terceiro grupo. Divide pelos meses que faltam tudo o que pagas uma vez por ano. Um seguro de 360 € em dezembro pede 30 € por mês desde janeiro. Esse dinheiro não sai da reserva de emergência, porque dezembro aparece no calendário todos os anos.

#figura(fig.seguro-ano, nota: [Exemplo ilustrativo. 360 € ÷ 12 = 30 € por mês.])

Quem guarda os 30 € todos os meses nem sente dezembro. Quem não guarda sente-o como se fosse azar.

#regra[Divide as despesas anuais por doze e mete-as no orçamento mensal. Um gasto raro que já conheces não é um imprevisto.]

== Usa os teus números

As regras por percentagens servem para começar a pensar, mas não são lei. Falham depressa quando a renda leva metade do ordenado ou quando surge uma despesa de saúde grande.

Usa o teu extrato. Se nos últimos meses gastaste entre 240 € e 290 € em comida, não escrevas 180 € só para o plano parecer bonito. Um orçamento que te obriga a passar fome dura três dias.

Deixa também uma *margem*, um pequeno valor sem destino. Absorve os pequenos desvios do mês e evita o *descoberto* (ficar com a conta a negativo e pagar juros ao banco).

Vê o plano do Rui. Ele recebe 1 620 € líquidos e dá destino a cada euro: 770 € para casa e contas, 340 € para comida, luz e transportes, 65 € para despesas anuais, 150 € para reserva e objetivo, 240 € para escolhas e 55 € de margem. A soma dá 1 620 €.

#figura(fig.rui-plano, nota: [Exemplo ilustrativo. 770 + 340 + 65 + 150 + 240 + 55 = 1 620 €])

Repara que a poupança entra no plano como outra conta qualquer. Se esperares pelo que sobra no dia trinta, quase nunca sobra nada.

#regra[Faz o orçamento com o que gastaste mesmo, não com o que gostavas de gastar. Deixa sempre uma pequena margem sem destino.]

== Corrige o plano com o extrato

O primeiro orçamento quase nunca acerta. O plano só melhora quando, no fim do mês, comparas o previsto com o que saiu mesmo da conta.

O Rui fez as contas. Gastou mais 10 € em casa e contas, mais 25 € em comida, luz e transportes e mais 30 € em escolhas. As despesas anuais e a reserva ficaram certas.

#tabela(
  columns: (1fr, auto, auto, auto),
  align: (left, right, right, right),
  nota: [Exemplo ilustrativo. Valores em euros.],
  ([Grupo], [Prev.], [Real], [Dif.]),
  ([Casa e contas], [770], [780], [+10]),
  ([Comida, luz, transp.], [340], [365], [+25]),
  ([Despesas anuais], [65], [65], [0]),
  ([Reserva e objetivo], [150], [150], [0]),
  ([Escolhas], [240], [270], [+30]),
  ([Margem], [55], [−10], [−65]),
)

Os três desvios somaram 65 €. Como a margem era de 55 €, faltaram 10 €. Nenhum parecia grande sozinho, mas juntos passaram a linha.

#figura(fig.rui-desvio, nota: [Exemplo ilustrativo. 10 + 25 + 30 = 65 €; 55 − 65 = −10 €])

No mês seguinte, o Rui sobe as duas linhas que subestimou e corta 35 € nas escolhas. Não tira dinheiro da reserva para esconder o desvio.

Para não chegares ao fim do mês às escuras, revê o plano uma vez por semana. Dez minutos chegam: olha para o saldo, confirma os débitos da semana seguinte e vê quanto falta em cada grupo.

#regra[Compara o previsto com o real no fim de cada mês. Ajusta as linhas que falharam em vez de abandonares o plano.]

== Vive com o mês mais fraco

Quando o rendimento muda todos os meses, planear pelo melhor mês é pedir problemas. A Joana faz trabalhos por conta própria. Em seis meses recebeu 1 100 € em janeiro, 1 750 € em fevereiro, 1 300 € em março, 980 € em abril, 2 100 € em maio e 1 450 € em junho.

Se vivesse ao ritmo dos 2 100 € de maio, faltava-lhe dinheiro em cinco dos seis meses. Por isso, constrói o mês à volta do valor mais baixo: 980 €.

#conta([plano mensal = o mês mais fraco], caixa: true)

#figura(fig.rendimento-irregular, flutua: top, nota: [Exemplo ilustrativo. Mínimo de 980 € em abril; tudo acima entra por ordem de prioridade.])

Sempre que entra mais de 980 €, a Joana decide o destino antes de gastar. Como trabalha por conta própria, separa primeiro impostos e Segurança Social. Esse dinheiro passa pela conta dela, mas não é dela. Só depois reforça despesas anuais, reserva e escolhas.

#regra[Com rendimento irregular, constrói o mês pelo valor mais baixo em que podes confiar. Decide o destino do extra antes de o gastar.]

#folha-coluna(
  [O teu plano],
  columns: (1.5fr, 0.8fr, 0.8fr),
  ([Grupo], [Previsto], [Real]),
  ([Obrigações], linha, linha),
  ([Necessidades], linha, linha),
  ([Despesas futuras], linha, linha),
  ([Escolhas], linha, linha),
  ([*Margem*], linha, linha),
)

#hoje(
  [Separa as tuas despesas nos quatro grupos.],
  [Divide as despesas anuais por doze meses.],
  [Deixa uma margem pequena sem destino fixo.],
  [Se o rendimento varia, usa o mês mais fraco.],
  [Marca dez minutos semanais para rever o extrato.],
)

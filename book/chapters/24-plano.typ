#import "../components.typ": *
#import "../figs/24.typ" as fig

#chapter([Como fazer], [disto um hábito], [e não um domingo], part: "Parte V · Manter", numero: 24, id: "plano", resumo: [Trinta dias para arrumar tudo e um calendário para o ano inteiro.])
#ficha(vale: [tudo o que está para trás], demora: [20 minutos por semana], onde: [no teu calendário])

#abertura("L")[er um livro de finanças dá uma sensação ótima de já ter feito alguma coisa. Dura até quarta-feira. O que muda a conta são meia dúzia de tarefas pequenas, com data marcada.]

Este capítulo não ensina nada de novo. Põe por ordem o que já leste.

== Trinta dias, uma coisa de cada vez

Não tentes fazer tudo num domingo. Vinte minutos por semana chegam, e o último dia de cada semana é para fazer contas.

#figura(fig.trinta-dias, flutua: top, nota: [Começa num dia qualquer. Não precisa de ser segunda-feira.])

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([Semana], [O que fica feito]),
  ([*1. Ver*], [O que sobra por mês, o que deves e as subscrições canceladas (#cap("inicio"))]),
  ([*2. Planear*], [As três contas e as transferências automáticas (#cap("orcamento"))]),
  ([*3. Proteger*], [Banco sem comissões, luz e net revistas, reserva a render (#cap("banco"), #cap("contas"), #cap("reserva"))]),
  ([*4. Preparar*], [IRS Jovem ou deduções, seguros e o primeiro investimento, se já for altura]),
)

#regra[Automatiza no dia em que recebes. O que depende da tua vontade no dia 28 não acontece.]

== O ano tem datas

O resto do ano gere-se com um calendário. Estas são as datas em que esquecer custa dinheiro. Copia-as para o telemóvel, com aviso uma semana antes.

#soca[O nosso ano financeiro não acaba em dezembro. Acaba em junho, quando entregas o IRS, e o reembolso só chega se tiveres feito o trabalho em fevereiro.]

Dezembro engana muita gente. É o último mês para reforçar um PPR ou para vender com perda e abater nos ganhos. Mas é também quando entra o subsídio de Natal e quando toda a gente te quer vender um PPR à pressa. Decide em novembro, com calma.

#dica([Marca hoje os seis avisos do ano], vale: [nada esquecido], demora: [15 min])[Fevereiro, faturas. Março, deduções. Abril, IRS. Outubro, carro. Novembro, seguros e PPR. Janeiro, tudo o que se renova. O reembolso médio de IRS em 2026 foi de 980 € @dv-reembolso-irs-2026, e muito dele decide-se em fevereiro.]

== Uma revisão por mês, outra por ano

Uma vez por mês, abre as três contas e responde a duas perguntas: o que saiu do plano e o que mudou. Dez minutos.

Uma vez por ano, faz de novo as contas do #cap("inicio") e escreve o resultado ao lado do anterior. É o único número deste livro que interessa mostrar a ti próprio.

E se falhares um mês? Falhaste um mês. O plano continua no seguinte, no mesmo sítio onde o deixaste.

== Se só fizeres cinco coisas

Já não te lembras de metade do livro? É normal. Estas cinco fazem quase todo o trabalho:

#passos(
  [*Pede o que é teu:* IRS Jovem, faturas, IRS em conjunto (#cap("irsjovem") e #cap("irs")).],
  [*Paga menos pelo mesmo:* banco, luz e internet, uma tarde por ano (#cap("contas")).],
  [*Guarda no dia em que recebes*, antes de gastares (#cap("orcamento")).],
  [*Tem um mês de despesas de parte.* Depois, os que o teu caso pedir (#cap("reserva")).],
  [*Investe só o que pode ficar quieto*, barato e em coisas que consegues explicar (#cap("etf")).],
)

E o milhão do título? A conta está na capa: 500 € por mês, a 6% ao ano, durante quarenta anos. São quase um milhão, e três quartos não foste tu que puseste, foi o tempo. Não tens 500 €? Começa com 50. O tempo é igual para todos.

#regra[Mede uma vez por ano e corrige uma vez por mês. Mais do que isso é ansiedade, menos do que isso é sorte.]

#hoje(
  [Marca os seis avisos no telemóvel.],
  [Escolhe a primeira tarefa da semana 1.],
  [Agenda a transferência automática para o dia do ordenado.],
  [Marca uma data para voltares a este livro.],
)

#larga([O teu ano,], [mês a mês], [], intro: [Datas de 2027. Quando o último dia calha num fim de semana, o prazo pode passar para o dia útil seguinte.])[
  #tabela(
    tamanho: 10.8pt, ar: 3pt,
    columns: (auto, 2.2fr, 1.4fr, auto),
    align: (left, left, left, right),
    ([Mês], [O que fazer], [Porque interessa], [Pág.]),
    ([*Janeiro*], [Pedir ou atualizar o IRS Jovem no salário. Comparar luz e gás com as tarifas novas. Recibos verdes: declaração trimestral], [Cada mês de atraso é retenção a mais], pags("irsjovem", "contas", "recibos")),
    ([*Fevereiro*], [Validar faturas e confirmar o agregado familiar até 1 de março @at-cirs-78b], [Sem isto não há deduções], pags("irs")),
    ([*Março*], [Ver as deduções até dia 15 e reclamar entre 16 e 31 @at-cirs-78b], [Depois já não se corrige], pags("irs")),
    ([*Abril*], [Abre a entrega do IRS. Simular em conjunto e em separado antes de enviar @at-cirs-60], [Até mil euros de diferença num casal], pags("irs")),
    ([*Maio*], [Pagar o IMI, ou a primeira prestação se passar de 100 € @at-cimi-120], [Confirmar se tens isenção], pags("casa")),
    ([*Junho*], [Último mês para entregar o IRS. Dar destino ao subsídio de férias], [Entregar fora de prazo dá coima], pags("irs", "orcamento")),
    ([*Julho*], [Fazer a prova escolar dos filhos com mais de 16 anos. Recibos verdes: primeiro pagamento por conta @at-cirs-102], [Sem prova, o abono para], pags("apoios", "recibos")),
    ([*Agosto*], [Pagar o IRS até dia 31, se for o caso @at-cirs-97. Segunda prestação do IMI acima de 500 €], [Pedir prestações sai mais barato do que atrasar], pags("irs")),
    ([*Setembro*], [Rever o plano do ano, com o que mudou nas férias], [Ainda há quatro meses para corrigir], pags("orcamento")),
    ([*Outubro*], [Pagar o IUC, que deixou de ser no mês da matrícula @gov-iuc-simplificacao], [Regra nova em 2027], pags("carro")),
    ([*Novembro*], [Última prestação do IMI. Pedir preços dos seguros que renovam em janeiro. Decidir o PPR], [Depois é tudo à pressa], pags("seguros", "ppr")),
    ([*Dezembro*], [Subsídio de Natal até dia 15. Reforçar o PPR e fechar vendas com perda até dia 31], [Contam para o IRS deste ano], pags("ppr", "impostos")),
  )
]

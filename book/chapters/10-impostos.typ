#import "../components.typ": *
#import "../figs/10.typ" as fig

#chapter([Como tratar dos], [impostos], [sobre investimentos], part: [Parte III · Investir], numero: 10, resumo: [Mais-valias, exclusão por prazo, englobamento, Anexo J, cripto e intermediários.])

#abertura("G")[anhar dinheiro a investir é só metade do caminho. A outra metade é saber quanto fica para o Estado, quanto fica na corretora e que papéis guardar para abril. Deixar tudo para a última semana do IRS é a maneira mais fácil de perder em erros o que poupaste em comissões.]

As regras cabem em poucas páginas: um imposto de base, um desconto para quem espera, um anexo para o que está lá fora e duas verificações antes de abrires conta.

== O imposto certo depende do tipo de ganho

Em regra, muitos juros e dividendos pagam 28%, muitas vezes retidos logo na fonte @at-cirs-71. Quando vendes um ativo acima do preço de compra, tens uma *mais-valia*. O saldo positivo entre mais-valias e menos-valias financeiras do ano paga, em regra, 28% @at-cirs-72.

Em muitos casos podes escolher o *englobamento*: em vez de pagares 28% à parte, juntas esses ganhos ao salário e pagas pelas taxas normais do IRS @at-cirs-71 @at-cirs-72. Pode compensar com rendimentos baixos, mas costuma abranger outros ganhos da mesma categoria. Simula sempre antes de entregares.

Há um caso obrigatório. Se venderes valores mobiliários detidos há menos de 365 dias e o rendimento coletável, já com esse saldo, atingir o último escalão do IRS, tens de englobar @at-cirs-72. Em 2026 esse último escalão começa acima de 86 634 € @at-cirs-68; o Orçamento para 2027, ainda por publicar em 22 de dezembro de 2026, sobe esse limite para 89 995 € @ar-oe-2027.

#regra[Conta com 28% em juros, dividendos e mais-valias, mas simula o englobamento e verifica a regra dos 365 dias no último escalão.]

== Esperar mais anos baixa o imposto

Nos ativos cotados em bolsa e fundos abertos abrangidos pela lei, o prazo de detenção reduz a parte do saldo (positivo ou negativo) sujeita a imposto @at-maisvalias-43. Acima de 2 anos e abaixo de 5, exclui 10%. De 5 a menos de 8 anos, exclui 20%. A partir dos 8 anos, exclui 30%.

#figura(fig.exclusao, flutua: top, nota: [Parte do saldo sujeita a imposto e taxa efetiva final, aplicando 28%.])

Vê a conta. Compras um fundo aberto por 5 000 €, vendes seis anos depois por 7 000 € e pagas 20 € de comissões. O ganho é 1 980 € (7 000 € − 5 000 € − 20 €). Com seis anos, conta 80%, ou seja 1 584 € @at-maisvalias-43. A 28%, pagas 443,52 € @at-cirs-72. Sem exclusão seriam 554,40 € (1 980 € × 28%): menos 110,88 €.

#conta([1 980 € × 80% = 1 584 €], [1 584 € × 28% = 443,52 €], [sem exclusão: 554,40 €], caixa: true)

Os criptoativos seguem regras próprias e podem dar rendimentos de atividade, capitais ou mais-valias @at-cirs-4 @at-cirs-5 @at-cirs-10. Nas mais-valias de criptoativos que não sejam valores mobiliários, ganhos e perdas com 365 dias ou mais ficam excluídos de imposto, cumprindo as regras legais de jurisdição @at-cirs-10. Abaixo de 365 dias, o saldo positivo paga 28%, com opção de englobamento @at-cirs-72.

#regra[Antes de venderes com lucro, confirma há quantos anos tens o ativo. Um mês de diferença pode baixar o imposto.]

== Contas lá fora também entram no IRS

Se és residente fiscal em Portugal, declara rendimentos do estrangeiro no *Anexo J* do IRS @at-estrangeiro. Uma corretora estrangeira raramente preenche a declaração portuguesa por ti.

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([Anexo J], [O que lá entra]),
  ([*Quadro 8*], [Juros e dividendos pagos no estrangeiro]),
  ([*Quadro 9*], [Vendas de ações, fundos e outros títulos]),
  ([*Quadro 11*], [Todas as contas estrangeiras de depósito ou títulos, mesmo sem ganhos]),
)

No quadro 11 entram todas as contas estrangeiras de depósito ou títulos de que sejas titular, beneficiário ou pessoa autorizada, mesmo que não tenham rendido nada @at-estrangeiro.

Em janeiro, descarrega o extrato de 31 de dezembro, as operações e o relatório de custos, e guarda tudo numa pasta com o ano. Com vários países, heranças ou casos complexos, confirma com a Autoridade Tributária ou um contabilista.

#regra[Se usas corretora estrangeira, guarda os extratos em janeiro e declara todas as contas no quadro 11 do Anexo J.]

== Confirma quem está por trás da aplicação

A aplicação pode ser só uma marca. Antes de transferires dinheiro, lê o contrato para confirmar o nome legal do *intermediário financeiro*, o país e os serviços autorizados nos registos da CMVM @gov-cmvm-intermediarios. A supervisão não impede perdas, mas afasta entidades ilegais.

#aviso[Uma ordem com o nome de uma ação ou índice pode ser um *CFD* (contrato por diferença), não o ativo real. Os CFD podem usar *alavancagem*, que multiplica perdas, e cobrar custos diários @cmvm-produtos-complexos @esma-cfd.]

Confirma também quem guarda os teus títulos, o que acontece se a entidade fechar e que documentos envia para o IRS. Se não percebes no ecrã da ordem o que estás a comprar, não confirmes.

#regra[Confirma a entidade na CMVM antes de transferires dinheiro, e verifica na ordem se compras o ativo real ou um CFD.]

== Sem comissão não quer dizer sem custo

“Zero comissões” na compra pode esconder custos noutro lado: diferença entre preço de compra e venda, guarda, transferência ou câmbio. A CMVM disponibiliza informação e simuladores para comparar custos @cmvm-custos.

Imagina comprar um ativo em dólares com 2 000,00 €, sem comissão de compra mas com 0,5% no câmbio. Ao trocar para dólares, investes 1 990,00 €. Quando vendes pelo mesmo valor e voltas a euros, pagas outros 0,5% e regressas a 1 980,05 €.

#figura(fig.cambio, nota: [Exemplo ilustrativo. 0,5% na ida e 0,5% na volta tiram 19,95 € a 2 000,00 €.])

Perdeste 19,95 € sem o investimento mexer. Pede sempre a folha de custos antes da ordem e compara-a com o relatório anual que o intermediário te envia.

#regra[“Zero comissões” raramente quer dizer zero custos. Soma câmbio, diferença de preços e guarda antes de escolheres onde investir.]

#folha-coluna(
  [A tua venda],
  columns: (1.5fr, 0.8fr),
  ([Conta], [Euros]),
  ([Vendi por], linha),
  ([− Comprei por], linha),
  ([− Comissões], linha),
  ([*= Ganho*], linha),
  ([× parte que conta (100 a 70%)], linha),
  ([*× 28% = Imposto*], linha),
)

#hoje(
  [Confirma o teu intermediário no registo da CMVM.],
  [Descarrega o preçário e a taxa de câmbio.],
  [Cria uma pasta fiscal anual com extratos.],
  [Lista contas estrangeiras para o quadro 11.],
  [Confirma a data de compra antes de venderes.],
)

#import "../components.typ": *

#chapter(
  [Impostos e intermediários],
  [Confirma quem recebe as tuas ordens, quanto cobra e que dados deves guardar para o IRS.],
  read-time: "10 min",
  goals: (
    [Confirmar a entidade e a sua autorização.],
    [Distinguir um ativo de um contrato sobre o seu preço.],
    [Preparar os documentos anuais para o IRS.],
  ),
)

#lead[
A aplicação que usas pode ser apenas uma marca. O contrato identifica a entidade que guarda o dinheiro, recebe as ordens e emite os documentos. Confirma essa entidade antes de transferires fundos. Depois, guarda os dados de cada operação.
]

=== Confirma a entidade e a autorização

Um intermediário financeiro executa ordens, guarda ativos ou presta outros serviços de investimento. Procura a designação legal, o país, o número de registo e os serviços autorizados. Não uses apenas o nome ou o símbolo da aplicação.

Confirma a entidade nos registos oficiais. A autorização deve abranger o serviço e o produto que queres usar. Verifica o supervisor e a entidade que consta do contrato @gov-cmvm-intermediarios.

Lê também:

- onde fica o teu dinheiro antes da compra;
- quem guarda os ativos;
- o que acontece se a entidade deixar de operar;
- como reclamas e transferes a carteira;
- se a entidade pode emprestar os teus títulos;
- que documentos receberás.

A supervisão não impede perdas de mercado. Também não torna um produto adequado para ti.

=== Confirma o que compras

Uma ação atribui os direitos ligados ao título. Uma unidade de um fundo representa uma participação nesse fundo. Um *CFD*, ou contrato por diferença, acompanha a variação do preço de outro ativo. Não compras o ativo de referência.

Os CFD são contratos complexos e podem usar crédito do intermediário, chamado alavancagem. Uma pequena variação no preço pode então causar um ganho ou uma perda maior sobre o dinheiro entregue. O contrato pode ainda cobrar custos enquanto manténs a posição @cmvm-produtos-complexos @esma-cfd.

Procura no ecrã da ordem e nos documentos expressões como “ação”, “unidade de participação”, “ETF”, “CFD”, “margem” ou “alavancagem”. Se não percebes o que recebes, não confirmes a ordem.

#callout(kind: "danger", title: [O nome do ativo não basta])[
Uma operação apresentada como “ouro”, “índice” ou “ação” pode ser um CFD. Confirma o tipo de contrato, a perda possível e os custos antes de comprar.
]

=== Soma todos os custos

A comissão de compra é apenas uma parte do custo. Confirma também a comissão de venda, a diferença entre preços de compra e venda, a conversão de moeda, a guarda, a transferência de ativos, os custos do fundo e os juros de produtos com alavancagem.

A CMVM explica o efeito dos custos no retorno e disponibiliza informação para os comparar @cmvm-custos. Pede a informação de custos antes da operação e compara-a com o relatório posterior.

Exemplo: compras um ativo em dólares pelo equivalente a 2 000 €. A plataforma não cobra comissão de compra, mas aplica 0,5 % na conversão para dólares e mais 0,5 % na conversão final para euros. Se o valor continuar em 2 000 €, pagas cerca de 10 € em cada conversão. “Sem comissão” não quer dizer “sem custo”.

#data-table(
  columns: (1.15fr, 1.5fr, 1.35fr),
  header: ([Elemento], [Pergunta], [Documento]),
  rows: (
    ([Entidade], [Com quem celebro o contrato?], [Contrato e registo oficial]),
    ([Produto], [Compro o ativo ou um CFD?], [Ordem e informação do produto]),
    ([Câmbio], [Que taxa ou margem se aplica?], [Tabela de preços]),
    ([Guarda], [Quem mantém os ativos?], [Contrato de custódia]),
    ([Custos], [Quanto pago num ano normal?], [Informação antes e depois da ordem]),
    ([IRS], [Que dados recebo?], [Extrato e declaração anual]),
  ),
  compact: true,
  note: [Guarda uma cópia dos documentos em vigor na data de cada operação.],
)

=== Conhece as regras fiscais gerais

Em regra, muitos juros e dividendos ficam sujeitos a retenção de 28 %. O saldo positivo entre certas mais-valias e menos-valias financeiras também fica sujeito a 28 %. O tratamento depende do rendimento, do ativo, da residência fiscal e de outras condições @at-cirs-71 @at-cirs-72.

Em muitos casos, podes optar pelo *englobamento*: juntas esse rendimento aos restantes rendimentos sujeitos às taxas gerais do IRS. A opção pode abranger outros rendimentos da mesma categoria. Existe também um caso de englobamento obrigatório. Se detiveres certos valores mobiliários por menos de 365 dias e o rendimento coletável, incluindo o saldo entre mais-valias e menos-valias, atingir o último escalão do IRS, tens de englobar esse saldo @at-cirs-72. Confirma o efeito em toda a declaração.

Nas regras atuais, uma parte do saldo positivo entre mais-valias e menos-valias de certos ativos cotados e unidades de fundos abertos pode ficar excluída de tributação, consoante o prazo de detenção @at-maisvalias-43.

#data-table(
  columns: (1.4fr, 1fr, 1.5fr),
  header: ([Prazo de detenção], [Exclusão], [Parte do saldo sujeita às restantes regras]),
  rows: (
    ([Mais de 2 e menos de 5 anos], [10 %], [90 %]),
    ([5 anos ou mais e menos de 8], [20 %], [80 %]),
    ([8 anos ou mais], [30 %], [70 %]),
  ),
  compact: true,
  note: [A regra só abrange os ativos e as condições previstos na lei.],
)

Esta exclusão não reduz a taxa em 10, 20 ou 30 pontos. Primeiro, calcula a parte do saldo que conta para o imposto; depois, aplica as restantes regras.

Os criptoativos podem originar rendimentos de atividade, rendimentos de capitais ou mais-valias. Nas alienações tratadas como mais-valias, o prazo de detenção, o que recebes em troca e a jurisdição podem alterar o tratamento @at-cirs-4 @at-cirs-5 @at-cirs-10. Não uses a tabela anterior sem confirmar a regra aplicável.

Se és residente fiscal em Portugal, tens de declarar os rendimentos obtidos no estrangeiro. Na estrutura atual do Anexo J, os juros e dividendos vão no quadro 8 e certas vendas no quadro 9. No quadro 11, identifica todas as contas estrangeiras de depósito ou de títulos das quais sejas titular, beneficiário ou pessoa autorizada, mesmo sem rendimento @at-estrangeiro. Uma entidade estrangeira pode não preencher a declaração portuguesa por ti.

#callout(kind: "note", title: [Quando deves pedir ajuda])[
Confirma o teu caso com a Autoridade Tributária ou com um profissional habilitado se tens vários países, atividade profissional, heranças, doações, produtos complexos ou operações de valor alto.
]

#pagebreak()

=== Mantém um calendário documental

#checklist(
  title: "Calendário anual",
  items: (
    [Em janeiro, descarrega o extrato de 31 de dezembro, as operações e o relatório de custos.],
    [Antes do IRS, confirma juros, dividendos, retenções, vendas, custos e moedas.],
    [Confirma as datas oficiais, os anexos e as contas estrangeiras a declarar.],
    [Guarda a declaração, a demonstração de liquidação e os comprovativos usados.],
    [Mantém o histórico de compras, vendas, transferências e câmbio pelo prazo aplicável.],
  ),
)

Cria uma pasta por ano e inclui a data no nome de cada ficheiro. Não dependas apenas da aplicação: podes fechar a conta ou perder o acesso.

#chapter-end(
  (
    [Confirma a entidade legal, a autorização e o produto antes de transferires dinheiro.],
    [O custo total inclui negociação, câmbio, guarda e produto.],
    [O imposto depende do ativo, do prazo, da residência e das opções na declaração.],
  ),
  actions: (
    [Confirma a entidade contratante no registo oficial.],
    [Descarrega a tabela de preços e um relatório anual de custos.],
    [Cria a pasta fiscal do ano e regista as contas estrangeiras.],
  ),
)

#import "../components.typ": *
#import "../theme.typ": palette

#chapter(
  [Produtos e carteira],
  [Compara capital, acesso, risco e custo. Depois, escolhe apenas os produtos que servem os teus objetivos.],
  read-time: "12 min",
  goals: (
    [Distinguir os principais produtos disponíveis.],
    [Avaliar se existe diversificação real.],
    [Rever uma carteira uma vez por ano.],
  ),
)

#lead[
Um produto financeiro define quem recebe o dinheiro, quando o podes recuperar, que custos pagas e que perdas podes ter. Compara estas condições antes da taxa ou do retorno anunciado.
]

#photo-card(
  "assets/images/investir-dinheiro.jpeg",
  kicker: "ANTES DA TAXA",
  caption: [A imagem abre o capítulo com a pergunta certa: o que acontece ao dinheiro, e em que condições o recuperas?],
  tint: palette.blue-soft,
)

=== Compara seis elementos

Para cada produto, confirma quem deve o dinheiro, se o capital está garantido, quando podes sair, quanto podes perder, que custos pagas e como se aplica o imposto. Um produto concreto pode ter condições distintas da sua categoria.

=== Produtos com proteção do capital

#data-table(
  columns: (1fr, 1.35fr, 1.25fr, 1.3fr),
  header: ([Produto], [Capital], [Acesso], [Risco a confirmar]),
  rows: (
    ([Depósito], [Reembolso previsto no contrato; proteção nos depósitos elegíveis], [Depende da mobilização], [Instituição, prazo e inflação]),
    ([Certificado de Aforro Série F], [Garantido pelo Estado], [Após o primeiro juro trimestral], [Taxa variável e inflação]),
    ([Certificado do Tesouro Série 5], [Garantido pelo Estado], [Após o primeiro ano], [Prazo, taxa fixa e inflação]),
  ),
  compact: true,
  note: [Confirma juros, custos, imposto e tempo necessário para receber o resgate na ficha atual.],
)

Nos depósitos elegíveis, o sistema de garantia protege até 100 000 € por depositante e por instituição. O limite junta os depósitos da mesma pessoa na mesma instituição @bportugal-garantia. Confirma qual é a instituição que recebe o depósito; duas marcas podem pertencer à mesma entidade.

A proteção não elimina a subida dos preços. Também não permite levantar antes da data se o contrato não aceitar a mobilização antecipada.

Os Certificados de Aforro Série F têm prazo de 15 anos, taxa variável e juros trimestrais. Podes pedir o resgate total ou parcial depois do primeiro vencimento de juros. O Estado garante a totalidade do capital @igcp-serie-f.

Os Certificados do Tesouro Série 5 começaram a ser vendidos em 6 de julho de 2026. Têm prazo de 10 anos, taxas fixas que sobem com o tempo e resgate após o primeiro ano. O Estado garante o capital @igcp-tesouro-5.

#status-note[
Este livro não fixa a taxa em vigor. Consulta a ficha do IGCP no dia da subscrição.
]

=== Produtos sujeitos ao mercado

#data-table(
  columns: (1fr, 1.25fr, 1.2fr, 1.45fr),
  header: ([Produto], [Capital], [Acesso], [Riscos principais]),
  rows: (
    ([Obrigação], [Não garantido; depende do emitente], [A venda pode exigir desconto], [Emitente, taxa, prazo e pouca procura]),
    ([Fundo ou ETF], [Em regra, não garantido], [Varia; podem existir limites], [Ativos, estratégia, moeda e custos]),
    ([Ação], [Não garantido], [Varia com a negociação], [Empresa, mercado, moeda e concentração]),
    ([PPR], [Pode ser garantido ou não], [Regras e efeitos fiscais próprios], [Contrato, ativos, custos e resgate]),
    ([Imobiliário], [Não garantido], [Venda lenta e com custos], [Preço, local, ocupação e crédito]),
    ([Criptoativo], [Não garantido], [Depende do ativo e do prestador], [Perda total, acesso e proteção legal limitada]),
  ),
  compact: true,
  note: [Síntese geral. Lê o contrato e o documento do produto.],
)

Uma obrigação é um empréstimo ao emitente. O pagamento depende da sua capacidade. Se venderes antes do fim, o preço pode ficar abaixo do valor aplicado. Algumas obrigações também são difíceis de vender @todoscontam-obrigacoes.

Uma ação representa uma parte do capital de uma empresa. Não oferece garantia. O resultado depende do preço, dos dividendos quando existam e dos custos @todoscontam-acoes.

Um fundo reúne dinheiro de vários participantes e aplica-o segundo uma política. Um ETF é um fundo negociado em bolsa. Nenhum destes nomes garante diversificação, custo baixo ou risco baixo. Confirma os ativos, o índice quando exista, a moeda, o uso de dívida e os custos no documento do produto @cmvm-produtos-complexos @esma-custos-investimento.

Um PPR pode assumir três formas: fundo de investimento mobiliário, fundo de pensões ou seguro do ramo Vida. A CMVM supervisiona a primeira; a ASF supervisiona as outras duas. Alguns produtos garantem o capital; outros variam com os ativos. Compara custo, risco, prazo e resgate @dr-ppr @asf-ppr-formas. O capítulo seguinte explica o efeito no IRS.

O imobiliário exige capital, custos de compra e manutenção e tempo para vender. Uma só propriedade concentra uma grande parte do património num local e num ativo.

#callout(kind: "danger", title: [Criptoativos])[
Os criptoativos podem perder grande parte ou todo o valor. A proteção legal pode ser limitada, consoante o ativo e o prestador. Confirma se o prestador está autorizado na União Europeia e protege os meios de acesso @esma-cripto.
]

=== Define uma carteira simples

Uma carteira é o conjunto das tuas poupanças e investimentos. Começa pelos objetivos, não pelo número de produtos.

#decision-cards((
  (
    title: [Pagamento próximo],
    body: [Procura estabilidade de valor, acesso no prazo certo e custos de saída baixos.],
    fill: palette.blue-soft,
    accent: palette.blue,
  ),
  (
    title: [Objetivo distante],
    body: [Podes aceitar mais variação apenas se tiveres tempo e capacidade para suportar perdas.],
    fill: palette.accent-soft,
    accent: palette.accent-dark,
  ),
  (
    title: [Reserva],
    body: [Precisa de acesso simples. Não depende de vender num dia desfavorável.],
    fill: palette.amber-soft,
    accent: palette.amber,
  ),
  (
    title: [Produto complexo],
    body: [Não entra na carteira enquanto não explicares quem paga, quanto podes perder e como sais.],
    fill: palette.red-soft,
    accent: palette.red,
  ),
))

Não existe uma percentagem adequada a todas as pessoas. A distribuição depende do prazo, do risco, da fiscalidade e dos produtos disponíveis.

=== Confirma a diversificação real

Conta os riscos, não apenas os produtos. Dois fundos que seguem o mesmo índice podem deter os mesmos ativos. Ações de várias empresas do mesmo setor continuam dependentes de fatores comuns. Certificados de Aforro e do Tesouro têm condições distintas, mas o mesmo emitente: o Estado português.

Verifica o peso dos emitentes, setores, países, moedas, prazos e tipos de ativo. Procura também sobreposição entre fundos e concentração numa empresa, num imóvel ou numa plataforma.

#callout(kind: "note", title: [Mais produtos não garantem mais diversificação])[
Adicionar um produto só muda a carteira se mudar os riscos relevantes. Se repete os mesmos ativos, aumenta o trabalho e pode aumentar os custos.
]

=== Revê uma vez por ano

Regista por escrito a distribuição prevista entre objetivos, prazos e níveis de risco. Escolhe uma data anual para a comparar com os valores atuais.

Reequilibrar é repor essa distribuição. Podes dirigir novos reforços para a parte que ficou abaixo do previsto. Se precisares de vender, calcula primeiro comissões, imposto e condições de saída.

Não compres ou vendas apenas porque um produto subiu ou desceu durante alguns dias. A revisão serve para manter o nível de risco escolhido. Não garante um retorno maior.

Revê também o rendimento, as pessoas a cargo, a dívida, a data dos objetivos e a capacidade para perder. Se mudaram, atualiza primeiro o plano.

=== Lê o documento de informação

Antes de subscrever, procura o documento de informação fundamental quando se aplica. Lê:

- objetivo e funcionamento;
- investidor a quem o produto se destina;
- riscos e perda máxima possível;
- prazo recomendado e condições de saída;
- custos únicos, anuais e de transação;
- cenários e hipóteses usadas;
- entidade responsável e forma de reclamar.

Os fundos publicam informação sobre custos, riscos, objetivos e política de investimento @todoscontam-informacao. Guarda o documento e o preçário que recebeste.

#checklist(
  title: "Antes de incluir um produto",
  items: (
    [Consigo explicar como funciona e quem assume a obrigação.],
    [Sei se o capital está garantido, por quem e em que condições.],
    [Conheço o prazo e o tempo necessário para receber o dinheiro.],
    [Aceito a perda possível em euros.],
    [Somei custos únicos, anuais, de transação e de saída.],
    [Li o documento de informação e guardei uma cópia.],
    [Confirmei que o produto não repete riscos que já tenho.],
  ),
)

#chapter-end(
  (
    [Capital, acesso, risco e custo são condições distintas.],
    [Uma carteira simples liga cada produto a um objetivo e a um prazo.],
    [Diversificar exige riscos diferentes; rever mantém a distribuição decidida.],
  ),
  actions: (
    [Preenche a tabela para cada produto que já tens.],
    [Marca uma revisão anual.],
    [Guarda o documento de informação e o preçário.],
  ),
)

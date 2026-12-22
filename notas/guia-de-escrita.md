# Como escrever um capítulo

O livro chama-se "Da mesada ao milhão". É um guia de finanças pessoais para quem vive em Portugal.
O capítulo 1 (`book/chapters/01-ponto-de-partida.typ`) é o modelo. Lê-o primeiro e imita a voz, o ritmo e a estrutura.

## Voz

- Português europeu, tratamento por tu. "Estás a pagar", não "está pagando". "Telemóvel", "ecrã", "casa de banho", "poupança", "conta à ordem", "biscate".
- Frases curtas e diretas. Uma ideia por frase. Quase todas abaixo de 20 palavras.
- Explica cada termo técnico na primeira vez, com palavras de café, e põe-no a **negrito** (em Typst: `*termo*`).
- Números pequenos que o leitor possa refazer. Mostra a conta.
- Pessoas inventadas (Marta, Rui, Inês, Rita...) com problemas normais. Mantém as que já existem.
- Humor seco de vez em quando, no máximo uma vez por secção. Nunca à custa de quem tem dívidas.
- Escreve como quem explica a um amigo inteligente. Nada de tom de folheto, de banco ou de guru.

## Proibido

- Travessões (— ou –) em texto corrido. Usa vírgulas, pontos ou dois pontos. O sinal de menos nas contas é `−`.
- "Não é X, é Y" como tique repetido. Uma vez por capítulo, no máximo.
- Enumerar sempre em grupos de três, perguntas retóricas em série, "vamos mergulhar", "é importante notar", "em suma", "no mundo de hoje", "jornada", "navegar", "crucial", "fundamental", "robusto".
- Recomendar produtos, marcas, corretoras ou alocações. Prometer rendimentos.
- Inventar factos, estatísticas, taxas ou leis. Se não está no manuscrito nem nas notas de factos, não entra.
- Brasileirismos e anglicismos evitáveis.

## Estrutura

- 750 a 1000 palavras de texto por capítulo, sem contar tabelas.
- Abertura: `#abertura("S")[abes quanto...]`. A primeira letra vai à parte. Não uses Q nem J (a letra desce). Dois parágrafos: o problema, depois o que o capítulo dá.
- 4 a 5 secções `== Título curto`, em minúsculas normais. Títulos com verbo ou afirmação, não rótulos ("O prazo comprido sai caro", não "Prazos").
- Cada secção acaba com uma `#regra[...]`: uma ou duas frases, no máximo 28 palavras, que se percebem sozinhas e dizem o que fazer. As regras são depois reunidas numa lista no fim do livro.
- O capítulo acaba com `#hoje(...)`: 4 a 6 ações concretas, cada uma numa linha (até 9 palavras).
- Depois de `#hoje`, nada.

## Componentes (já existem, não os alteres)

```typst
#import "../components.typ": *
#import "../figs/NN.typ" as fig

#chapter([linha 1], [palavra vermelha], [linha 3], part: [Parte I · Organizar], numero: 2, resumo: [Uma frase para o índice.])
#abertura("S")[abes...]
== Título da secção
#tabela(columns: (1fr, auto), align: (left, right), total: true, nota: [Exemplo ilustrativo], ([Cabeçalho], [Cabeçalho]), ([a], [b]), ([Total], [c]))
#conta([linha em itálico], [segunda linha])          // fórmula
#conta([a fórmula que importa], caixa: true)          // uma por capítulo, no máximo
#figura(fig.nome, nota: [Exemplo ilustrativo. A conta por extenso.])
#passos([primeiro], [segundo])                        // lista ordenada
- marcador                                            // lista simples
#regra[...]
#aviso[...]                                           // no máximo um por capítulo, só para perigo real
#hoje([...], [...])
```

A coluna é estreita (84 mm): tabelas com 2 ou 3 colunas, texto muito curto. 4 colunas só com números.
Usa todas as figuras do capítulo, cada uma logo a seguir ao parágrafo que a explica. Não ponhas duas figuras seguidas. Os números do texto têm de bater certo com os da figura: abre `book/figs/NN.typ` e confirma. Não edites figuras.
Escreve "1 580 €" e "8%" com espaços normais. O livro trata dos espaços fixos.

## Factos e fontes

- Lê `notas/factos-01-06.md` e `notas/factos-07-11.md`. Onde corrigem o manuscrito, manda a nota.
- Cada regra legal, taxa, limite ou prazo leva a citação `@chave` do `references.bib`, colada à frase, antes do ponto. Só chaves que existem.
- Mantém os exemplos e as contas do manuscrito antigo (`manuscript/NN-*.typ`), salvo indicação em contrário. Refaz todas as contas antes de as escreveres.

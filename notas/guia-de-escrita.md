# Como escrever um capítulo

O livro chama-se "Da mesada ao milhão". É um guia de finanças pessoais para quem vive em Portugal.
O capítulo 1 (`book/chapters/01-ponto-de-partida.typ`) é o modelo. Lê-o primeiro e imita a voz, o ritmo e a estrutura.
A lista dos capítulos e a razão de cada parte estão em `notas/plano.md`.

## Voz

- Português europeu, tratamento por tu. "Estás a pagar", não "está pagando". "Telemóvel", "ecrã", "casa de banho", "poupança", "conta à ordem", "biscate".
- Frases curtas e diretas. Uma ideia por frase. Quase todas abaixo de 20 palavras.
- Explica cada termo técnico na primeira vez, com palavras de café, e põe-no a **negrito** (em Typst: `*termo*`).
- Números pequenos que o leitor possa refazer. Mostra a conta.
- As pessoas são sempre as mesmas (ver "As pessoas do livro"). Não inventes outras.
- Humor seco de vez em quando, no máximo uma vez por secção. Nunca à custa de quem tem dívidas.
- Escreve como quem explica a um amigo inteligente. Nada de tom de folheto, de banco ou de guru.

## Proibido

- Travessões (— ou –) em texto corrido. Usa vírgulas, pontos ou dois pontos. O sinal de menos nas contas é `−`.
- "Não é X, é Y" como tique repetido. Uma vez por capítulo, no máximo.
- Enumerar sempre em grupos de três, perguntas retóricas em série, "vamos mergulhar", "é importante notar", "em suma", "no mundo de hoje", "jornada", "navegar", "crucial", "fundamental", "robusto".
- Conselhos óbvios. "Faz um orçamento", "compara preços" ou "lê o contrato" só entram com o sítio, o menu, o número ou o truque que os torna úteis.
- Recomendar uma marca. Podes nomear empresas, sites e produtos como factos, com preço e data, vários lado a lado e por ordem alfabética. Nunca "a melhor é".
- Prometer rendimentos.
- Inventar factos, estatísticas, taxas ou leis. Se não abriste a página que o prova, não entra.
- Brasileirismos e anglicismos evitáveis.

## Leve de ler

O leitor lê um capítulo no comboio. Cada página dupla tem de ter ar.

- 850 a 1200 palavras por capítulo, contando dicas e tabelas. Têm de dar 3 ou 4 páginas cheias, com `#hoje` no fundo da última. Se a última página fica com mais de um terço em branco, corta ou acrescenta.
- Se uma figura deixa um buraco no fundo da coluna, usa `flutua: top` em `#figura`.
- Parágrafos até 60 palavras. Se passa, parte-o ou faz uma tabela.
- Em cada página, pelo menos um elemento que não seja texto: figura, ecrã, tabela, dica, conta.
- Começa pelo que vale mais dinheiro ou evita mais estragos, não pela definição.
- Uma pessoa do livro por capítulo, com números, do princípio ao fim. Mostra o que ela fez e quanto ganhou.
- Não repitas o que outro capítulo já ensina: aponta para lá com `#cap("id")`. As despesas anuais a dividir por doze são só do capítulo 2, a escada do próximo euro só do 1, os custos dos fundos só do 19.
- Diz logo quem NÃO precisa de ler a secção, quando for o caso.
- O que muda todos os anos (limites, taxas) vai em tabela com o ano no cabeçalho, para ser fácil de atualizar.

## As pessoas do livro

Os números são estes em todo o livro. Se precisares de outro, confirma primeiro que não contradiz nada.

- *Inês, 25 anos, Porto.* Primeiro emprego a sério: 1 400 € brutos, 14 meses, IRS Jovem no 1.º ano. Recebe 1 246 € na conta e 168 € em cartão refeição. Partilha um T2 com a Joana (parte dela: 475 €). Deve 4 200 € de um crédito do mestrado a 8% (180 € por mês), tem 2 700 € no banco e poupa 120 € por mês. Essenciais: 1 025 € por mês, com a prestação.
- *Joana, 29 anos*, colega de casa da Inês. Ganha 1 300 € brutos e tem três anos de descontos. Fica sem emprego no capítulo 11.
- *Marta, 34, e Rui, 33, Setúbal.* Vivem juntos há seis anos, sem casar, com a Clara, de 2 anos. Marta: 3 000 € brutos (cerca de 2 080 € líquidos). Rui: 920 € brutos (cerca de 820 €). Entram cerca de 2 900 € por mês. Pagam 850 € de renda e querem comprar uma casa de 220 000 €.
- *Tiago, 29, Coimbra*, designer. Tem contrato de 2 000 € brutos e passa a recibos verdes. Teve três dívidas ao mesmo tempo.
- *Teresa, 58*, mãe da Inês. Ganha 1 500 € brutos, tem 36 anos de descontos e a casa paga.

## Estrutura

- `#chapter(...)`, `#ficha(...)`, `#abertura("S")[abes quanto...]`. A primeira letra vai à parte. Não uses Q nem J (a letra desce). Um ou dois parágrafos: o problema e o que o capítulo resolve.
- 4 a 5 secções `== Título curto`, em minúsculas normais. Títulos com verbo ou afirmação ("O prazo comprido sai caro", não "Prazos").
- 2 ou 3 `#regra[...]` por capítulo, só para o que é mesmo regra: até 28 palavras, percebe-se sozinha, diz o que fazer.
- 1 a 3 `#dica(...)` por capítulo: coisa concreta com valor em euros, tempo e sítio. As dicas são depois ordenadas por valor numa lista no fim do livro.
- 1 ou 2 `#soca[...]`: o que só funciona assim em Portugal, ou o conselho estrangeiro que cá não serve.
- `#guiao(...)`: mensagem pronta a copiar, quando há alguém a quem escrever (banco, RH, senhorio, operadora). Até 60 palavras, sem "Exmos. Senhores".
- `#perguntas(...)`: 2 a 4 dúvidas reais que sobram, com resposta de uma ou duas frases. Opcional.
- Acaba com `#hoje(...)`: 4 a 6 ações, cada uma até 9 palavras. Depois de `#hoje`, nada.

## Componentes (já existem, não os alteres)

```typst
#import "../components.typ": *
#import "../figs/NN.typ" as fig

#chapter([linha 1], [palavra verde], [linha 3], part: "Parte I · Organizar", numero: 2, id: "orcamento", resumo: [Uma frase para o índice.])
#ficha(vale: [até 90 € por ano], demora: [20 minutos], onde: [no teu banco])      // curto: até 28 caracteres por célula
#abertura("S")[abes...]
== Título da secção
#cap("reserva")                                       // escreve "capítulo 3" com ligação. Nunca escrevas o número à mão.
#tabela(columns: (1fr, auto), align: (left, right), total: true, nota: [Exemplo ilustrativo], ([Cabeçalho], [Cabeçalho]), ([a], [b]), ([Total], [c]))
#conta([linha em itálico], [segunda linha])           // fórmula
#conta([a fórmula que importa], caixa: true)          // uma por capítulo, no máximo
#figura(fig.nome, nota: [Exemplo ilustrativo. A conta por extenso.])
#passos([primeiro], [segundo])                        // lista ordenada
#caminho([Portal das Finanças], [Cidadãos], [Entregar], [IRS])   // os cliques, por ordem
#dica([Título com verbo], vale: [até 90 € por ano], euros: 90, demora: [20 min])[Texto até 45 palavras.]   // euros: número por ano, ou valor único
#soca[Texto até 45 palavras.]
#guiao([Para os Recursos Humanos])[Olá. Quero que ...]
#ecra("ficheiro.jpg", site: "endereço.pt", data: [23 de dezembro de 2026], marcas: ((62mm, 26mm),), chaves: ([O que é o ponto 1.],))   // só ecrãs que existem em assets/ecras
#perguntas(([Pergunta?], [Resposta.]), ([Outra?], [Resposta.]))
#regra[...]
#aviso[...]                                           // no máximo um por capítulo, só para perigo real
#folha-coluna([Título], columns: (1.5fr, 0.8fr), ([Cabeçalho], [Euros]), ([linha], linha))   // tabela para preencher à mão
#hoje([...], [...])
```

Ids dos capítulos: inicio, orcamento, reserva, banco, contas, credito, salario, irsjovem, recibos, irs, apoios, casa, habitacao, carro, seguros, familia, antes, produtos, etf, ppr, impostos, reforma, burlas, plano.

A coluna é estreita (84 mm): tabelas com 2 ou 3 colunas, texto muito curto. 4 colunas só com números.
Usa todas as figuras do capítulo, cada uma logo a seguir ao parágrafo que a explica. Os números do texto têm de bater certo com os da figura: abre `book/figs/NN.typ` e confirma. Não edites figuras.
Escreve "1 580 €" e "8%" com espaços normais. O livro trata dos espaços fixos.

## Factos e fontes

- Confirma cada facto na fonte oficial, na data em que escreves. As notas da primeira volta (`notas/factos-*.md`) são só um ponto de partida.
- O livro usa-se em 2027. Dá o valor de 2027 quando está publicado; senão dá o de 2026 e diz que é de 2026.
- Cada regra legal, taxa, limite ou prazo leva a citação `@chave` do `references.bib`, colada à frase, antes do ponto. Só chaves que existem.
- Refaz todas as contas com código antes de as escreveres.

## Verificar

```sh
python3 notas/verifica.py 04-banco            # tem de dizer "ok"
./ver-cap.sh 04-banco <pasta> 80              # PNG por página: abre-as e olha
```

`?reserva?` a vermelho nas imagens é normal: a ligação só funciona no livro inteiro. Figuras e componentes já funcionam: não os mudes.

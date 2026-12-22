#import "../components.typ": *
#import "../theme.typ": palette

#chapter(
  [Criar uma reserva e poupar],
  [Define quanto precisas, quando podes usar o dinheiro e onde o vais guardar.],
  read-time: "10 min",
  goals: (
    [Separar imprevistos de despesas conhecidas.],
    [Calcular um alvo que reflita o teu risco.],
    [Comparar segurança, acesso, custos e taxa.],
  ),
) <cap-reserva>

#lead[
  Uma reserva paga despesas necessárias cuja data ou valor não podias prever. Pode reduzir a necessidade de recorrer a crédito perante uma avaria, uma urgência ou uma quebra de rendimento.
]

#photo-card(
  "assets/images/poupar-dinheiro.jpeg",
  kicker: "O PRIMEIRO MARCO",
  caption: [Poupar fica mais concreto quando o alvo tem um valor, uma regra de uso e uma data de revisão.],
  tint: palette.lime-soft,
)

=== Define o que conta

Seguro anual, propinas, impostos e manutenção normal não são imprevistos. Reparte esses valores no orçamento.

Escreve as situações em que podes usar a reserva. Se retirares dinheiro, inclui a reposição nos meses seguintes. O portal Todos Contam recomenda uma poupança regular para formar uma reserva destinada a situações imprevistas @todoscontam-poupar.

=== Calcula o alvo

Soma as despesas que terias de manter com menos rendimento:

- habitação e serviços básicos;
- alimentação e transporte necessário;
- saúde e seguros essenciais;
- prestações mínimas.

Multiplicar esse total por três ou seis meses é uma referência prática, não uma regra oficial. Duas fontes de rendimento estáveis podem permitir um alvo menor. Rendimento irregular, pessoas a cargo, doença ou uma procura de emprego mais demorada podem justificar um alvo maior.

#data-table(
  columns: (32mm, 1fr, 1fr),
  header: ([Situação], [Fator a ponderar], [Resposta possível]),
  rows: (
    ([Rendimento estável], [Baixa variação e duas fontes no agregado], [Começar por menos meses e rever]),
    ([Rendimento variável], [Meses fracos e obrigações fixas], [Usar uma média prudente e aumentar o alvo]),
    ([Pessoas a cargo], [Mais despesas que não podes adiar], [Aumentar o alvo ou reforçar seguros]),
    ([Dívida cara], [A reserva evita novo crédito, mas a dívida tem custo], [Criar uma primeira reserva e dividir o excedente]),
  ),
  compact: true,
  note: [Critérios de decisão. Não constituem limites legais nem garantem que o valor chegue para todos os casos.],
)

=== Exemplo: quatro meses

A Inês soma 1 150 € de despesas essenciais. Escolhe quatro meses porque vive sozinha e depende de um rendimento. O alvo é 4 600 €.

Já tem 1 150 €. Faltam 3 450 €. Se transferir 230 € por mês, atinge o alvo em quinze meses. A conta ignora juros para manter uma previsão prudente.

#bar-chart(
  bars: (
    (label: [Hoje], value: 1150, display: [1 150 €]),
    (label: [5 meses], value: 2300, display: [2 300 €]),
    (label: [10 meses], value: 3450, display: [3 450 €]),
    (label: [15 meses], value: 4600, display: [4 600 €]),
  ),
  max-value: 4600,
  note: [Exemplo fictício: saldo inicial de 1 150 € e quinze reforços de 230 €.],
)

=== Onde guardar

Guarda a reserva num produto com acesso simples, baixo risco de perda e poucos custos. Compara a taxa depois destes critérios.

Em regra, o Fundo de Garantia de Depósitos protege os depósitos elegíveis até 100 000 € por depositante e por instituição @bportugal-garantia. Confirma a instituição que recebe o depósito e o sistema de garantia aplicável. A garantia não cobre ações, obrigações ou fundos.

Os Certificados de Aforro Série F têm capital garantido pelo Estado, taxa variável e resgate após o primeiro vencimento trimestral de juros @igcp-serie-f. Por isso, não permitem resgate logo após a subscrição.

#data-table(
  columns: (27mm, 1fr, 1fr, 1fr),
  header: ([Opção], [Acesso], [Proteção], [Confirma]),
  rows: (
    ([Conta à ordem], [Imediato], [Depósito elegível], [Comissões e separação da conta diária]),
    ([Depósito a prazo], [Depende do contrato], [Depósito elegível], [Mobilização, perda de juros e renovação]),
    ([Certificado de Aforro F], [Após o primeiro trimestre], [Capital garantido pelo Estado], [Taxa, prazo e tempo necessário para receber o resgate]),
  ),
  compact: true,
)

Capital garantido não significa poder de compra garantido. A inflação pode reduzir o valor real. Também não significa acesso imediato.

#callout(kind: "action")[
  Soma um mês de despesas essenciais. Escolhe o primeiro marco da reserva, mesmo que ainda não seja o alvo final. Cria uma transferência automática no dia em que recebes.
]

#chapter-end(
  (
    [A reserva cobre o que é necessário e não estava previsto.],
    [O número de meses depende do risco; não existe um valor universal.],
    [Compara segurança, acesso e custos antes da taxa.],
  ),
  actions: (
    [Escrever as regras de uso da reserva.],
    [Definir o primeiro marco e a data.],
    [Confirmar a proteção e a mobilização do produto escolhido.],
  ),
)

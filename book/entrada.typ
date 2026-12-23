#import "components.typ": *

// Contents, built from the chapters themselves.
#larga([O que vais], [encontrar], [aqui], {
  context {
    let caps = query(<chapter-start>).filter(m => m.value.numero != none)
    let parts = caps.map(m => m.value.part).dedup()
    let col(ps) = for (i, p) in ps.enumerate() {
      block(above: if i == 0 { 0pt } else { 17pt }, below: 9pt, tracked(p, fill: green, size: 7.6pt))
      for m in caps.filter(m => m.value.part == p) {
        block(breakable: false, above: 8.4pt, below: 8.4pt, link(m.location(), grid(
          columns: (21pt, 1fr, auto),
          column-gutter: (0pt, 8pt),
          text(size: 12.4pt, style: "italic", fill: green, str(m.value.numero)),
          { set par(justify: false, leading: 4.6pt); text(size: 11.2pt, hyphenate: false, m.value.title) },
          text(size: 11.2pt, str(counter(page).at(m.location()).first())),
        )))
      }
    }
    grid(columns: (1fr, 1fr), column-gutter: gutter, col(parts.slice(0, 2)), col(parts.slice(2)))
  }
})

#chapter([Como ler], [este livro], [sem perder tempo])

#abertura("E")[ste guia é para quem vive, trabalha ou estuda em Portugal e quer deixar de adivinhar. Não precisas de saber finanças. Precisas de somar, subtrair, multiplicar e dividir.]

Cada capítulo funciona sozinho. No topo diz quanto vale, quanto demora e onde se faz. No fundo tem uma lista do que podes fazer hoje.

Se tens um problema agora, a página seguinte diz-te para onde ir. Se não tens, começa no capítulo 1.

== O que aparece pelo caminho

- *Dica:* uma coisa concreta, com o valor em euros. As 25 que valem mais estão no fim, por ordem.
- *Só cá:* o que em Portugal funciona de outra maneira. Quase todos os conselhos da internet foram escritos para outro país.
- *Copia e envia:* a mensagem já escrita para o banco, os recursos humanos ou a operadora.
- *Regra:* o que fica se esqueceres o resto.

Nos desenhos, o verde é o que guardas ou ganhas. O vermelho é o que perdes, deves ou pagas.

== Quem vais conhecer

São inventados, mas os problemas são os de muita gente. Os salários também.

#tabela(
  columns: (auto, 1fr),
  align: (left, left),
  ([Quem], [O que se passa]),
  ([*Inês*, 25], [Primeiro emprego no Porto, 1 400 € brutos. Quer começar bem]),
  ([*Joana*, 29], [Divide casa com a Inês. Vai ficar sem emprego]),
  ([*Tiago*, 29], [Designer em Coimbra. Troca o contrato por recibos verdes]),
  ([*Marta*, 34, e *Rui*, 33], [Setúbal, uma filha, 850 € de renda. Querem comprar casa]),
  ([*Teresa*, 58], [Mãe da Inês. Faz contas à reforma]),
)

== O que este livro não faz

É informação geral, não é aconselhamento financeiro, fiscal ou jurídico. Não te diz em que investir e não promete rendimentos. Quando nomeia empresas, é para comparar preços numa data, por ordem alfabética. Ninguém pagou para aqui estar.

Também não substitui um contabilista ou um advogado quando o teu caso é complicado.

Os números pequenos levam-te à fonte, no fim do livro. As taxas e os prazos mudam. Esta edição foi revista em *dezembro de 2026*, com o Orçamento do Estado para 2027 já aprovado, mas ainda por publicar. O que depende dele está assinalado.

#regra[Se não consegues refazer a conta, não assines.]

#larga([Na tua], [situação], [], intro: [Encontra a linha que se parece contigo. Faz a primeira coisa ainda hoje e lê o resto depois.])[
  #tabela(
    tamanho: 11.6pt, ar: 3.6pt,
    columns: (1fr, 1.9fr, auto),
    align: (left, left, right),
    ([O que se passa], [Faz isto primeiro], [Páginas]),
    ([*Estudas* ou acabaste agora], [Pede o passe grátis até aos 23 anos e abre uma conta sem comissões], pags("banco", "carro")),
    ([*Primeiro emprego*], [Manda hoje o pedido de IRS Jovem aos recursos humanos], pags("irsjovem", "salario")),
    ([*O mês não chega ao fim*], [Separa o dinheiro em três contas e revê as contas da casa], pags("orcamento", "contas")),
    ([*Prestações em atraso*], [Escreve ao banco antes da próxima data. Não peças outro crédito], pags("credito")),
    ([*Dinheiro parado à ordem*], [Guarda um mês de despesas e põe o resto a render sem risco], pags("reserva", "produtos")),
    ([*Vives com alguém*, sem casar], [Vejam o que acontece à casa se um de vocês morrer], pags("familia", "irs")),
    ([*Queres casa*, até aos 35 anos], [Confirma se tens as isenções e a garantia pública], pags("casa", "habitacao")),
    ([*Já pagas casa*], [Pede preço de um seguro de vida fora do banco], pags("habitacao", "seguros")),
    ([*Vais ter um filho*], [Pede o abono pré-natal e combinem quem goza que meses], pags("apoios", "familia")),
    ([*Ficaste sem emprego*], [Pede o subsídio no primeiro dia, não no nonagésimo], pags("apoios", "salario")),
    ([*Vais passar recibos verdes*], [Escolhe bem o mês em que abres atividade], pags("recibos")),
    ([*Queres investir*], [Vê primeiro quando vais precisar do dinheiro], pags("antes", "etf", "impostos")),
    ([*O banco propôs-te um PPR*], [Pergunta o custo por ano, em percentagem], pags("ppr")),
    ([*Tens os pais perto da reforma*], [Abre com eles a carreira contributiva], pags("reforma", "burlas")),
    ([*Morreu alguém próximo*], [Participa às Finanças em três meses e pede o reembolso do funeral], pags("familia", "apoios")),
    ([*Recebeste uma mensagem estranha*], [Não respondas nem cliques. Lê isto primeiro], pags("burlas")),
  )
]

#larga([O que só funciona], [assim], [em Portugal], intro: [Metade dos conselhos que vês na internet foi escrita para americanos, ingleses ou brasileiros. Aqui está o que muda.])[
  #tabela(
    tamanho: 11.2pt, ar: 3.2pt,
    columns: (1fr, 1.55fr, auto),
    align: (left, left, right),
    ([Lá fora dizem], [Cá é assim], [Página]),
    ([Usa o cartão para criares um _credit score_], [Não existe. O banco vê o mapa de crédito do Banco de Portugal, e um cartão com limite alto só atrapalha], pags("credito")),
    ([Divide o salário anual por doze], [Recebes 14 vezes. Os dois subsídios pagam o ano, não o mês], pags("orcamento")),
    ([Procura um banco com boas ofertas], [Qualquer banco tem de te dar uma conta de serviços mínimos por cerca de 4 € por ano], pags("banco")),
    ([No primeiro emprego pagas como todos], [Até aos 35 anos, o IRS Jovem isenta-te em parte durante dez anos], pags("irsjovem")),
    ([Seis semanas de licença já é bom], [Em 2027 são seis meses pagos a 100%, se os pais dividirem], pags("apoios")),
    ([Junta 20% para a entrada da casa], [São 10%. Até aos 35 anos, com garantia pública, pode ser zero], pags("casa")),
    ([Fixa a taxa por 30 anos], [A taxa variável é a norma e, desde 2027, amortizar nela não paga comissão], pags("habitacao")),
    ([Desconta os juros da casa no imposto], [Só para créditos feitos até 2011. Quem arrenda é que desconta], pags("habitacao", "casa")),
    ([Guarda a reserva num fundo monetário], [Há Certificados de Aforro, garantidos pelo Estado, a partir de 100 €], pags("reserva")),
    ([Compra VOO ou VTI e vive de dividendos], [Não os consegues comprar. Usas fundos europeus, e os que acumulam adiam o imposto], pags("etf")),
    ([Abre uma conta isenta de imposto], [Não há. Mas ao fim de 8 anos a taxa sobre o ganho desce de 28% para 19,6%], pags("impostos")),
    ([Enche o plano de reforma da empresa], [Quase nenhuma empresa tem. O parente mais próximo é o PPR, que devolve até 400 € por ano], pags("ppr")),
    ([Monta um esquema para fugir ao imposto da herança], [Entre pais, filhos e cônjuges a herança não paga imposto], pags("familia")),
  )
]

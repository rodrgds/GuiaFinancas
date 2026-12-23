#import "components.typ": *

#larga([As 25 dicas], [que valem], [mais], intro: [Os valores vêm dos exemplos do livro. Os teus serão outros, mas a ordem ajuda a escolher por onde começar.], size: 34pt)[
  #context {
    let all = query(<dica>).filter(m => m.value.euros > 0).sorted(key: m => -m.value.euros)
    tabela(
      tamanho: 11pt, ar: 1.2pt,
      columns: (20pt, 1fr, auto, 34pt),
      align: (left, left, right, right),
      ([], [O quê], [Vale], [Página]),
      ..all.slice(0, calc.min(25, all.len())).enumerate().map(((i, m)) => (
        text(style: "italic", fill: green, str(i + 1)),
        link(m.location(), m.value.titulo),
        text(style: "italic", fill: green, m.value.vale),
        link(m.location(), str(counter(page).at(m.location()).first())),
      )),
    )
  }
]

#larga([Os sites], [que valem], [a pena], intro: [Quase todos do Estado, todos grátis. Escreve tu o endereço. Nunca entres por um link que te mandaram.])[
  #tabela(
    tamanho: 11.2pt, ar: 3.4pt,
    columns: (1.05fr, 1.6fr, auto),
    align: (left, left, right),
    ([Site], [Para quê], [Página]),
    ([portaldasfinancas.gov.pt], [IRS, simular em conjunto, comunicar rendas, abrir atividade], pags("irs", "recibos")),
    ([faturas.portaldasfinancas.gov.pt], [e-Fatura: validar faturas e ver as deduções], pags("irs")),
    ([seg-social.pt], [Carreira contributiva, subsídios, abono, simulador da pensão], pags("apoios", "reforma")),
    ([bportugal.pt], [Mapa de crédito, comparar comissões, ver se um banco existe], pags("inicio", "banco", "burlas")),
    ([simuladorprecos.erse.pt], [Comparar luz e gás de todas as empresas], pags("contas")),
    ([balcaodigital.e-redes.pt], [Ver a potência que usas mesmo], pags("contas")),
    ([anacom.pt/tarifarios], [COM.escolha: comparar internet, televisão e telemóvel], pags("contas")),
    ([igcp.pt], [Certificados de Aforro e do Tesouro, AforroNet], pags("reserva", "produtos")),
    ([asf.com.pt], [Comparar PPR, ver se um mediador ou seguradora existe], pags("ppr", "seguros")),
    ([cmvm.pt], [Confirmar corretoras e ver alertas de burla], pags("etf", "burlas")),
    ([portaldahabitacao.pt], [Porta 65 e outros apoios à renda], pags("casa")),
    ([zonamentopf.portaldasfinancas.gov.pt], [Simular o valor patrimonial de uma casa], pags("casa")),
    ([impic.pt], [Ver se a imobiliária tem licença], pags("casa", "burlas")),
    ([automovelonline.mj.pt], [Passar um carro de nome], pags("carro")),
    ([iefponline.iefp.pt], [Inscrição no desemprego, estágios e cursos], pags("apoios")),
    ([livroreclamacoes.pt], [Reclamar por escrito, com resposta obrigatória], pags("banco", "burlas")),
  )
]

#chapter([As regras], [todas], [de seguida])

#context for (i, r) in query(<rule>).enumerate() {
  block(breakable: false, above: 9pt, below: 9pt, link(r.location(), grid(
    columns: (23pt, 1fr),
    text(size: 12.6pt, style: "italic", fill: green, str(i + 1)),
    { set par(justify: false, leading: 5pt); text(size: 10pt, r.value) },
  )))
}

#include "chapters/glossario.typ"

#chapter([De onde vêm], [os factos], [deste livro])

#abertura("C")[ada número pequeno no texto aponta para uma destas fontes. A maior parte é oficial: Autoridade Tributária, Segurança Social, Diário da República, Banco de Portugal, ERSE, IGCP, CMVM, ASF. As outras são preçários e jornais, e só entram quando a página oficial não abre ou não existe.]

Uma página pode mudar de morada ou de conteúdo. Quando uma regra te custar dinheiro, confirma-a na fonte.

#{
  set text(size: 8.8pt, hyphenate: false)
  set par(justify: false, leading: 4.6pt, spacing: 8pt)
  show link: set text(fill: green)
  show regex("https?://\\S+"): _ => text(fill: green, style: "italic")[abrir]
  bibliography("../references.bib", style: "american-medical-association", title: none)
}

== Este livro é aberto

A versão mais recente e o código estão em #link("https://github.com/rodrgds/GuiaFinancas")[github.com/rodrgds/GuiaFinancas]. Se este PDF já tem um ano, vai lá buscar o novo.

Encontraste um erro? Abre um _issue_ com a página e a fonte.

Podes copiar, partilhar e adaptar, com a licença #box[CC BY-SA 4.0]: diz de onde veio e mantém a mesma licença. As imagens dos sites são das respetivas entidades. Os desenhos d'_A Paródia_, de 1900, estão em domínio público.

#import "components.typ": *

#chapter([As regras], [todas], [em duas páginas])

#context for (i, r) in query(<rule>).enumerate() {
  block(breakable: false, above: 9.6pt, below: 9.6pt, link(r.location(), grid(
    columns: (23pt, 1fr),
    text(size: 12.6pt, style: "italic", fill: green, str(i + 1)),
    { set par(justify: false, leading: 5.2pt); text(size: 10.2pt, r.value) },
  )))
}

#include "chapters/glossario.typ"

#chapter([De onde vêm], [os factos], [deste livro])

#abertura("C")[ada número pequeno no texto aponta para uma destas fontes. São oficiais ou de supervisores: Banco de Portugal, Autoridade Tributária, Segurança Social, ASF, CMVM, IGCP, ESMA. Cada uma tem a data da última consulta.]

Uma página oficial pode mudar de morada ou de conteúdo. Quando uma regra te custar dinheiro, confirma-a na fonte.

#{
  set text(size: 8.8pt, hyphenate: false)
  set par(justify: false, leading: 4.6pt, spacing: 8pt)
  show link: set text(fill: green)
  show regex("https?://\\S+"): _ => text(fill: green, style: "italic")[abrir]
  bibliography("../references.bib", style: "american-medical-association", title: none)
}

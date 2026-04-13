#import "@preview/gentle-clues:1.3.1": *

// Restored simpler main.typ (fallback to earlier working state)

#set page(
  paper: "a4",
  margin: (top: 15mm, bottom: 15mm, left: 15mm, right: 15mm),
  header: context {
    align(right, text(10pt, fill: luma(120), italic)[#_sectionTitle])
  },
  footer: context {
    align(center, text(size: 10pt, fill: luma(120))[counter(page).get()])
  },
)

#let _sectionTitle = ""

// Body text
#set text(font: "Helvetica", size: 16pt, fill: rgb("#252525"), lang: "pt")

// Headings
#show heading: it => {
  set block(above: 24pt, below: 12pt)
  set text(font: "Helvetica", weight: "bold", fill: rgb("#252525"))
  it
}

// Lists spacing
#show list.item: set block(below: 12pt)
#show enum.item: set block(below: 12pt)

// Cover
#set page(margin: 0pt, header: none, footer: none)
#place(float: true, top + left, scope: "parent", image("assets/cover.jpg", width: 210mm, height: 297mm))
#pagebreak()

// Title page
#set page(paper: "a4", margin: (top: 15mm, bottom: 15mm, left: 15mm, right: 15mm))
#v(3cm)
#align(center, text(36pt)[*Da Mesada ao Milhão*])
#v(12pt)
#align(center, text(18pt)[O Guia Completo das Tuas Finanças Pessoais])
#v(2cm)
#align(center, text(16pt)[Rodrigo D.])
#v(4cm)

// Table of contents
#set heading(numbering: none)
#align(center, text(45pt)[Índice])
#v(2cm)
#outline(title: none, depth: 3, indent: auto)
#pagebreak()

// Chapters (include files)
#set page(paper: "a4", margin: (top: 15mm, bottom: 15mm, left: 15mm, right: 15mm))
#include "chapters/001-financas-pessoais.typ"
#pagebreak()
#include "chapters/002-orcamentacao.typ"
#pagebreak()
#include "chapters/003-poupar.typ"
#pagebreak()
#include "chapters/004-credito-divida.typ"
#pagebreak()
#include "chapters/005-contratos-trabalho.typ"
#pagebreak()
#include "chapters/006-seguros.typ"
#pagebreak()
#include "chapters/008-intro-investimentos.typ"
#pagebreak()
#include "chapters/009-opcoes-investimento.typ"
#pagebreak()
#include "chapters/010-mercado-acoes.typ"
#pagebreak()
#include "chapters/011-pprs.typ"
#pagebreak()
#include "chapters/012-impostos-implicacoes-fiscais.typ"
#pagebreak()
#include "chapters/013-custos-subsidios.typ"
#pagebreak()
#include "chapters/014-ferramentas-recursos.typ"
#pagebreak()
#include "chapters/015-evitar-fraudes.typ"
#pagebreak()
#include "chapters/016-aprendizagem-continua.typ"
#pagebreak()
#include "chapters/100-conclusao.typ"

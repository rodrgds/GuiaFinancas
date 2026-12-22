// Da mesada ao milhão. Build: typst compile --font-path assets/fonts --ignore-system-fonts main.typ
#import "book/style.typ": book
#show: book

#include "book/capa.typ"
#include "book/entrada.typ"

#include "book/chapters/01-ponto-de-partida.typ"
#include "book/chapters/02-orcamento.typ"
#include "book/chapters/03-reserva.typ"
#include "book/chapters/04-credito.typ"
#include "book/chapters/05-trabalho.typ"
#include "book/chapters/06-seguros.typ"
#include "book/chapters/07-antes-de-investir.typ"
#include "book/chapters/08-investimentos.typ"
#include "book/chapters/09-ppr.typ"
#include "book/chapters/10-impostos.typ"
#include "book/chapters/11-burlas.typ"
#include "book/chapters/12-plano.typ"

#include "book/fecho.typ"

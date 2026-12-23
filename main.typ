// Da mesada ao milhão. Build: typst compile --font-path assets/fonts --ignore-system-fonts main.typ
#import "book/style.typ": book
#import "book/components.typ": parte
#show: book

#include "book/capa.typ"
#include "book/entrada.typ"

#parte("I", "Organizar", "tonel.jpg", [“O tonel das Danaides”, M. Gustavo Bordalo Pinheiro, _A Paródia_ n.º 11, março de 1900.])[
  Em 1900, os impostos caíam num tonel sem fundo. Muitas contas à ordem funcionam da mesma maneira. Antes de ganhares mais, tapa os buracos.
]
#include "book/chapters/01-ponto-de-partida.typ"
#include "book/chapters/02-orcamento.typ"
#include "book/chapters/03-reserva.typ"
#include "book/chapters/04-banco.typ"
#include "book/chapters/05-contas-da-casa.typ"
#include "book/chapters/06-credito.typ"

#parte("II", "Ganhar", "pata.jpg", [“Milho para a engorda da pata dos ovos d’oiro”, M. Gustavo Bordalo Pinheiro, _A Paródia_ n.º 16, maio de 1900.])[
  O trabalho engorda a pata. Convém saberes quantos ovos são teus: o que descontas, o que podes recuperar e o que o Estado te deve.
]
#include "book/chapters/07-salario.typ"
#include "book/chapters/08-irs-jovem.typ"
#include "book/chapters/09-recibos-verdes.typ"
#include "book/chapters/10-irs.typ"
#include "book/chapters/11-apoios.typ"

#parte("III", "Viver", "galinha.jpg", [“A Economia: a Galinha Choca”, Rafael Bordalo Pinheiro, _A Paródia_ n.º 4, fevereiro de 1900.])[
  Casa, carro, família. São os ovos maiores e os que mais custa partir. Uma boa decisão aqui vale mais do que dez anos de cafés cortados.
]
#include "book/chapters/12-arrendar-ou-comprar.typ"
#include "book/chapters/13-credito-habitacao.typ"
#include "book/chapters/14-carro.typ"
#include "book/chapters/15-seguros.typ"
#include "book/chapters/16-familia.typ"

#parte("IV", "Investir", "cao.jpg", [“A Finança: o Grande Cão”, Rafael Bordalo Pinheiro, _A Paródia_ n.º 2, janeiro de 1900.])[
  Parece perigoso e come tudo o que lhe dão. Com trela curta, custos baixos e tempo, faz-te companhia durante décadas.
]
#include "book/chapters/17-antes-de-investir.typ"
#include "book/chapters/18-produtos.typ"
#include "book/chapters/19-primeiro-etf.typ"
#include "book/chapters/20-ppr.typ"
#include "book/chapters/21-impostos.typ"
#include "book/chapters/22-reforma.typ"

#parte("V", "Manter", "papagaio.jpg", [“A Retórica Parlamentar: o Grande Papagaio”, Rafael Bordalo Pinheiro, _A Paródia_ n.º 18, maio de 1900.])[
  Há sempre alguém que fala bem e quer o teu dinheiro. Aprende a desligar o papagaio e a manter o resto em ordem.
]
#include "book/chapters/23-burlas.typ"
#include "book/chapters/24-plano.typ"

#include "book/fecho.typ"

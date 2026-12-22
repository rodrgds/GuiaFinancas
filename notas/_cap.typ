// Sets one chapter on its own: typst compile ... --input cap=02-orcamento
#import "/book/style.typ": book
#show: book
#include "/book/chapters/" + sys.inputs.cap + ".typ"
#pagebreak()
#bibliography("/references.bib", style: "american-medical-association", title: none)

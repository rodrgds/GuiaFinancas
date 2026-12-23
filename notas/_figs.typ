// Contact sheet of figures: --input f=07
#import "/book/style.typ": book
#import "/book/components.typ": figura
#show: book
#import "/book/figs/" + sys.inputs.f + ".typ" as figs
#for (n, f) in dictionary(figs).pairs() { if type(f) == content and n not in ("bandeira",) [ #text(size: 7pt, fill: rgb("#999"), n) #figura(f) ] }

#import "../draw.typ": *

// One label, three different products.
#let ppr-formas = canvas(140pt, {
  let w = column-width
  bx(w / 2 - 30pt, 2pt, 60pt, 24pt, fill: none)
  lbl(w / 2, 14pt, [*PPR*])
  let bw = (w - 16pt) / 3
  for (i, (a, b, c)) in (
    ([Seguro], [pode garantir\ o capital], [ASF]),
    ([Fundo de\ pensões], [em regra,\ sobe e desce], [ASF]),
    ([Fundo de\ investimento], [em regra,\ sobe e desce], [CMVM]),
  ).enumerate() {
    let x = i * (bw + 8pt)
    arr((w / 2 + (i - 1) * 18pt, 26pt), (x + bw / 2, 50pt))
    bx(x, 51pt, bw, 64pt)
    lbl(x + bw / 2, 67pt, strong(a), size: 9pt)
    lbl(x + bw / 2, 98pt, b, size: 9pt)
    lbl(x + bw / 2, 121pt, c, at: center + top, fill: green)
  }
})

// How much to put in to reach the most the State gives back.
#let ppr-deducao = canvas(178pt, {
  let base = 142pt
  let k = 116pt / 2000
  let w = column-width / 3
  for (i, (v, d, name)) in ((2000, 400, [Menos de 35]), (1750, 350, [35 a 50]), (1500, 300, [Mais de 50])).enumerate() {
    let x = i * w + 13pt
    let bw = w - 26pt
    bx(x, base - v * k, bw, v * k)
    bx(x, base - d * k, bw, d * k, fill: hatch)
    lbl(x + bw / 2, base - v * k - 4pt, [#num(v) €], at: center + bottom)
    lbl(x + bw / 2, base - d * k - 4pt, [#d €], at: center + bottom, fill: green)
    lbl(x + bw / 2, base + 5pt, name, at: center + top)
  }
  ln((0pt, base), (column-width, base), stroke: 0.8pt + ink)
  lbl(column-width / 2, base + 19pt, [Idade no dia 1 de janeiro do ano da entrega], at: center + top)
})

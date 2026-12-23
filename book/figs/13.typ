#import "../draw.typ": *
#import "../components.typ": papel

// 200 000 euros over 35 years at three rates: interest paid in total.
#let tres-taxas = barras((
  ([3%: 770 €/mês], 123274, hatch-red, [123 274 €]),
  ([4%: 886 €/mês], 171931, hatch-red, [171 931 €]),
  ([5%: 1 009 €/mês], 223938, hatch-red, [223 938 €]),
), lw: 86pt, end: 54pt)

// Where each payment goes. 200 000 euros, 4%, 35 years, 885.55 euros a month.
#let onde-vai = canvas(150pt, {
  let (x1, x2, y1, y2) = (34pt, column-width - 8pt, 8pt, 120pt)
  let r = 0.04 / 12
  let pm = 885.55
  let juro(a) = { let m = a * 12; let c = 200000 * calc.pow(1 + r, m) - pm * (calc.pow(1 + r, m) - 1) / r; calc.max(0, c * r) }
  let X(a) = x1 + (x2 - x1) * a / 35
  let Y(v) = y2 - (y2 - y1) * v / 885.55
  let pts = range(0, 36).map(a => (X(a), Y(juro(calc.min(a, 34.99)))))
  area(pts + ((X(35), Y(0)), (X(0), Y(0))), fill: hatch-red)
  area(pts + ((X(35), Y(885.55)), (X(0), Y(885.55))), fill: hatch)
  poly(pts)
  bx(x1, y1, x2 - x1, y2 - y1)
  lbl(X(8.4), Y(230), box(fill: paper, outset: 2pt)[juros do banco], fill: red)
  lbl(X(25), Y(640), box(fill: paper, outset: 2pt)[casa que já é tua], fill: green)
  for a in (0, 10, 20, 30) { lbl(X(a), y2 + 4pt, if a == 30 { [30 anos] } else { str(a) }, at: center + top) }
  lbl(x1 - 5pt, Y(885.55) + 4pt, [886 €], at: right + horizon)
  lbl(x1 - 5pt, Y(0), [0], at: right + horizon)
})

// Paying 5 000 euros early on 200 000 at 4% with 30 years left: interest saved.
#let amortizar = barras((
  ([Baixar a prestação], 3593, hatch, [3 593 €]),
  ([Baixar o prazo], 11133, hatch, [11 133 €]),
), lw: 92pt)

// 198 000 euros over 35 years at 3.8%, 45 euros a month of insurance, 2 068 euros of upfront costs.
#let fine = papel(
  [Ficha FINE],
  canto: [crédito à habitação],
  [Características],
  ([Montante e prazo], [198 000 €, 35 anos]),
  ([TAN: Euribor + spread de 0,75%], [3,80%], 1),
  ([TAEG], [4,3%], 2),
  ([MTIC, tudo o que vais pagar], [379 270 €], 2),
  ([Prestação], [853,10 €]),
  [Vendas associadas],
  ([Seguro de vida e cartão no banco], [spread 0,75%], 3),
  ([Sem produtos associados], [spread 1,25%], 3),
  [Reembolso antecipado],
  ([Comissão, taxa variável], [0%], 4),
  chaves: (
    [O spread fica contigo 35 anos. A Euribor muda.],
    [Compara propostas por estes dois números.],
    [Pede os dois preços e faz a conta com seguros de fora.],
    [Zero desde 2027. Em taxa fixa pode ir até 2%.],
  ),
  nota: [Ficha inventada, com as linhas que encontras numa verdadeira.],
)

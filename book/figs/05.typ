#import "../draw.typ": *
#import "../components.typ": papel

// One afternoon of changes, per year. Two people, metropolitan area, prices of December 2026.
#let tarde = pares((
  ([Banco], 127.92, 8.49, [128 €], [8 €]),
  ([Luz: potência], 167.01, 81.91, [167 €], [82 €]),
  ([Luz: energia], 820.08, 699.48, [820 €], [699 €]),
  ([Net e telemóveis], 720, 228, [720 €], [228 €]),
  ([Ir trabalhar], 654.58, 440, [655 €], [440 €]),
), lw: 86pt, bh: 10pt, nomes: ([antes], [depois]))

// The daily charge by contracted power, 2027 transitional tariff, VAT included.
#let potencia = barras((
  ([6,9 kVA], 167.01, none, [167 €]),
  ([5,75 kVA], 140.88, none, [141 €]),
  ([4,6 kVA], 115.96, none, [116 €]),
  ([3,45 kVA], 81.91, hatch, [82 €]),
), lw: 56pt)

// 30 days, 6.9 kVA, 300 kWh, 2027 transitional tariff.
#let fatura-luz = papel(
  [Fatura da eletricidade],
  canto: [30 dias],
  [O que tens contratado],
  ([Potência contratada], [6,9 kVA], 1),
  ([Opção horária], [simples], 2),
  [O que pagas],
  ([Potência: 30 dias × 0,3720 €], [11,16 €], 1),
  ([Energia: 200 kWh × 0,1740 €], [34,80 €], 3),
  ([Energia: 100 kWh × 0,1740 €], [17,40 €], 3),
  ([Contribuição audiovisual], [2,85 €]),
  ([IVA a 6% e a 23%], [8,83 €], 4),
  ([*Total*], [*75,04 €*]),
  chaves: (
    [Pagas potência todos os dias, mesmo com a casa vazia.],
    [Bi-horária só compensa com mais de 37% do consumo à noite.],
    [O preço por kWh é o número que comparas entre empresas.],
    [Os primeiros 200 kWh por mês pagam 6%. O resto paga 23%.],
  ),
  nota: [Exemplo com as tarifas reguladas de 2027. Sem as taxas de poucos cêntimos.],
)

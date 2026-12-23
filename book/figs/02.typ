#import "../draw.typ": *

// Where each of the couple's 2 900 euros goes.
#let casal-plano = canvas(214pt, {
  let parts = (
    (1040, [Renda e contas], none),
    (780, [Comida, saúde, transportes], none),
    (120, [Despesas anuais], hatch-ink),
    (500, [Entrada da casa], hatch-ink),
    (380, [Escolhas], none),
    (80, [Margem], hatch),
  )
  let k = 206pt / 2900
  let y = 4pt
  for (v, name, f) in parts {
    let h = v * k
    bx(12pt, y, 64pt, h, fill: f)
    let c = if f == hatch { green } else { ink }
    ln((76pt, y + h / 2), (92pt, y + h / 2), stroke: 0.5pt + c)
    lbl(97pt, y + h / 2, name, at: left + horizon, fill: c)
    lbl(column-width - 2pt, y + h / 2, [#num(v) €], at: right + horizon, fill: c)
    y += h
  }
})

// One salary account feeds two others on the day the money comes in.
#let tres-contas = canvas(172pt, {
  let w = column-width
  let bw = 106pt
  bx(w / 2 - 66pt, 2pt, 132pt, 36pt)
  lbl(w / 2, 20pt, [*Conta do ordenado*\ renda, luz, prestações])
  bx(2pt, 104pt, bw, 50pt)
  lbl(2pt + bw / 2, 129pt, [*Dia a dia*\ comida, passe, cafés\ um cartão só para isto], size: 8.8pt)
  bx(w - bw - 2pt, 104pt, bw, 50pt, fill: hatch)
  bx(w - bw + 4pt, 109pt, bw - 12pt, 40pt, fill: paper, stroke: none)
  lbl(w - 2pt - bw / 2, 129pt, [*Guardar*\ anuais, reserva,\ objetivo], fill: green, size: 8.8pt)
  arr((w / 2 - 34pt, 38pt), (2pt + bw / 2, 103pt))
  arr((w / 2 + 34pt, 38pt), (w - 2pt - bw / 2, 103pt), stroke: 0.8pt + green)
  lbl(60pt, 66pt, [780 + 380 €], at: right + horizon)
  lbl(w - 60pt, 66pt, [120 + 500 €], at: left + horizon, fill: green)
  lbl(w / 2, 84pt, [no dia em que\ o ordenado entra], size: 8.8pt)
  lbl(w / 2, 160pt, [Quando a segunda conta chega a zero, o mês acabou.], at: center + top)
})

// The same 360 euros: one hit in December or thirty a month.
#let seguro-ano = canvas(136pt, {
  let x0 = 34pt
  let base = 118pt
  let w = (column-width - x0) / 12
  let k = 100pt / 360
  for (i, m) in ("J", "F", "M", "A", "M", "J", "J", "A", "S", "O", "N", "D").enumerate() {
    bx(x0 + i * w + 2.5pt, base - 30 * k, w - 5pt, 30 * k, fill: hatch)
    lbl(x0 + (i + 0.5) * w, base + 5pt, m, at: center + top)
  }
  bx(x0 + 11 * w + 2.5pt, base - 360 * k, w - 5pt, 360 * k)
  bx(x0 + 11 * w + 2.5pt, base - 30 * k, w - 5pt, 30 * k, fill: hatch)
  ln((x0, base), (column-width, base), stroke: 0.8pt + ink)
  lbl(x0 - 5pt, base - 360 * k, [360 €], at: right + horizon)
  lbl(x0 - 5pt, base - 30 * k, [30 €], at: right + horizon, fill: green)
  ln((x0, base - 360 * k), (x0 + 11 * w, base - 360 * k), stroke: dash)
  lbl(x0 + 7.4 * w, base - 72pt, [Tudo em dezembro], at: center + horizon)
  arr((x0 + 9.6 * w, base - 72pt), (x0 + 11 * w, base - 72pt))
  lbl(x0 + 4.4 * w, base - 34pt, [Um pouco todos os meses], fill: green)
  arr((x0 + 4.4 * w, base - 27pt), (x0 + 4.4 * w, base - 12pt), stroke: 0.8pt + green)
})

// Irregular income: live on the lowest month, decide about the rest.
#let rendimento-irregular = canvas(172pt, {
  let x0 = 38pt
  let base = 142pt
  let k = 120pt / 2100
  let vals = (1100, 1750, 1300, 980, 2100, 1450)
  let w = (column-width - x0) / 6
  for (i, v) in vals.enumerate() {
    let x = x0 + i * w + 6pt
    bx(x, base - 980 * k, w - 12pt, 980 * k)
    if v > 980 { bx(x, base - v * k, w - 12pt, (v - 980) * k, fill: hatch) }
    lbl(x + w / 2 - 6pt, base - v * k + if v == 980 { 5pt } else { -3pt }, num(v), at: center + if v == 980 { top } else { bottom }, size: 9pt)
    lbl(x + w / 2 - 6pt, base + 5pt, ([Jan], [Fev], [Mar], [Abr], [Mai], [Jun]).at(i), at: center + top)
  }
  ln((x0, base), (column-width, base), stroke: 0.8pt + ink)
  ln((x0 - 3pt, base - 980 * k), (column-width, base - 980 * k), stroke: green-dash)
  lbl(x0 - 6pt, base - 980 * k, [980 €], at: right + horizon, fill: green)
  lbl(x0 - 6pt, base, [0], at: right + horizon)
  lbl(x0 + 3 * w, base + 19pt, [Por baixo da linha, o plano. Por cima, uma decisão.], at: center + top)
})

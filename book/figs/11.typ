#import "../draw.typ": *

// Stop, confirm somewhere else, then decide.
#let travao = canvas(134pt, {
  let w = column-width
  let bw = 62pt
  let gap = (w - 3 * bw) / 2
  for (i, (a, b)) in (([Parar], [fecha\ a mensagem]), ([Confirmar], [liga tu para o\ número oficial]), ([Decidir], [só depois\ pagas])).enumerate() {
    let x = i * (bw + gap)
    bx(x, 34pt, bw, 56pt, fill: if i == 1 { hatch } else { none })
    if i == 1 { bx(x + 4.5pt, 38.5pt, bw - 9pt, 47pt, fill: paper, stroke: none) }
    lbl(x + bw / 2, 48pt, strong(a), fill: if i == 1 { green } else { ink })
    lbl(x + bw / 2, 71pt, b, size: 8.4pt)
    if i < 2 { arr((x + bw + 2pt, 62pt), (x + bw + gap - 2pt, 62pt)) }
  }
  // The shortcut a scammer wants.
  let (xa, xb) = (bw / 2, w - bw / 2)
  poly(((xa, 34pt), (xa, 14pt), (xb, 14pt)), stroke: red-dash)
  arr((xb, 14pt), (xb, 33pt), stroke: 0.8pt + red)
  lbl(w / 2, 10pt, [o atalho que a burla quer: “é urgente”], at: center + bottom, fill: red)
  poly(((w - bw / 2, 90pt), (w - bw / 2, 114pt), (bw / 2, 114pt)), stroke: dash)
  arr((bw / 2, 114pt), (bw / 2, 92pt))
  lbl(w / 2, 120pt, [não bate certo? volta ao início e não pagues], at: center + top)
})

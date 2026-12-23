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

// The same amount, two very different screens.
#let mbway = canvas(190pt, {
  let pw = 98pt
  let phone(x, title, big, sub, btn, c, h) = {
    place(top + left, dx: x, dy: 2pt, rect(width: pw, height: 154pt, radius: 9pt, stroke: 0.8pt + ink, fill: white))
    ln((x + 38pt, 9pt), (x + pw - 38pt, 9pt), stroke: 1.4pt + ink)
    lbl(x + pw / 2, 27pt, title, fill: c, roman: true, size: 9pt)
    ln((x + 8pt, 38pt), (x + pw - 8pt, 38pt), stroke: thin)
    lbl(x + pw / 2, 62pt, big, roman: true, size: 19pt, fill: c)
    lbl(x + pw / 2, 92pt, sub, roman: true, size: 8.6pt)
    place(top + left, dx: x + 12pt, dy: 120pt, rect(width: pw - 24pt, height: 20pt, radius: 5pt, fill: c, stroke: none))
    lbl(x + pw / 2, 130pt, text(fill: white, weight: "bold", btn), roman: true, size: 9pt)
  }
  phone(8pt, [Recebeste dinheiro], [+80 €], [de Carlos M.\ Já está na conta], [Ok], green, hatch)
  phone(column-width - pw - 8pt, [Pedido de dinheiro], [80 €], [Carlos M. pede-te\ 80 €], [Aceitar], red, hatch-red)
  lbl(8pt + pw / 2, 162pt, [Não tens de fazer nada], at: center + top, fill: green)
  lbl(column-width - pw / 2 - 8pt, 162pt, [Se aceitas, pagas tu], at: center + top, fill: red)
})

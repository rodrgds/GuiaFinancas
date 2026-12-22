// Type, colour and page. Everything else imports from here.
#let serif = ("Crimson", "Libertinus Serif")

#let ink = rgb("#121512")
// Green is what you keep or grow. Red is only what you lose, owe or pay.
#let green = rgb("#1b6137")
#let red = rgb("#b0261d")
#let paper = rgb("#fcfbf7")
#let gray = rgb("#eeefe8")
#let faint = rgb("#8a8a8a")

#let hair = 0.6pt + ink
#let thin = 0.45pt + ink
#let bold-line = 1.1pt + ink
#let green-line = 1.1pt + green
#let green-thin = 0.55pt + green
#let red-line = 1.1pt + red
#let red-thin = 0.55pt + red
#let dash = (paint: ink, thickness: 0.6pt, dash: (3pt, 2pt))
#let green-dash = (paint: green, thickness: 0.8pt, dash: (3.5pt, 2.5pt))
#let red-dash = (paint: red, thickness: 0.8pt, dash: (3.5pt, 2.5pt))

// 4:5, so every page can also be posted as an image.
#let page-width = 200mm
#let page-height = 250mm
#let margin-x = 12mm
#let margin-top = 20mm
#let margin-bottom = 13mm
// Chapter openings start higher than running pages.
#let title-lift = 9mm
#let gutter = 8.4mm
#let column-width = (page-width - 2 * margin-x - gutter) / 2

#let body-size = 10.8pt
#let leading = 8.1pt
#let par-gap = 16.4pt

#let tracked(body, size: 7.6pt, fill: ink, tracking: 0.2em) = text(
  size: size,
  tracking: tracking,
  fill: fill,
  upper(body),
)

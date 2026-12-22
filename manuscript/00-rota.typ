#import "../components.typ": *
#import "../theme.typ": palette

#pagebreak(weak: true)

#text(
  font: ("Inter Display", "Inter", "DejaVu Sans"),
  size: 8pt,
  weight: "bold",
  tracking: 0.1em,
  fill: palette.accent-dark,
)[ESCOLHE ONDE COMEÇAR]

#v(4mm)
#text(
  font: ("Inter Display", "Inter", "DejaVu Sans"),
  size: 25pt,
  weight: "bold",
  fill: palette.ink,
)[Não precisas de ler tudo de seguida]

#v(5mm)
#lead[
  Começa pelo problema com o prazo mais curto ou o maior custo imediato. Depois, volta ao início e segue a ordem do livro. Os números de capítulo abaixo são ligações internas no PDF.
]

#decision-cards((
  (
    title: [O mês acaba com saldo negativo],
    body: [Vai para #link(label("cap-orcamento"))[2 · Orçamento]. Regista despesas anuais e compara o previsto com o real.],
    fill: palette.red-soft,
    accent: palette.red,
  ),
  (
    title: [Tens pagamentos em atraso],
    body: [Vai para #link(label("cap-credito"))[4 · Crédito]. Contacta a instituição antes de pedir novo crédito.],
    fill: palette.amber-soft,
    accent: palette.amber,
  ),
  (
    title: [Não tens dinheiro para um imprevisto],
    body: [Vai para #link(label("cap-reserva"))[3 · Reserva]. Define um primeiro valor que consigas atingir.],
    fill: palette.blue-soft,
    accent: palette.blue,
  ),
  (
    title: [Queres começar a investir],
    body: [Vai para #link(label("cap-antes-investir"))[7 · Antes de investir]. Confirma prazo, reserva e dívida.],
    fill: palette.accent-soft,
    accent: palette.accent-dark,
  ),
  (
    title: [Recebeste uma mensagem suspeita],
    body: [Vai para #link(label("cap-fraude"))[11 · Fraude]. Não autorizes a operação e usa os contactos oficiais.],
    fill: palette.violet-soft,
    accent: palette.violet,
  ),
  (
    title: [Não sabes por onde começar],
    body: [Faz o diagnóstico do capítulo 1. Demora cerca de quinze minutos e dá-te a ordem das próximas decisões.],
    fill: palette.gray-soft,
    accent: palette.ink,
  ),
))

#v(7mm)
#callout(kind: "note", title: [DADOS QUE MUDAM])[
  O livro indica a data de verificação das fontes. Valores fiscais, apoios, taxas e prazos podem mudar. Usa a ligação da citação para confirmar a regra em vigor.
]

#pagebreak()

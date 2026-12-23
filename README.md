<div align="center">
  <a href="https://github.com/rodrgds/GuiaFinancas/releases/latest/download/da-mesada-ao-milhao.pdf"><img src="assets/readme/capa.webp" width="340" alt="Capa do livro Da mesada ao milhão, 2.ª edição, para usar em 2027"></a>

  <h1>Da mesada ao milhão</h1>

  <p>Um guia de finanças pessoais para quem vive em Portugal.<br>Grátis, sem publicidade e feito com as regras de cá.</p>

  <a href="https://github.com/rodrgds/GuiaFinancas/releases/latest/download/da-mesada-ao-milhao.pdf"><img alt="Descarregar o livro em PDF" src="https://shieldcn.dev/badge/PDF-Descarregar_o_livro-1b6137.svg?size=lg&amp;logo=ri:LuDownload"></a>

  <a href="https://github.com/rodrgds/GuiaFinancas/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/github/release/rodrgds/GuiaFinancas.svg?label=vers%C3%A3o&amp;variant=outline&amp;mode=dark"><img alt="Versão mais recente" src="https://shieldcn.dev/github/release/rodrgds/GuiaFinancas.svg?label=vers%C3%A3o&amp;variant=outline&amp;mode=light"></picture></a>
  <a href="https://github.com/rodrgds/GuiaFinancas/actions/workflows/livro.yml"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/github/ci/rodrgds/GuiaFinancas.svg?workflow=livro.yml&amp;branch=main&amp;label=livro&amp;variant=outline&amp;mode=dark"><img alt="Estado da compilação" src="https://shieldcn.dev/github/ci/rodrgds/GuiaFinancas.svg?workflow=livro.yml&amp;branch=main&amp;label=livro&amp;variant=outline&amp;mode=light"></picture></a>
  <a href="https://github.com/rodrgds/GuiaFinancas/releases"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/github/downloads/rodrgds/GuiaFinancas.svg?label=downloads&amp;variant=outline&amp;mode=dark"><img alt="Downloads" src="https://shieldcn.dev/github/downloads/rodrgds/GuiaFinancas.svg?label=downloads&amp;variant=outline&amp;mode=light"></picture></a>
  <a href="LICENSE"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/github/license/rodrgds/GuiaFinancas.svg?label=licen%C3%A7a&amp;variant=outline&amp;mode=dark"><img alt="Licença CC BY-SA 4.0" src="https://shieldcn.dev/github/license/rodrgds/GuiaFinancas.svg?label=licen%C3%A7a&amp;variant=outline&amp;mode=light"></picture></a>
</div>

<br>

<img src="assets/readme/paginas.webp" alt="Quatro páginas do livro: o que só funciona assim em Portugal, a fatura da luz explicada, o IRS Jovem e a abertura da primeira parte">

## O que está lá dentro

Quase todos os conselhos sobre dinheiro que vês na internet foram escritos para outro país. Este livro diz-te o que fazer em Portugal: em que site, em que menu, quanto tempo demora e quanto vale.

- **24 capítulos curtos**, quase todos de três páginas. Cada um funciona sozinho e acaba com uma lista do que podes fazer hoje.
- **47 dicas concretas**, 40 delas com o valor em euros. As 25 que valem mais estão no fim, por ordem.
- **"Só cá":** IRS Jovem, Certificados de Aforro, serviços mínimos bancários e outras coisas que lá fora não existem ou funcionam de outra maneira.
- **10 mensagens prontas** a copiar e enviar ao banco, aos recursos humanos ou à operadora.
- **Um calendário para 2027**, com o que tens de tratar em cada mês.
- **231 fontes**, a maior parte oficiais, com ligação direta.

| Parte | Capítulos |
| --- | --- |
| **I. Organizar** | Onde estás, orçamento, reserva, banco, contas da casa, crédito |
| **II. Ganhar** | Salário, IRS Jovem, recibos verdes, IRS, apoios do Estado |
| **III. Viver** | Arrendar ou comprar, crédito à habitação, carro, seguros, família |
| **IV. Investir** | Antes de investir, produtos, primeiro ETF, PPR, impostos, reforma |
| **V. Manter** | Burlas, o ano inteiro |

## Antes de seguires à letra

É informação geral, não é aconselhamento financeiro, fiscal ou jurídico, e não substitui um contabilista ou um advogado.

Esta edição foi revista em dezembro de 2026, com o Orçamento do Estado para 2027 aprovado mas ainda por publicar. O que depende dele está assinalado. Quando uma regra te custar dinheiro, confirma-a na fonte.

## Encontraste um erro?

[Abre um issue](https://github.com/rodrgds/GuiaFinancas/issues/new) com a página, o que está mal e a fonte oficial. Se preferires corrigir tu, os capítulos estão em [`book/chapters`](book/chapters) e o [guia de escrita](notas/guia-de-escrita.md) explica o tom e as regras.

## Compilar

O livro é feito em [Typst](https://typst.app). As letras já vêm no repositório.

```sh
typst compile --font-path assets/fonts --ignore-system-fonts main.typ
python3 notas/verifica.py   # verifica os capítulos
```

Com Nix, `nix build` faz o mesmo e `nix develop` traz as ferramentas.

Para lançar uma versão, acrescenta a secção dela ao [`NOVIDADES.md`](NOVIDADES.md) e envia a tag:

```sh
git tag v2.1.0 && git push origin v2.1.0
```

O GitHub Actions compila o PDF e publica-o na [página das releases](https://github.com/rodrgds/GuiaFinancas/releases).

## Licença

[CC BY-SA 4.0](LICENSE), Rodrigo Dias. Podes copiar, partilhar e adaptar, desde que digas de onde veio e mantenhas a mesma licença.

Ficam de fora as imagens de sites em `assets/ecras`, que são das respetivas entidades, e a letra Crimson, que tem a [licença dela](assets/fonts/crimson/OFL.txt). Os desenhos d'*A Paródia*, de Rafael e Manuel Gustavo Bordalo Pinheiro, são de 1900 e estão em domínio público.

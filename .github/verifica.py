"""Checks chapters against the writing guide: python3 .github/verifica.py 04-banco [more chapters]. No arguments means all of them."""
import glob, re, sys, os
os.chdir(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
keys = set(re.findall(r'^@\w+\{([^,\s]+)', open('book/references.bib').read(), re.M))
ids = 'inicio orcamento reserva banco contas credito salario irsjovem recibos irs apoios casa habitacao carro seguros familia antes produtos etf ppr impostos reforma burlas plano'.split()
bad = r'—|–|é importante|em suma|no mundo de hoje|jornada|navegar|crucial|fundamental|robusto|mergulh|desbloque|poderos|você|celular|usuári|NÃO CONFIRMADO|SECUNDÁRIA'
names = sys.argv[1:] or sorted(os.path.basename(f)[:-4] for f in glob.glob('book/chapters/[0-9]*.typ'))
total = 0
for n in names:
    s = open(f'book/chapters/{n}.typ').read(); out = []
    code = '\n'.join(l for l in s.split('\n') if not l.startswith(('#import', '//')))
    for i, l in enumerate(s.split('\n'), 1):
        for m in re.finditer(bad, l, re.I): out.append(f'{i}: palavra ou sinal proibido "{m[0]}"')
    for k in re.findall(r'(?<![\w.])@([a-zA-Z][\w-]*[\w])', code):
        if k not in keys: out.append(f'fonte que não existe: @{k}')
    for k in re.findall(r'#cap\("([^"]+)"', code):
        if k not in ids: out.append(f'id de capítulo que não existe: {k}')
    fig = f'book/figs/{n[:2]}.typ'
    if os.path.exists(fig):
        for f in re.findall(r'^#let ([a-z][\w-]*) =', open(fig).read(), re.M):
            if not re.search(rf'fig\.{re.escape(f)}(?![\w-])', code): out.append(f'figura por usar: fig.{f}')
    text = re.sub(r'#(?:import|chapter)[^\n]*', '', code); text = re.sub(r'@[\w-]+|#\w[\w.-]*|\b(?:vale|euros|demora|onde|nota|site|data|marcas|chaves|columns|align|total|flutua|recorte|caixa):|[\[\](){}*_=]', ' ', text)
    words = len(re.findall(r"[\wÀ-ÿ]+(?:[-’'][\wÀ-ÿ]+)*", text))
    if not 800 <= words <= 1250: out.append(f'{words} palavras ao todo (alvo 850 a 1200, contando figuras, tabelas e dicas)')
    for p in re.split(r'\n\s*\n', code):
        p = p.strip()
        if p.startswith(('#', '-', '+', '=', ')')): continue
        w = len(re.sub(r'@[\w-]+', '', p).split())
        if w > 66: out.append(f'parágrafo com {w} palavras: {p[:50]}...')
        for f in re.split(r'(?<=[.!?])\s+', re.sub(r'@[\w-]+', '', p)):
            if len(f.split()) > 32: out.append(f'frase com {len(f.split())} palavras: {f[:50]}...')
    for m in re.findall(r'#regra\[(.*?)\]\n', code + '\n', re.S):
        if len(m.split()) > 30: out.append(f'regra com {len(m.split())} palavras: {m[:40]}...')
    c = lambda x: len(re.findall(rf'#{x}\b', code))
    for x, lo, hi in (('regra', 2, 3), ('dica', 1, 4), ('soca', 1, 2), ('hoje', 1, 1), ('ficha', 1, 1), ('abertura', 1, 1), ('aviso', 0, 1), ('guiao', 0, 2)):
        if not lo <= c(x) <= hi: out.append(f'#{x}: {c(x)} (devia ser {lo} a {hi})')
    if '#folha' in code: out.append('as folhas para preencher saíram do livro')
    print(f'{n}: {words} palavras,', 'ok' if not out else f'{len(out)} a corrigir'); [print('  -', o) for o in out]; total += len(out)
sys.exit(1 if total else 0)

#import "../components.typ": *
#import "../figs/05.typ" as fig

#chapter([Como baixar], [as contas da casa], [numa tarde], part: "Parte I · Organizar", numero: 5, id: "contas", resumo: [Onde estão mil euros por ano na luz, na internet, nos telemóveis e nas tarifas sociais.])
#ficha(vale: [1 032 € por ano], demora: [uma tarde], onde: [ERSE, ANACOM e faturas])

#abertura("C")[ortar no café dá pouco e cansa depressa. Rever quatro contratos numa tarde de domingo dá mais de mil euros por ano e o trabalho só se faz uma vez.]

A Marta e o Rui, em Setúbal, juntaram as faturas de casa. O banco já ficara resolvido no #cap("banco"), onde desceram de 127,92 € para 8,49 € por ano. Faltavam a luz, a internet, os telemóveis e as idas para o trabalho.

== Uma tarde, mil euros

No fim da tarde, passaram de 2 489,59 € para 1 457,88 € por ano. São *1 031,71 €* poupados (85,98 € por mês), sem perderem luz, fibra, telemóveis nem transporte.

#figura(fig.tarde, flutua: top, nota: [Exemplo ilustrativo com preços de dezembro de 2026 e tarifas reguladas de 2027. 2 489,59 − 1 457,88 = 1 031,71 € por ano.])

A parte do passe está no #cap("carro"). Aqui tratamos da luz, das telecomunicações e das tarifas sociais.

== Lê a fatura da luz

Procura três números na última fatura: a *potência contratada* (em kVA, o que ligas ao mesmo tempo), o preço do *kWh* (a energia gasta) e a *opção horária* (simples ou bi-horária).

No continente, os primeiros 200 kWh por 30 dias pagam 6% de IVA, até 6,9 kVA @erse-iva-eletricidade. Famílias de cinco ou mais pessoas têm 300 kWh a 6%; o resto paga 23% @erse-iva-eletricidade.

#soca[O IVA de 6% nos primeiros 200 kWh e na tarifa de redes até 3,45 kVA é só cá. Quem mantém 4,6 kVA sem precisar paga duas vezes: pelo escalão e pelo imposto.]

#fig.fatura-luz

== Baixa a potência que não usas

A potência paga-se todos os dias, mesmo com a casa fechada. Vê o teu pico dos últimos doze meses em `balcaodigital.e-redes.pt`:

#caminho([E-REDES], [A Minha Instalação], [Potência Máxima])

Se o pico nunca passou de 3,45 kVA, pede ao comercializador para baixar. É grátis. Se ligas indução, forno e termoacumulador ao mesmo tempo, confirma o pico antes.

Em 2027, descer de 6,9 para 3,45 kVA baixa o custo anual de 167,01 € para 81,91 €, menos *85,10 €* @erse-diretiva-7-2026 @erse-iva-eletricidade. Só de 4,6 para 3,45 kVA poupas *34,05 €*, porque a *TAR* fixa (tarifa de acesso às redes) desce de 23% para 6% de IVA @erse-diretiva-7-2026 @erse-iva-eletricidade.

#figura(fig.potencia, flutua: top, nota: [Custo anual da potência nas tarifas reguladas de 2027, com IVA.])

#dica([Baixa a potência contratada], vale: [85 € por ano], euros: 85, demora: [5 min])[Confirma o pico na E-REDES e pede a descida ao comercializador. É grátis e de 6,9 para 3,45 kVA poupa 85,10 € em 2027.]

== Troca de fornecedor sem ficar às escuras

Mudar de empresa de luz é grátis e quase nunca tem fidelização. O contador e a rede ficam iguais: só muda quem manda a fatura. Compara as ofertas do continente no simulador da ERSE @erse-simulador.

#ecra("erse.jpg", site: "simuladorprecos.erse.pt", data: [23 de dezembro de 2026], marcas: ((16%, 79%), (61%, 79%)), chaves: ([Escolhe Eletricidade e mete potência e kWh da fatura.], [Com gás natural, simula junto e separado para comparar.]))

A Marta e o Rui gastam 300 kWh por mês (3 600 kWh por ano). Ao sair de 0,2040 €/kWh para 0,1740 €/kWh do regulado de 2027, desceram de 820,08 € para 699,48 €: menos *120,60 €* @erse-diretiva-7-2026.

Não escolhas *bi-horário* por hábito. Em 2027 (0,2064 € fora de vazio e 0,1181 € em vazio, face a 0,1740 € na simples), só ganha acima de *37%* em vazio @erse-diretiva-7-2026. Entre julho e dezembro de 2027, os horários mudam remotamente pelo contador inteligente @erse-periodos-horarios-2027.

#dica([Simula a luz uma vez por ano], vale: [121 € por ano], euros: 121, demora: [15 min])[Mete potência e kWh em simuladorprecos.erse.pt. Baixar três cêntimos em 3 600 kWh poupa 120,60 € por ano.]

#regra[Passa a fatura da luz na ERSE todos os janeiros e só usa bi-horário acima de 37% em vazio.]

== Internet e telemóveis: o fim dos 60 €

Foi daqui que veio a maior fatia. A *fidelização* (prazo mínimo do contrato) tem teto de 24 meses. A fatura mostra os meses em falta e o custo de sair antes @anacom-fidelizacoes.

Compara preços com IVA no *COM.escolha* da ANACOM @anacom-comescolha. Em dezembro de 2026, pacotes 4P tradicionais rondavam 40 a 60 € por mês (24 meses de fidelização). Com três meses:

- *Amigo:* fibra 1 Gbps perto de 15 €, móvel perto de 5 €.
- *DIGI:* fibra 500 Mbps a 7 € ou 1 Gbps a 10 €; móvel ilimitado a 4,50 € com net @digi-net-2026.
- *UZO e WOO:* fibra 1 Gbps perto de 15 €, móvel perto de 5 €.

Estes preços não chegam a todas as ruas. Confirma a cobertura com a tua morada antes de cancelares seja o que for.

#ecra("anacom.jpg", site: "anacom-consumidor.pt", data: [23 de dezembro de 2026], marcas: ((38%, 57%), (83%, 27%)), chaves: ([Compara só internet e móvel sem canais que não vês.], [Confirma se o pacote sai mais caro do que separado.]))

A Marta e o Rui pagavam 60 € (720 € por ano) fora de fidelização. Passaram para fibra 1 Gbps e dois móveis ilimitados por 19 € (228 € por ano): menos *492 €* por ano.

Ainda estás fidelizado? No segundo ano, ou em refidelização sem nova instalação, o teto legal da penalização são 30% das mensalidades em falta, ou menos se a fatura indicar valor inferior @anacom-fidelizacoes.

Pagas 55 €, faltam oito meses e mudas para 20 €? O teto é *132 €* (30% × 440 €), contra 280 € poupados nesses meses.

#conta([280 € − 132 € = +148 € líquidos antes do fim], caixa: true)

Também sais a 0 € por emigração, despedimento involuntário, incapacidade acima de 60 dias com perda de rendimento ou casa sem cobertura @anacom-fidelizacoes. A *portabilidade* (manter o número) é gratuita e demora até um dia útil: atrasos pagam 3 € por dia e cortes 23 € @anacom-portabilidade-2025.

#dica([Sai do pacote caro sem fidelização], vale: [492 € por ano], euros: 492, demora: [30 min])[Vê na fatura o fim da fidelização e o *CVP*, o código de 12 dígitos para levares o número. Passar de 60 € para 19 € em fibra e dois móveis poupa 492 € por ano.]

#guiao([Para a tua operadora])[Olá. A minha fidelização acabou e tenho oferta de fibra e dois móveis por 19 a 25 € com três meses de fidelização. Se não baixarem sem me prenderem dois anos, peço o formulário de cancelamento. Obrigado.]

#regra[Nunca aceites três euros de desconto ao telefone se a chamada te prender outros 24 meses.]

== Tarifa social e botija

Com rendimentos baixos, há quatro descontos, e três deles não caem sozinhos. Em 2027, o limite anual sobe de 6 272,64 € para *8 640 €* na luz, no gás natural e na água (mais 50% por elemento sem rendimento, até dez) @ar-oe-2027.

#tabela(
  columns: (1fr, auto),
  align: (left, right),
  nota: [Valores em vigor para 2027 @erse-tarifa-social-2026 @ar-oe-2027 @erse-botija-solidaria @anacom-tsi.],
  ([Apoio (2027)], [Benefício e limite]),
  ([Luz (automática)], [−33,8% · até 8 640 €]),
  ([Água (ver câmara)], [Tarifa social · até 8 640 €]),
  ([Botija solidária], [25 €/botija · máx. 12/ano]),
  ([Internet social], [6,15 €/mês · até 5 808 €]),
)

Na luz o desconto é automático se o contrato tiver o teu NIF @erse-tarifa-social-2026. Na água, confirma na câmara, porque a adesão municipal é voluntária @ersar-tarifa-social. A *Botija de Gás Solidária* pede-se na Junta de Freguesia com fatura com NIF @erse-botija-solidaria.

No supermercado, duas regras bastam: compara o *preço por quilo* na etiqueta e testa a marca própria, que já faz quase metade das vendas do grande retalho cá @dn-ine-marca-propria-2026.

#perguntas(
  ([Com a luz em nome do senhorio, recebo tarifa social?], [Não. O desconto automático exige o contrato no teu nome e NIF @erse-tarifa-social-2026.]),
)

#hoje(
  [Vê o pico de potência na E-REDES.],
  [Passa a fatura da luz na ERSE.],
  [Confirma a fidelização na fatura da net.],
  [Compara preços no COM.escolha da ANACOM.],
  [Verifica se tens direito a tarifa social.],
)

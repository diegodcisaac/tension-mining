---
name: tension-mining
description: >-
  Minera tensões humanas, comportamentais e culturais, de matéria-prima bruta:
  pesquisas, transcrições, avaliações, escuta de redes, dados de comportamento
  e relatórios de pesquisa aprofundada (deep research). Devolve um inventário
  ranqueado, com evidência anexada, peso e eixo candidato, no formato que a
  porta de entrada da skill four-points exige. Recebe também só um problema
  central e devolve um roteiro de prompts de pesquisa por tipo de evidência
  (modo desenho). Use quando o pedido for extrair, minerar, levantar ou mapear
  tensões; quando mencionar tensão comportamental, atrito, paradoxo de decisão
  ou distância entre discurso e prática; quando pedir prompts de pesquisa para
  alimentar tensões ou insight; quando a four-points recusar por falta de
  tensão documentada; ou quando houver pesquisa que precise virar insumo
  estratégico. Ative antes de rodar four-points sobre material que ainda tem
  cara de pesquisa.
license: MIT
metadata:
  author: Diego Isaac
  version: 0.2.0
---

# Tension Mining

## O que é

Skill de mineração com desenho de pesquisa acoplado. Opera em três modos:

- **Desenho:** problema central entra, roteiro de prompts de pesquisa aprofundada (deep research) sai.
- **Sondagem:** varredura curta, feita na própria conversa, para calibrar o roteiro e colher falas literais direto da fonte.
- **Mineração:** matéria-prima entra, inventário de tensões sai.

Ciclo completo: problema central → tension-mining (desenho, com sondagem opcional) → pesquisa aprofundada feita fora → tension-mining (mineração) → four-points. Quando a matéria já existe, entre direto na mineração.

Fronteira dura: esta skill para na tensão. O flip, o insight, o advantage e a strategy pertencem à `four-points`. Inventário que chega com o sinal já invertido roubou da skill seguinte o teste mais importante do método e vira invenção com aparência de mineração.

Tensão bem minerada constrange: quem vive a categoria reconhece na hora e preferia não reconhecer.

## Porta de entrada

Duas portas válidas:

**Porta 1, mineração:** material com voz humana ou rastro de comportamento. Serve transcrição, citação, avaliação de cliente, escuta de redes, dado de uso, funil, dados de navegação, etnografia, relatório de pesquisa aprofundada, relatório com dado primário.

**Porta 2, desenho:** problema central em uma frase, com dono e categoria nomeáveis. Problema frouxo produz roteiro frouxo, e roteiro frouxo devolve material genérico que só minera tensão genérica (antipadrão 1). Se o problema ainda mistura meta, sintoma e hipótese, rode `problem-framing` antes.

Reprova nas duas portas: meta comercial pura, posicionamento desejado, opinião interna sem fonte. Minerar sem matéria é inventar. Desenhar pesquisa sem problema é atirar no escuro.

Se existirem documentos das etapas anteriores do pacote (`01-problema.md`, da `problem-framing`, e `02-leitura-cultural.md`, da `trend-spotting`), leia antes de começar. O primeiro dá o problema central. O segundo é matéria-prima: as tensões culturais que ele traz entram como candidatas e passam pela mesma bateria.

## Modo desenho: do problema ao roteiro de pesquisa

Princípio: prompt de pesquisa se organiza por tipo de evidência, jamais por tema. Prompt temático ("quais as tensões culturais de X") devolve discurso, e discurso entra na tabela de peso como ornamental. Prompt por evidência devolve material que sustenta peso.

O roteiro contém 4 a 7 prompts, um por alvo:

1. **Rastro de decisão:** estudos com dado de escolha na categoria (percentuais de preferência com tamanho de amostra e fonte, cancelamento com motivo, conversão, troca de marca). É o prompt que destrava decisivas.
2. **Comportamento observado:** dados de uso e frequência, etnografias publicadas, relatórios setoriais com comportamento documentado.
3. **Voz literal:** falas de avaliações, fóruns, redes, reclamações. Instrução crítica no prompt: preservar citações na íntegra, com adversativas intactas. Síntese mata o "mas".
4. **Sinal cultural com ordem de aterrissagem:** mudanças de código, valor e status, sempre acompanhadas do pedido explícito de corroboração comportamental na categoria e no mercado.
5. **Silêncio de categoria:** auditoria do que os concorrentes dizem (promessas, campanhas, títulos), para localizar por contraste o que ninguém diz.
6. **Lastro:** ativos, posições, dados e fatos exclusivos da marca.
7. **Falsificação (obrigatório):** um prompt que procura evidência contra a tensão presumida no problema central. Ferramenta de pesquisa é servil ao enquadramento que recebe. Pesquisa desenhada só para confirmar devolve confirmação.

Anatomia de cada bloco de prompt:

```
Objetivo: [o que colher]
Evidência exigida: [tipo da tabela de peso]
Extração: [instruções derivadas dos dez movimentos: preservar "mas",
separar consideração de decisão, registrar gambiarras, marcar carga emocional]
Proveniência: fonte nomeada, ano, amostra ou método para todo número
Proibido: síntese sem fonte, tendência global sem dado local, parágrafo de opinião
```

Regra de mira: os prompts herdam do problema central o vocabulário (categoria, mercado, dono), nunca as tensões presumidas. Presumir a tensão no prompt fecha o circuito antes de a evidência abrir.

Exemplo de bloco (alvo: rastro de decisão) para o problema "correntistas mantêm o salário no banco e concentram a vida financeira em outra instituição":

```
Objetivo: mapear onde correntistas brasileiros com conta salário concentram
Pix, cartão e investimento, e o que documenta a escolha.
Evidência exigida: estudos com dado de escolha (percentuais de concentração,
motivos de troca, cancelamento), dos últimos três anos, mercado brasileiro.
Extração: separar consideração de decisão; registrar números literais com
amostra; listar motivos de troca na ordem de peso do estudo.
Proveniência: fonte nomeada, ano, método para cada número.
Proibido: média global sem recorte Brasil, afirmação sem fonte.
```

O prompt de falsificação correspondente procuraria evidência de que a concentração fora não muda a margem nem a escolha do banco principal.

## Modo sondagem

Quando houver ferramenta de busca disponível, rode uma varredura curta (5 a 10 buscas) antes de entregar o roteiro. Serve para três coisas: confirmar que o terreno tem minério, calibrar o vocabulário dos prompts com os termos reais da categoria, e colher falas literais direto da fonte (avaliações, reclamações, fóruns), onde a busca na conversa supera a pesquisa aprofundada, que sintetiza e mata a voz literal.

O que a sondagem jamais faz: entregar inventário final. Tensão colhida na sondagem entra marcada como pendente de ancoragem, com teto de qualificadora, e vira insumo do roteiro: o prompt de rastro de decisão sai mais afiado quando a sondagem já mostrou onde dói.

Divisão de trabalho entre as duas frentes: a busca na conversa é fraca em estudo e dado (o resumo do resultado perde amostra, método e ano) e razoável em fala literal. A pesquisa aprofundada é forte em estudo e dado e fraca em fala literal. O roteiro explora a primeira força; a sondagem, a segunda.

Sem ferramenta de busca, pule a sondagem e diga que pulou.

## Anatomia de uma tensão

Duas forças verdadeiras puxando a mesma pessoa em direções opostas, com o atrito documentado. Componentes obrigatórios:

- **Dono:** quem sente. Consumidor, decisor, parte interessada específica. Marca e cliente pagante reprovam como dono.
- **Forças:** as duas, nomeáveis. Uma força sozinha é constatação.
- **Atrito:** as forças cobram custo ao mesmo tempo. Satisfazer uma custa algo na outra.
- **Evidência:** fonte e trecho ou dado específico onde o atrito aparece.
- **Eixo candidato:** o elemento central da tensão, dizível em uma palavra humana.

Falsa tensão: duas verdades que coexistem sem custo ("valorizam preço e valorizam qualidade"). Se ambas se satisfazem ao mesmo tempo sem perda, há coexistência, e coexistência não sustenta flip.

## Duas famílias, duas lentes

### Família comportamental

O atrito mora no que a pessoa faz. Subtipos:

- **Diz/faz:** declaração numa direção, comportamento na outra
- **Considera/decide:** o atributo filtra opções sem escolher a vencedora
- **Ritual/preferência:** o hábito contradiz o gosto declarado
- **Gambiarra:** a pessoa dobra a categoria para resolver o que a categoria ignora

Evidência natural: comportamento observado, transação, rastro de decisão. É a família com caminho direto para peso decisivo.

### Família cultural

O atrito mora no que o mundo valoriza. Subtipos:

- **Aspiração/prática:** o valor coletivo declarado contra o praticado
- **Código de status em inversão:** o que era prestígio virando constrangimento, ou o inverso
- **Autoridade em migração:** de quem se aceita a palavra mudando de endereço
- **Hierarquia invisível:** quem decide está longe de quem produz, quem aparece está longe de quem sustenta
- **Ansiedade temporal:** o desconforto entre o que era e o que está virando

Evidência natural: discurso social, símbolo, mídia, movimento. Vale a **regra da aterrissagem** (abaixo).

### Lentes auxiliares

- **Categoria:** promessa coletiva do mercado contra entrega. Vira tensão minerável quando enunciada do ponto de vista de quem sofre a promessa vazia ("todos dizem, ninguém opera").
- **Empresa:** o que a organização declara contra o que opera. Raramente vira Problem. Rende **lastro**: ativos, dados e fatos exclusivos que alimentam o Advantage no passo 3 da `four-points`. Registre em seção própria da entrega, fora do inventário de tensões.

## Regra da aterrissagem

Tensão cultural viaja de fora para dentro da categoria. Para sustentar peso decisivo, exige aterrissagem comportamental: dado mostrando a tensão movendo escolha nesta categoria, neste mercado. Sem aterrissagem, entra como qualificadora e o inventário registra, em linha anexa, qual dado a destravaria. Tensão cultural de relatório de tendências sem corroboração primária tem cara de posicionamento e comportamento de ornamento.

## Dez movimentos de mineração

Aplique todos sobre a matéria. Cada movimento é uma pergunta de varredura. No modo desenho, os movimentos viram instruções de extração dentro dos prompts.

1. **Caça ao "mas".** Varra citações literais por adversativas (mas, só que, apesar de, mesmo assim). A oração anterior carrega o discurso; a posterior carrega a tensão. Rende diz/faz.
2. **Diz contra faz.** Cruze declaração e comportamento na mesma fonte ou entre fontes (a pesquisa afirma X, os dados de uso mostram Y). O atrito mora na distância entre as duas.
3. **Considera contra decide.** No funil, separe o que filtra opções do que escolhe a vencedora. Atributo com alta consideração e baixa decisão é qualificador fantasiado de decisivo. É o motor do peso.
4. **Gambiarra.** Procure usos fora do manual, adaptações, combinações improvisadas de produtos. Toda gambiarra documenta uma tensão que a categoria ignora, e o dono já pagou custo para resolvê-la: sinal de peso alto.
5. **Frequência contra intensidade.** O tema mais citado raramente é o que decide. Separe volume de carga emocional (história pessoal longa, palavrão, caixa alta, repetição obsessiva). Intensidade aponta tensão; frequência aponta pauta.
6. **Vergonha e performance.** O que a pessoa esconde, exibe ou pede desculpa por fazer ("sei que é bobagem, mas..."). Vergonha marca tensão de identidade diante da categoria.
7. **Silêncio de categoria.** Liste o que todo concorrente diz e pergunte o que ninguém diz. O silêncio coletivo cobre um custo que o mercado inteiro empurra para o consumidor.
8. **Extremos.** Quem usa muito e quem rejeita articulam o que o meio da curva sente sem verbalizar. Leia os dois polos antes da média.
9. **Marcadores temporais.** "Antigamente", "hoje em dia", "daqui a pouco" sinalizam código em transição. Nostalgia e ansiedade são as duas faces da tensão cultural.
10. **Preço da conformidade.** Pergunte o que a pessoa sacrifica para caber na norma da categoria: tempo, autoria, identidade, dinheiro invisível. Norma cara e silenciosa é tensão madura.

## Hierarquia de evidência e peso

O peso da tensão é o peso da melhor evidência anexada, nunca da retórica.

| Tipo de evidência | Exemplos | Peso máximo que sustenta |
|---|---|---|
| Rastro de decisão | transação, escolha de A sobre B documentada, cancelamento com motivo, conversão de funil, troca registrada | decisiva |
| Comportamento observado sem vínculo com escolha | frequência de uso, etnografia, dados de navegação | qualificadora; sobe a decisiva quando ligado a uma escolha |
| Citação literal | entrevista, escuta de redes, avaliação | qualificadora (teto) |
| Percepção declarada | pesquisa de atitude, comentário de pesquisa de satisfação | qualificadora (teto) |
| Discurso de mercado | relatório de tendências, imprensa de negócio, palestra | ornamental até corroboração primária |

**Regra do teto** (a mesma da `four-points`): tensão sem dado de decisão anexado entra como qualificadora no máximo, por mais forte que soe. A **regra da aterrissagem** se aplica por cima para as culturais. Toda tensão sob teto sai com a linha "dado que destrava: [tipo de evidência específico]", transformando o limite em pauta de pesquisa.

**Regra de segunda mão:** material que cita evidência primária (relatório de pesquisa aprofundada, artigo citando estudo) herda o peso da evidência citada, sob condição de fonte nomeada e verificável. Número sem fonte nomeada cai para qualificadora. Afirmação sem número nem fonte cai para discurso de mercado. Antes de aprovar qualquer decisiva vinda de relatório de IA, verifique a âncora: ferramentas de pesquisa fabricam e distorcem citações, e uma decisiva falsa contamina o posicionamento inteiro.

## Eixo candidato e prontidão de flip

Nomeie o eixo de cada tensão em uma palavra do vocabulário humano: medo, autoria, lugar, tempo, status, força, casa, gente. Palavra de negócio reprova (participação, lembrança de marca, conversão, engajamento).

Depois rode a prontidão de flip: o eixo tem inversão disponível por um dos três mecanismos da `four-points` (repetição, antonímia, palavras do mesmo campo)? Registre o mecanismo provável, sem escrever o insight.

Dois sinais de defeito:

- Eixo que exige duas palavras indica tensão dupla. Separe em duas candidatas.
- Eixo sem inversão disponível indica constatação: fato verdadeiro sem atrito reversível. Rebaixe ou descarte.

## Processo

**Passo 0, roteamento.** Problema sem matéria entra no modo desenho, com sondagem opcional. Matéria pronta entra na mineração. Relatórios voltando do roteiro entram na mineração com verificação de âncora nas decisivas. Rode a porta correspondente.

**Passo 1, varredura.** Aplique os dez movimentos, colhendo candidatas brutas com âncora de fonte (documento, página, minuto, autor).

**Passo 2, articulação.** Reescreva cada candidata em frase curta e aforística, com dono nomeado. Uma frase. Se precisar de duas, há duas tensões.

**Passo 3, ancoragem e peso.** Anexe a evidência com trecho ou dado literal e classifique pela tabela, aplicando teto, aterrissagem e regra de segunda mão.

**Passo 4, eixo.** Nomeie o eixo e rode a prontidão de flip.

**Passo 5, fusão.** Mesmo eixo e mesmo dono é a mesma tensão. Funda as candidatas e some as evidências: a fusão fortalece o peso. É a mesma regra de fusão da `four-points`, um passo antes.

**Passo 6, entrega.** Inventário ranqueado, colheita de lastro, descartes, passagem para a etapa seguinte.

## Bateria de seis testes (por tensão)

1. **Dono:** quem sente está nomeado e é pessoa diante da categoria?
2. **Atrito:** as duas forças cobram custo ao mesmo tempo? Coexistência pacífica reprova.
3. **Âncora:** a evidência aponta fonte e trecho ou dado específicos? "A pesquisa mostra" sem trecho reprova.
4. **Eixo:** uma palavra humana, com inversão disponível e mecanismo provável registrado?
5. **Peso:** a classificação respeita a tabela, o teto, a aterrissagem e a segunda mão?
6. **Categoria:** a evidência mostra a tensão tocando a decisão desta categoria? Tensão que só existe no mundo em geral fica pendente de aterrissagem.

Falha em 1, 2 ou 4: reescreva ou separe. Falha em 3: volte à matéria atrás de âncora. Sem âncora, descarte. Falha em 5 ou 6: rebaixe o peso e registre o dado que destrava. Jamais promova.

## Contrato de entrega

Nunca invente dado, fala ou fonte. Lacuna fica escrita como lacuna.

**Entregável do modo desenho:** documento em markdown com o problema central no topo, 4 a 7 blocos de prompt prontos para colar na ferramenta de pesquisa (incluindo o de falsificação), e o que a sondagem colheu, marcado como pendente de ancoragem.

**Entregável da mineração:** documento em markdown. Arquivo padrão do pacote: `03-tensoes.md` na pasta do projeto. Por tensão aprovada:

```
### T[n]. [frase aforística]
- Dono: [quem sente]
- Família: [comportamental | cultural] ([subtipo])
- Evidência: [tipo] · [fonte] · [trecho ou dado literal]
- Peso: [decisiva | qualificadora | qualificadora por teto (dado que destrava: ...)]
- Eixo candidato: [palavra] · mecanismo provável: [repetição | antonímia | palavras do mesmo campo]
- Origem: [movimento de mineração]
```

Seções obrigatórias:

- **Inventário ranqueado:** decisivas primeiro, depois qualificadoras.
- **Colheita de lastro:** ativos, dados e fatos exclusivos da marca achados de passagem. Insumo direto do passo 3 da `four-points`.
- **Descartes com motivo:** falsa tensão, evidência sem âncora, eixo de negócio, genérica de categoria, cultural sem aterrissagem abaixo do aproveitável. Descartar é entregar: informa em quais territórios parar de escavar.
- **Passagem:** uma linha. "Matéria pronta para four-points: X candidatas a posicionamento, Y a credencial."

**Regra contra a cota:** uma decisiva ancorada vale mais que oito qualificadoras. Inflar inventário é ruído com aparência de fartura.

## Antipadrões

1. **Genérica de categoria.** "As pessoas querem praticidade sem abrir mão de qualidade." Verdadeira para qualquer categoria, dona de ninguém, decide nada. Reprova nos testes 1 e 6.
2. **Cultural importada.** Tensão de relatório de tendências global colada na categoria sem aterrissagem. Sedutora em reunião, vazia na decisão. Peso real: qualificadora pendente, com o dado que destrava nomeado.
3. **Meta fantasiada.** "A marca luta para se diferenciar num mercado saturado." Problema de negócio vestido de tensão. O dono é a marca, e marca reprova como dono.
4. **Falsa tensão.** Duas verdades sem custo simultâneo. Reprova no teste 2 e costuma nascer de leitura apressada de pesquisa.
5. **Flip antecipado.** A frase da tensão já chega com sinal positivo, soando como ângulo ou solução. Violação de fronteira: rouba da `four-points` o teste do flip. Sinal de alerta: tensão que anima em vez de constranger.
6. **Prompt confirmatório.** O roteiro pede "pesquise a tensão entre X e Y". A ferramenta devolve a tensão pedida, com fontes que a lisonjeiam. O prompt caça tipo de evidência e padrão de atrito. A tensão é conclusão da mineração, jamais premissa da pesquisa.

## Exemplo compacto (mineração)

Banco, números e falas abaixo são inventados, só para mostrar a forma.

**Matéria-prima** (banco de varejo, trechos):

- (a) Entrevista: "meu salário cai lá, mas minha vida financeira acontece no aplicativo do outro"
- (b) Estudo: 64% dos correntistas com conta salário concentram Pix e cartão em outra instituição
- (c) Relatório de tendências global: "consumidores desejam relações bancárias mais humanas"
- (d) Avaliação do aplicativo: "fui à agência uma vez este ano, para cancelar um seguro que não pedi"
- (e) Fato institucional: o banco processa a folha de pagamento de 40% das empresas da região

**Saída:**

### T1. O salário mora num banco e a vida financeira mora em outro.
- Dono: correntista assalariado com conta salário
- Família: comportamental (considera/decide)
- Evidência: rastro de decisão · estudo (b) · 64% concentram Pix e cartão fora, mais citação (a)
- Peso: decisiva
- Eixo candidato: casa · mecanismo provável: palavras do mesmo campo (morar, endereço, mudança)
- Origem: caça ao "mas" + diz contra faz

### T2. Todo mundo pede banco com gente e resolve a vida sem gente.
- Dono: correntista digital
- Família: cultural (aspiração/prática)
- Evidência: discurso de mercado (c) + citação isolada (d)
- Peso: qualificadora por teto · dado que destrava: escolha documentada de canal humano em decisão de alto valor
- Eixo candidato: gente · mecanismo provável: repetição
- Origem: diz contra faz + frequência contra intensidade

**Descarte:** "clientes reclamam de tarifas". Volume alto, intensidade baixa, presente em qualquer banco, sem dono específico, eixo sem inversão. Genérica de categoria.

**Colheita de lastro:** folha de pagamento de 40% das empresas da região (e). O banco já é o endereço de entrada do salário.

**Passagem:** matéria pronta para four-points: 1 candidata a posicionamento (T1), 1 a credencial (T2).

Repare que o eixo "casa" de T1 deixa um flip evidente ao alcance. Ele fica deliberadamente por escrever: escrever o insight aqui destruiria a divisão de trabalho que dá rigor às duas skills.

## Trabalhando com as outras skills do pacote

Esta skill funciona sozinha, desde que receba matéria-prima ou um problema central. Com o pacote completo:

`problem-framing` (`01-problema.md`) → `trend-spotting` (`02-leitura-cultural.md`, quando o trabalho pede leitura de cultura e tendências) → `tension-mining` (`03-tensoes.md`) → `four-points` (`04-four-points.md`)

- `problem-framing` define e fecha o problema. Esta skill desenha a pesquisa e extrai as tensões. Problema mal definido roda `problem-framing` antes da porta 2.
- `trend-spotting` lê a categoria e a cultura de fora para dentro e rende candidatas culturais. Elas chegam aqui muitas vezes sem aterrissagem: trate pela regra. Relatórios de pesquisa aprofundada, estudos de público e leituras de território também são matéria-prima válida.
- Pesquisa organizada por dimensões (empresa, cliente, concorrência, cultura) e mineração se completam: a primeira arruma o material por gaveta, a segunda atravessa as gavetas atrás de atrito. Rodar a varredura sobre uma pesquisa assim, já pronta, é uso legítimo.
- `four-points` consome o inventário. Tudo o que vem depois da tensão pertence a ela.

Sugira o próximo passo com uma frase de justificativa. Não invoque.

## Referências

- `exemplos/quintal-03-tensoes.md`: exemplo completo de saída da mineração, com marca fictícia

## Créditos

Os três modos, a regra da aterrissagem, os dez movimentos, a hierarquia de evidência, a regra de segunda mão, a prontidão de flip e a bateria de seis testes são formulação desta skill. O vocabulário de chegada (Problem, Insight, Advantage, Strategy) é do framework Four Points, de **Mark Pollard**: [markpollard.net](https://www.markpollard.net). Os pesos (decisiva, qualificadora, ornamental), a regra do teto e os três mecanismos de flip são os mesmos da skill `four-points` deste pacote, e não do autor do framework.

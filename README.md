![tension-mining](assets/banner.png)

# Tension Mining

**Da pilha de pesquisa às tensões que decidem escolha, cada uma com a evidência e o peso à vista.**

Uma skill para agentes de IA (Claude Code, Claude e outros compatíveis com o formato [Agent Skills](https://agentskills.io)), feita para quem trabalha com estratégia e planejamento de comunicação. Em português.

Uma skill é uma pasta de instruções que o agente lê quando o assunto pede, e que ensina a ele um método de trabalho.

[English version](README.en.md)

## O que esta skill faz

Pesquisa costuma terminar em lista de achados. Esta skill lê o material à procura de tensão: duas forças verdadeiras puxando a mesma pessoa em direções opostas. Os modos de uso:

- **Mineração:** você entrega transcrições, avaliações, dados de comportamento ou relatórios, e recebe um inventário de tensões em ordem de peso. Cada tensão sai com quem a sente, a evidência, o peso e o eixo, que é a palavra central da tensão.
- **Desenho:** você entrega só o problema, e recebe um roteiro de quatro a sete prompts de pesquisa, organizados por tipo de evidência, com um prompt obrigatório que procura evidência contra a sua hipótese.
- **Sondagem:** quando o agente tem ferramenta de busca, ele faz uma varredura curta, que ajusta o roteiro e recolhe falas literais.

O peso de cada tensão é o peso da melhor evidência anexada. A tensão decisiva tem um dado que mostra a pessoa escolhendo. A que não tem esse dado fica como qualificadora, o nível abaixo, por mais bonita que soe. A skill para na tensão: ela não escreve o insight.

Leia a skill inteira em [`skills/tension-mining/SKILL.md`](skills/tension-mining/SKILL.md).

## Veja funcionando

O inventário de tensões da **Quintal**, uma assinatura fictícia de refeições congeladas: uma tensão decisiva, duas qualificadoras, quatro descartes com motivo e a pauta de pesquisa que falta para dar peso às outras.

[Abrir o exemplo](skills/tension-mining/exemplos/quintal-03-tensoes.md)

A Quintal não existe. Todos os números, falas e concorrentes do caso foram inventados.

## Instalação

### Claude Code

```
/plugin marketplace add diegodcisaac/tension-mining
/plugin install tension-mining@tension-mining
```

### Qualquer agente compatível, com `npx skills`

```bash
npx skills add diegodcisaac/tension-mining
```

### Manual

```bash
git clone https://github.com/diegodcisaac/tension-mining.git
cp -R tension-mining/skills/tension-mining ~/.claude/skills/
```

No aplicativo Claude, compacte a pasta `skills/tension-mining` em um arquivo `.zip` (a pasta inteira, e não só os arquivos de dentro) e envie como skill personalizada. O caminho do menu muda conforme a versão: veja a [ajuda oficial](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

## Como usar

Fale normalmente. A skill entra quando o assunto pede:

- "Minere as tensões destas entrevistas e destes dados."
- "Só tenho o problema. Que pesquisa eu preciso pedir?"
- "Este relatório de pesquisa sustenta alguma tensão decisiva?"

## O que esta skill não faz

- **Não inventa evidência.** Sem matéria-prima, não minera. Lacuna fica escrita como lacuna.
- **Não escreve insight.** O inventário aponta o eixo e para. Escrever o insight é trabalho da etapa seguinte.
- **Não enche a lista.** Uma tensão decisiva bem ancorada vale mais que oito frágeis.

## Faz parte de um pacote

Esta skill é uma das quatro do pacote [Estratégia Skills](https://github.com/diegodcisaac/estrategia-skills), que vai do briefing ao insight: `problem-framing`, `trend-spotting`, `tension-mining` e `four-points`. Ela funciona sozinha. Com o pacote, cada skill lê o documento da anterior.

Se você instalar o pacote, não precisa deste repositório: a skill já vem nele, igual.

Este repositório é uma cópia gerada a partir do pacote. Correções e sugestões entram por lá: [abra uma issue no pacote](https://github.com/diegodcisaac/estrategia-skills/issues).

## Créditos

A lista do que é de cada autor e do que é formulação própria está em [CREDITOS.md](CREDITOS.md).

## Autor

Feito por [Diego Isaac](https://github.com/diegodcisaac), estrategista de comunicação.

## Licença

[MIT](LICENSE). Use, adapte e distribua, mantendo o aviso de autoria.

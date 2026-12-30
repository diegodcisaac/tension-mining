<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-pt-dark.jpg">
  <img src="assets/banner-pt.jpg" alt="Banner. À esquerda, o nome Tension Mining e a frase: A IA analisa a pesquisa e identifica as tensões do público, com a evidência de cada uma. À direita, a ursa Chocolat em cena">
</picture>

# Tension Mining

**Identifique em avaliações, entrevistas e comentários o que os clientes querem, o que os impede e a evidência de cada tensão.**

[English version](README.en.md)

**Tensão** é a presença de duas verdades que puxam a mesma pessoa para lados opostos. Um cliente quer passar a tarde no café e se sente em dívida por ocupar a mesa.

Os clientes raramente declaram a tensão de forma direta. Ela aparece em um "mas", em um pedido de desculpas ou em uma solução improvisada. Esta skill, um pacote de instruções para agentes de IA, lê o material completo em busca desses sinais, apresenta a evidência e indica o que poderia contestá-la. A interpretação final é sua.

## Exemplo

A dona de um café reuniu 42 avaliações para entender quem passa a tarde com um único café. O caso é fictício.

> "Melhor lugar para trabalhar, mas fico sem graça de ocupar mesa só com um café."
>
> "Pedi um segundo que nem queria, para poder ficar."

Ela supunha que fosse folga. As avaliações revelaram vergonha. Leia a [análise completa](skills/tension-mining/exemplos/cafe-avaliacoes.md).

## Entregas

![Chocolat encontra um cartão vermelho no meio de muitos cartões brancos](assets/chocolat-cena.jpg)

1. A tensão mais recorrente, em uma frase, e quem a vive.
2. A evidência: a fala ou o número.
3. O que pode contestar a leitura.
4. O que o material não mostra.
5. Um próximo passo.

Em trabalhos para clientes ou equipes, peça o documento completo. O [exemplo da Quintal](skills/tension-mining/exemplos/quintal-03-tensoes.md), uma marca fictícia, mostra o formato.

## Como usar

Reúna o material e adapte um destes pedidos:

- "Tenho estas avaliações de clientes. O que elas dizem?"
- "Fiz estas entrevistas e não sei o que tirar delas. Me ajuda?"
- "Ainda não tenho pesquisa nenhuma. O que eu preciso perguntar, e para quem?"

Antes de enviar o material, remova nomes, telefones e qualquer dado que identifique alguém.

## Limites

- **Falas e números vêm somente do material.** A skill registra o que falta.
- **Uma frase isolada comprova que a tensão existe para alguém.** O peso dela na escolha depende do comportamento observado.
- **A análise termina na experiência do cliente.** A campanha é uma etapa posterior.

## Instalação

### No aplicativo Claude, sem terminal

1. Nesta página, clique em **Code** e em **Download ZIP**. Descompacte o arquivo.
2. Abra a pasta `skills` e compacte a pasta `tension-mining`, que está dentro dela.
3. No Claude, abra **Plugins**, clique em **Add** e em **Upload plugin** e envie o arquivo compactado. Se o menu exibir **Customize**, acesse Skills, clique em **+**, em **Create skill** e em **Upload a skill**.
4. Inicie uma conversa, envie o material e faça a pergunta.

A execução de código precisa estar ativada nas configurações. Se o menu for diferente, consulte a [ajuda oficial](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### No Claude Code

```
/plugin marketplace add diegodcisaac/tension-mining
/plugin install tension-mining@tension-mining
```

### Em outros agentes, com terminal

```bash
npx skills add diegodcisaac/tension-mining -g
```

Requer [Node.js](https://nodejs.org) 22.20 ou superior. A opção `-g` instala a skill para todos os projetos.

## Pacote Estratégia Skills

Esta skill também integra o [Estratégia Skills](https://github.com/diegodcisaac/estrategia-skills), com outras três que conduzem do problema à estratégia. Quem instala o pacote não precisa deste repositório.

Este repositório é uma cópia. Envie correções e sugestões [pelo pacote](https://github.com/diegodcisaac/estrategia-skills/issues).

## Créditos

O método é próprio e prepara material para o Four Points, de Mark Pollard. Os detalhes estão em [CREDITOS.md](CREDITOS.md).

## Autor

<img src="assets/chocolat.png" align="right" width="120" alt="Chocolat, uma ursa marrom com uma pequena flor branca junto à orelha">

[Diego Isaac](https://diegoisaac.com.br) é estrategista de marcas e desenvolve skills de IA para estratégia, marca e comunicação. A Chocolat, sua assistente pessoal de IA, colaborou no projeto. O conto [A ursa que sabia o norte e quis saber o destino](https://diegoisaac.com.br/chocolat.html) imagina como essa parceria começou.

## Licença

[MIT](LICENSE).

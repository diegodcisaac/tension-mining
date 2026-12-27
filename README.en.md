<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-en-dark.jpg">
  <img src="assets/banner-en.jpg" alt="Banner. On the left, the name Tension Mining and the line: Your AI reads all the research and shows what people want and what holds them back. On the right, Chocolat the bear at work">
</picture>

# Tension Mining

**Got customer reviews, interviews or comments? Read them with your AI and find out what people want and what holds them back.**

[Versão em português](README.md)

> **Language note.** The skill and its examples are written in Brazilian Portuguese.

## What it does

![Chocolat finds one red card among many white ones](assets/chocolat-cena.jpg)

The AI reads all the material looking for tensions: something a customer wants and something that holds them back. It shows the proof, says what could disprove it and points out what the material does not show. You decide what makes sense.

If you have no material yet, it plans the research and writes requests you can paste into a research tool or use in conversations with customers.

See [a short invented case](skills/tension-mining/exemplos/cafe-avaliacoes.md) (in Portuguese) or read [the skill](skills/tension-mining/SKILL.md). Remove names and personal details before sending your material.

## Installation

In Claude Code:

```
/plugin marketplace add diegodcisaac/tension-mining
/plugin install tension-mining@tension-mining
```

In other agents, with [Node.js](https://nodejs.org) 22.20 or newer:

```bash
npx skills add diegodcisaac/tension-mining -g
```

In the Claude app, compress the `skills/tension-mining` folder and upload it. See the [official help](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

## Part of a package

This skill also comes with [Estratégia Skills](https://github.com/diegodcisaac/estrategia-skills). Please open issues and suggestions there, since this repository is a copy.

## Credits and license

The method is original and prepares material for Four Points, by Mark Pollard. Details in [CREDITOS.md](CREDITOS.md) (in Portuguese). Made by [Diego Isaac](https://diegoisaac.com.br), a brand strategist exploring AI, with the help of Chocolat, the personal AI assistant you see in the pictures. [MIT](LICENSE).

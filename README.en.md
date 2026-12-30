<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-en-dark.jpg">
  <img src="assets/banner-en.jpg" alt="Banner. On the left, the name Tension Mining and the line: The AI analyzes the research and identifies the audience’s tensions, with the evidence for each one. On the right, Chocolat the bear at work">
</picture>

# Tension Mining

**Identify in reviews, interviews and comments what customers want, what stops them and the evidence for each tension.**

[Versão em português](README.md)

> **Language note.** The skill and its examples are written in Brazilian Portuguese.

A **tension** is the presence of two truths that pull the same person in opposite directions. A customer wants to spend the afternoon at the café and feels indebted for occupying the table.

Customers rarely state a tension directly. It appears in a "but", in an apology or in an improvised solution. This skill, a package of instructions for AI agents, reads the complete material in search of these signs, presents the evidence and indicates what could challenge it. The final interpretation is yours.

## Example

The owner of a café gathered 42 reviews to understand people who spend the afternoon with a single coffee. The case is fictional.

> "Best place to work, but I feel awkward taking up a table with just one coffee."
>
> "I ordered a second one I didn't even want, so I could stay."

She assumed they were taking advantage. The reviews revealed embarrassment. Read the [full analysis](skills/tension-mining/exemplos/cafe-avaliacoes.md) (in Portuguese).

## Deliverables

![Chocolat finds one red card among many white ones](assets/chocolat-cena.jpg)

1. The most recurrent tension, in one sentence, and who experiences it.
2. The evidence: the quote or the number.
3. What could challenge the reading.
4. What the material does not show.
5. A next step.

For client or team work, ask for the full document. The [Quintal example](skills/tension-mining/exemplos/quintal-03-tensoes.md) (in Portuguese), about a fictional brand, shows the format.

## How to use it

Gather the material and adapt one of these requests:

- "I have these customer reviews. What do they say?"
- "I did these interviews and don't know what to take from them. Can you help?"
- "I don't have any research yet. What do I need to ask, and whom?"

Before you send the material, remove names, phone numbers and any data that identifies someone.

## Limits

- **Quotes and numbers come only from the material.** The skill records what is missing.
- **A single sentence proves that the tension exists for someone.** Its weight in the choice depends on observed behavior.
- **The analysis ends with the customer's experience.** The campaign is a later stage.

## Installation

### In the Claude app, without a terminal

1. On the [main page of the repository](https://github.com/diegodcisaac/tension-mining), click **Code**, then **Download ZIP**. Unzip the file.
2. Open the `skills` folder and compress the `tension-mining` folder inside it.
3. In Claude, open **Plugins**, click **Add**, then **Upload plugin**, and send the compressed file. If the menu shows **Customize**, go to Skills, click **+**, then **Create skill** and **Upload a skill**.
4. Start a conversation, send the material and ask your question.

Code execution must be enabled in the settings. If the menu differs, see the [official help](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### In Claude Code

```
/plugin marketplace add diegodcisaac/tension-mining
/plugin install tension-mining@tension-mining
```

### In other agents, with a terminal

```bash
npx skills add diegodcisaac/tension-mining -g
```

Requires [Node.js](https://nodejs.org) 22.20 or later. The `-g` option installs the skill for all projects.

## The Estratégia Skills package

This skill is also part of [Estratégia Skills](https://github.com/diegodcisaac/estrategia-skills), with three others that lead from the problem to the strategy. If you install the package, you do not need this repository.

This repository is a copy. Send corrections and suggestions [through the package](https://github.com/diegodcisaac/estrategia-skills/issues).

## Credits

The method is original and prepares material for Four Points, by Mark Pollard. Details are in [CREDITOS.md](CREDITOS.md) (in Portuguese).

## Author

<img src="assets/chocolat.png" align="right" width="120" alt="Chocolat, a brown bear with a small white flower by her ear">

[Diego Isaac](https://diegoisaac.com.br) is a brand strategist who develops AI skills for strategy, branding and communication. Chocolat, the author's personal AI assistant, collaborated on the project. The tale [A ursa que sabia o norte e quis saber o destino](https://diegoisaac.com.br/chocolat.html), in Portuguese, imagines how that partnership began.

## License

[MIT](LICENSE).

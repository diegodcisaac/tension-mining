# Tension Mining

**From a pile of research to the tensions that decide choices, each with its evidence and weight in plain sight.**

A skill for AI agents (Claude Code, Claude, and others that support the [Agent Skills](https://agentskills.io) format), made for communication strategists and planners.

A skill is a folder of instructions that the agent reads when the subject calls for it, and that teaches it a working method.

[Versão em português](README.md)

> **Language note.** The skill is written in Brazilian Portuguese, and so are its outputs by default. The agent will follow it in any language, but the instructions and the example are in Portuguese.

## What it does

Research usually ends as a list of findings. This skill reads the material looking for tension: two true forces pulling the same person in opposite directions. It mines tensions from raw material (transcripts, reviews, behavioral data, reports) into an inventory ordered by weight, with who feels each tension, the evidence, the weight and the axis (the core word of the tension); or, given only a problem, it designs four to seven research prompts organized by type of evidence, including a mandatory one that looks for evidence against your hypothesis. It stops at the tension and does not write the insight.

Read the full skill in [`skills/tension-mining/SKILL.md`](skills/tension-mining/SKILL.md), and a complete output for a fictional brand in [the example](skills/tension-mining/exemplos/quintal-03-tensoes.md).

## Installation

Claude Code:

```
/plugin marketplace add diegodcisaac/tension-mining
/plugin install tension-mining@tension-mining
```

Any compatible agent:

```bash
npx skills add diegodcisaac/tension-mining
```

## Part of a package

This skill is one of the four in [Estratégia Skills](https://github.com/diegodcisaac/estrategia-skills), which goes from brief to insight. It works on its own. If you install the package, you do not need this repository. This repository is a copy generated from the package, and fixes come in through [the package's issues](https://github.com/diegodcisaac/estrategia-skills/issues).

## Credits and license

Credits are in [CREDITOS.md](CREDITOS.md) (in Portuguese). Made by [Diego Isaac](https://github.com/diegodcisaac). [MIT](LICENSE).

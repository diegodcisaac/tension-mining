<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-pt-dark.jpg">
  <img src="assets/banner-pt.jpg" alt="Banner. À esquerda, o nome Tension Mining e a frase: A IA lê a pesquisa inteira e mostra o que as pessoas querem e o que as segura. À direita, a ursa Chocolat em cena">
</picture>

# Tension Mining

**Tem avaliações, entrevistas ou comentários de clientes? Leia tudo com a IA e descubra o que eles querem e o que os segura.**

[English version](README.en.md)

Cliente raramente diz direto o que sente. Fica num "mas", num pedido de desculpa, num jeitinho que ele deu sozinho. Com esta skill, a IA lê o material inteiro à procura disso, mostra a prova e conta o que poderia desmentir. Você decide o que faz sentido.

## Veja funcionando

A dona de um café juntou 42 avaliações para entender quem passa a tarde com um café só. O caso é inventado.

> "Melhor lugar para trabalhar, mas fico sem graça de ocupar mesa só com um café."
>
> "Pedi um segundo que nem queria, para poder ficar."

Ela achava que era folga. As avaliações falavam de vergonha. [Leia a resposta inteira](skills/tension-mining/exemplos/cafe-avaliacoes.md).

## Experimente

Junte o material, copie um destes e complete com o seu caso:

- "Tenho estas avaliações de clientes. O que elas dizem?"
- "Fiz estas entrevistas e não sei o que tirar delas. Me ajuda?"
- "Ainda não tenho pesquisa nenhuma. O que eu preciso perguntar, e para quem?"

Antes de enviar, tire nomes, telefones e o que possa identificar alguém.

## O que você recebe

![Chocolat encontra um cartão vermelho no meio de muitos cartões brancos](assets/chocolat-cena.jpg)

1. O que mais aparece, em uma frase, e quem vive isso.
2. A prova, com a fala ou o número.
3. O que pode desmentir.
4. O que o material não mostra.
5. Um próximo passo.

Se o trabalho for para um cliente ou uma equipe, peça o documento completo. Veja o [exemplo da Quintal](skills/tension-mining/exemplos/quintal-03-tensoes.md), uma marca inventada.

## O que ela não faz

- **Não inventa fala nem número.** O que falta fica escrito como falta.
- **Não trata uma frase como prova.** Uma pessoa mostra que algo existe. Para saber se pesa na escolha, é preciso ver o que as pessoas fazem.
- **Não escreve a campanha.** Ela para no que o cliente vive.

## Instalação

### No aplicativo Claude, sem terminal

1. Nesta página, clique em **Code**, depois em **Download ZIP**, e descompacte o arquivo.
2. Abra a pasta `skills` e compacte a pasta `tension-mining` que está dentro dela.
3. No Claude, abra **Plugins**, clique em **Add** e em **Upload plugin**, e envie o arquivo. Se o seu menu mostrar **Customize**, vá em Skills, clique em **+**, em **Create skill** e em **Upload a skill**.
4. Abra uma conversa, envie o material e faça a sua pergunta.

A execução de código precisa estar ligada nas configurações. Se o menu estiver diferente, veja a [ajuda oficial](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### No Claude Code

```
/plugin marketplace add diegodcisaac/tension-mining
/plugin install tension-mining@tension-mining
```

### Em outros agentes, com terminal

```bash
npx skills add diegodcisaac/tension-mining -g
```

Precisa do [Node.js](https://nodejs.org) 22.20 ou mais novo. O `-g` instala para todos os seus projetos.

## Faz parte de um pacote

Esta skill também vem no [Estratégia Skills](https://github.com/diegodcisaac/estrategia-skills), com outras três que ajudam a ir do problema à estratégia. Se você instalar o pacote, não precisa deste repositório.

Correções e sugestões entram [pelo pacote](https://github.com/diegodcisaac/estrategia-skills/issues), porque esta é uma cópia.

## Créditos

O método é próprio e prepara material para o Four Points, de Mark Pollard. Os detalhes estão em [CREDITOS.md](CREDITOS.md).

## Autor

<img src="assets/chocolat.png" align="right" width="120" alt="Chocolat, uma ursa marrom com uma pequena flor branca junto à orelha">

Feito por [Diego Isaac](https://diegoisaac.com.br), estrategista de marcas explorando a IA, com a ajuda da Chocolat, a assistente pessoal de IA que aparece nas imagens desta página.

## Licença

[MIT](LICENSE).

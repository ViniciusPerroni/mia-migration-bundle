---
description: "Decide o destino de cada item do inventário: migra igual, migra com mudança, não migra ou defeito corrigido"
---

# De/para

Para cada item do inventário do legado, registre **o que acontece com ele no sistema novo**. Este comando não escreve código nem especificação: só registra decisões.

O resultado é `de-para.md`, na pasta de saída. O `__SPECKIT_COMMAND_SPECIFY__` só especifica o que tem destino "migra", e a paridade usa o de/para para saber o que precisa dar igual ao legado.

## Entrada do usuário

```text
$ARGUMENTS
```

Pode trazer decisões já tomadas ("o relatório mensal não migra") ou restringir a um grupo de itens.

## Princípio

**Nenhuma regra do legado desaparece sem que uma pessoa tenha decidido isso por escrito.** Você sugere; quem decide é o usuário.

## Pré-requisitos

1. Leia `.specify/extensions/mia-migration/mia-migration-config.yml` para achar a pasta de saída.
2. Leia `inventario.md`. **Se não existir, pare** e indique `__SPECKIT_COMMAND_MIA-MIGRATION_MAPEAR-LEGADO__`.
3. Se `de-para.md` já existir, continue a partir dele: preserve as decisões tomadas e trate só os itens novos ou sem destino.

## Destinos possíveis

| Destino | Significado | Exige |
|---|---|---|
| Migra igual | O sistema novo se comporta exatamente como o legado | — |
| Migra com mudança | O comportamento muda de propósito | Motivo e quem aprovou |
| Não migra | O item deixa de existir | Motivo e quem aprovou |
| Defeito corrigido | O legado estava errado e o novo corrige | Motivo e quem aprovou |

## Procedimento

### 1. Sugerir

Para cada item `L-NNN`, sugira um destino:
- itens comuns e sem dúvida: "Migra igual";
- regras implícitas e possíveis defeitos: **nunca** sugira em silêncio; vão para as perguntas.

### 2. Perguntar só o que tem dúvida

Junte as dúvidas por tema e pergunte em rodadas curtas. Em cada pergunta:
- cite o comportamento do legado com a evidência e um exemplo concreto ("em `Cobranca.cs:230`, o valor é truncado, não arredondado: R$ 10,456 vira R$ 10,45. Mantém?");
- traga a sua sugestão primeiro, com o porquê;
- ofereça sempre: **migra igual**, **migra com mudança**, **não migra**, **defeito corrigido**.

Pergunte sempre sobre: regras implícitas, possíveis defeitos, cálculos e arredondamentos, permissões, telas e relatórios que talvez ninguém use, e dados que podem ser descartados ou corrigidos na carga.

### 3. Não deixar item sem destino

Antes de gravar, confira: **todo item do inventário tem destino**, e todo "migra com mudança", "não migra" e "defeito corrigido" tem motivo e quem aprovou. Se faltar algo, volte ao passo 2. Itens que o usuário não souber responder ficam em "Pendentes", e o de/para não está concluído enquanto houver pendente.

### 4. Gravar o de/para

```markdown
# De/para

**Inventário:** inventario.md · **Data:** <AAAA-MM-DD> · **Situação:** <concluído | com pendentes>

| ID | Item do legado | Evidência | Destino | Motivo | Aprovado por |
|---|---|---|---|---|---|
| L-001 | Juros de mora de 0,033% ao dia | `Cobranca.cs:212` | Migra igual | Regra contratual | — |
| L-002 | Arredondamento por truncamento | `Cobranca.cs:230` | Migra igual | Mudar alteraria valores já cobrados | — |
| L-003 | Tela de segunda via | `SegundaVia.aspx` | Migra com mudança | Passa a ser API | <nome>, <data> |

## Precisa dar igual ao legado
<IDs com destino "Migra igual" que envolvem cálculo, valor ou dado: são a base dos testes de paridade>

## Diferenças aprovadas
<IDs "Migra com mudança" e "Defeito corrigido", com o comportamento esperado no sistema novo>

## Pendentes
<IDs sem decisão e a pergunta em aberto>
```

### 5. Entregar

Resuma: quantos itens por destino, quantos pendentes e quais itens precisam dar igual ao legado. Se não houver pendentes, indique o próximo passo: `__SPECKIT_COMMAND_SPECIFY__`.

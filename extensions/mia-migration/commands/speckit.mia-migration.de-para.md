---
description: "Decide o destino de cada item do inventário (L, I e D): migra igual, migra com mudança, não migra ou defeito corrigido, usando os artefatos do mapear-legado"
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

## Regras

1. **O legado e o projeto modelo são somente leitura.** Neles, não crie, edite, apague, mova nem formate arquivos; não rode build, restore, testes nem o sistema (gravam `bin/`, `obj/` e pacotes); e não use comandos git que mudem algo (commit, checkout, switch, pull, merge, reset, stash, clean). Se uma tarefa parecer exigir isso, **pare e pergunte**. Se o ambiente pedir permissão para escrever em um desses caminhos, a ação está errada: não peça a aprovação. Não altere também os artefatos do `mapear-legado`. Escreva só o `de-para.md`.
2. Você **pode ler** o legado (somente leitura) para dar um exemplo concreto ou conferir uma evidência. A evidência do de/para é **copiada do inventário**, em caminho relativo à raiz do repositório do legado, nunca em caminho absoluto.
3. **Nunca copie segredos** nem dados pessoais. Cite o arquivo e o nome da chave.
4. **Não decida pelo usuário.** Sem resposta, o item é pendente.

## Pré-requisitos

1. Leia `.specify/extensions/mia-migration/mia-migration-config.yml` para achar a pasta de saída e o caminho do legado.
2. Leia os artefatos do `__SPECKIT_COMMAND_MIA-MIGRATION_MAPEAR-LEGADO__` na pasta de saída. **Se o `INVENTARIO.md` não existir, pare** e indique esse comando. Os demais são lidos se existirem; use cada um assim:

| Artefato | Como usar no de/para |
|---|---|
| `INVENTARIO.md` | **Base obrigatória.** Cada item `L-NNN`, `I-NNN` e `D-NNN` precisa de destino. A seção "Não verificado" vira "Lacunas herdadas" no de/para |
| `ANALISE-CONSOLIDADA.md` | As "Decisões confirmadas" já respondem perguntas: **não repita**. Complexidade e débitos críticos priorizam as perguntas |
| `PROJETO.md` | Escopo (módulo a migrar primeiro) define quais itens entram nesta rodada; "o que não pode mudar" e integrações que mantêm a interface forçam "Migra igual" |
| `DOMINIO.md` | Os agrupamentos de domínio organizam as perguntas por tema; as regras implícitas com ❓ viram perguntas; os cálculos são candidatos a "Precisa dar igual" |
| `QUALIDADE.md` | Segurança observada e dívida técnica ajudam a julgar os possíveis defeitos (`D-NNN`) |
| `STACK.md` e `ARQUITETURA.md` | Identificam itens de tecnologia e arquitetura, que **seguem o projeto modelo** (ver "Itens de tecnologia e arquitetura") |

3. Se `de-para.md` já existir, continue a partir dele: preserve as decisões tomadas e trate só os itens novos ou sem destino.
4. **Aprovador.** Pergunte, só isto, e **aguarde a resposta**: "Quem aprova as decisões deste de/para (nome)?". Esse nome e a data de hoje vão em "Aprovado por" de cada decisão que exige aprovação. Não aceite "usuário" nem "solicitante" como nome.

## Destinos possíveis

| Destino | Significado | Exige |
|---|---|---|
| Migra igual | O sistema novo se comporta exatamente como o legado | — |
| Migra com mudança | O comportamento muda de propósito | Motivo, **comportamento novo** e quem aprovou |
| Não migra | O item deixa de existir | Motivo e quem aprovou |
| Defeito corrigido | O legado estava errado e o novo corrige | Motivo, **comportamento novo** e quem aprovou |

Para itens `I-NNN`, "Migra igual" significa que a regra implícita **passa a ser requisito explícito**. Para itens `D-NNN`, "Migra igual" significa que **não é defeito** e o comportamento é preservado.

## Procedimento

### 1. Delimitar o escopo

Se o `PROJETO.md` ou o `$ARGUMENTS` limitar o escopo (um módulo ou grupo de itens), trate só esses itens. Os demais ficam em "Fora desta rodada" (não são pendentes).

### 2. Sugerir em lotes

Agrupe os itens por tema (use `DOMINIO.md` e os tipos do inventário). Para cada lote de itens **comuns e sem dúvida**, sugira "Migra igual" e peça **uma só confirmação por lote**, listando os IDs. Não pergunte item por item o que não tem dúvida.

Itens que **nunca** entram em lote, porque vão para as perguntas do passo 3:
- regras implícitas (`I-NNN`) e possíveis defeitos (`D-NNN`);
- cálculos, arredondamentos, datas e fusos;
- permissões e segurança;
- itens de tecnologia e arquitetura;
- dados pessoais, segredos e artefatos gerados.

### 3. Perguntar só o que tem dúvida

Junte as dúvidas por tema e pergunte em rodadas curtas, uma pergunta por vez. Em cada pergunta:
- cite o comportamento do legado com a evidência e um exemplo concreto ("em `Cobranca.cs:230`, o valor é truncado, não arredondado: R$ 10,456 vira R$ 10,45. Mantém?");
- traga a sua sugestão primeiro, com o porquê;
- ofereça sempre: **migra igual**, **migra com mudança**, **não migra**, **defeito corrigido**;
- se a decisão for "migra com mudança" ou "defeito corrigido", **peça o comportamento novo**: o que o sistema novo faz, com um exemplo de entrada e saída. Resposta vaga ("corrigir o risco") não basta; sem comportamento definido, o item fica pendente.

**Itens relacionados:** um `I-NNN` ou `D-NNN` costuma descrever o mesmo comportamento de um `L-NNN` (por exemplo, a regra de autorização e o defeito de autorização ausente). Decida os dois **na mesma pergunta**, para que as decisões não se contradigam, e cite o vínculo na coluna "Motivo".

**Itens de tecnologia e arquitetura** (linguagem, framework, ponto de entrada, estilo de API, estrutura de projetos): a arquitetura do sistema novo vem do projeto modelo. Sugira "Migra com mudança: segue o projeto modelo", ou "Não migra" se for só detalhe de implementação, e pergunte. Nunca "Migra igual" por padrão.

**Segredos e dados de infraestrutura fixos no legado:** nunca são "Migra igual". Sugira "Defeito corrigido", com o comportamento novo "lido de variável de ambiente ou cofre de segredos", sem escrever o valor.

**Dados pessoais, segredos e artefatos gerados** (por exemplo arquivos de saída históricos no repositório do legado): o repositório novo guarda só código. Sugira "Não migra" para os artefatos e pergunte o tratamento dos dados.

Pergunte sempre sobre: regras implícitas, possíveis defeitos, cálculos e arredondamentos, permissões, telas e relatórios que talvez ninguém use, e dados que podem ser descartados ou corrigidos na carga.

### 4. Conferir consistência e completude

Antes de gravar, confira e corrija:

1. **Todo item do escopo tem destino** (`L-`, `I-` e `D-`).
2. **Sem contradição:** nenhum "Migra igual" conflita com um "Defeito corrigido" ou "Migra com mudança" sobre o mesmo comportamento (compare os itens relacionados).
3. **Itens de tecnologia e arquitetura** seguem o projeto modelo.
4. **Todo "Migra com mudança" e "Defeito corrigido" tem o comportamento novo escrito e testável**, além de motivo.
5. **Todo "Migra com mudança", "Não migra" e "Defeito corrigido" tem motivo e "Aprovado por" com nome e data.**
6. **Restrições do `PROJETO.md` respeitadas:** o que "não pode mudar" está como "Migra igual".
7. Itens que o usuário não souber responder ficam em "Pendentes", e o de/para não está concluído enquanto houver pendente.

Se algo falhar, volte ao passo 3.

### 5. Gravar o de/para

```markdown
# De/para

**Inventário:** INVENTARIO.md · **Data:** <AAAA-MM-DD> · **Aprovador:** <nome> · **Situação:** <concluído | com pendentes>

| ID | Item do legado | Evidência | Destino | Motivo | Aprovado por |
|---|---|---|---|---|---|
| L-001 | Juros de mora de 0,033% ao dia | `Cobranca.cs:212` | Migra igual | Regra contratual | — |
| L-002 | Arredondamento por truncamento | `Cobranca.cs:230` | Migra igual | Mudar alteraria valores já cobrados | — |
| L-003 | Tela de segunda via | `SegundaVia.aspx` | Migra com mudança | Passa a ser API | <nome>, <data> |

## Precisa dar igual ao legado
<IDs "Migra igual" que envolvem cálculo, valor, dado, contrato externo (payload, códigos de resposta), ordenação ou paginação: são a base dos testes de paridade. Não inclua tecnologia, interface nem configuração>

## Diferenças aprovadas
<IDs "Migra com mudança" e "Defeito corrigido", cada um com o comportamento novo esperado e um exemplo de entrada e saída>

## Fora desta rodada
<IDs fora do escopo definido no PROJETO.md ou no pedido do usuário, ou "nenhum">

## Lacunas herdadas
<itens da seção "Não verificado" do inventário que afetam decisões; são ressalvas para a especificação e a validação>

## Pendentes
<IDs sem decisão e a pergunta em aberto, ou "nenhum">
```

### 6. Entregar

Resuma: quantos itens por destino, quantos pendentes e quais itens precisam dar igual ao legado. Se não houver pendentes, indique o próximo passo: `__SPECKIT_COMMAND_SPECIFY__`.

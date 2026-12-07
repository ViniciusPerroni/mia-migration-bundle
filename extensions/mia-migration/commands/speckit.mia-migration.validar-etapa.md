---
description: "Valida uma etapa já migrada: confere se atende as regras do legado (de/para) e as questões técnicas do projeto modelo, e gera o relatório de validação"
---

# Validar etapa

Confira se uma etapa já implementada **faz o que o legado fazia** (conforme o de/para) e **segue o projeto modelo**. Este comando não corrige nada: só verifica, aponta divergências com evidência e recomenda um veredito.

O resultado é `validacao-<etapa>.md`, na pasta de saída.

## Entrada do usuário

```text
$ARGUMENTS
```

Indica a etapa a validar: um módulo, uma funcionalidade ou uma lista de IDs `L-NNN`. Sem indicação, use os itens da feature em andamento (spec, plano e tarefas) e confirme com o usuário antes de começar.

## Princípio

**Nenhum "conforme" sem evidência.** Cada verificação cita `caminho:linha` no legado **e** no código novo. O que não puder ser verificado fica marcado como "não verificado", nunca como conforme. Quem aprova a etapa é uma pessoa; você recomenda.

## Regras

1. **Não altere o código novo**: escreva só o relatório na pasta de saída.
   **O legado e o projeto modelo são somente leitura.** Neles, não crie, edite, apague, mova nem formate arquivos; não rode build, restore, testes nem o sistema (gravam `bin/`, `obj/` e pacotes); e não use comandos git que mudem algo (commit, checkout, switch, pull, merge, reset, stash, clean). Se uma tarefa parecer exigir isso, **pare e pergunte**. Se o ambiente pedir permissão para escrever em um desses caminhos, a ação está errada: não peça a aprovação.
2. **Nunca execute o legado.** O comportamento esperado vem do inventário, do de/para e dos valores registrados na seção "Como provar" do plano.
3. Você **pode** rodar o build e os testes do projeto novo para verificar. Se não for possível, registre como "não verificado".
4. **Nunca copie segredos** (connection strings, senhas, tokens, chaves). Cite o arquivo e o nome da chave.
5. **Não estime métricas** que você não mediu.

## Pré-requisitos

1. Leia `.specify/extensions/mia-migration/mia-migration-config.yml` para achar o legado, o projeto modelo e a pasta de saída.
2. Leia `INVENTARIO.md` e `de-para.md`. **Se faltar um, pare** e indique `__SPECKIT_COMMAND_MIA-MIGRATION_MAPEAR-LEGADO__` ou `__SPECKIT_COMMAND_MIA-MIGRATION_DE-PARA__`. **Se o de/para tiver pendentes na etapa, pare** e peça para concluí-lo.
3. Leia a spec, o plano e as tarefas da feature. **Se não houver código implementado para a etapa, pare** e indique `__SPECKIT_COMMAND_IMPLEMENT__`.
4. Se já existir `validacao-<etapa>.md`, pergunte se deve sobrescrever ou criar uma nova rodada.

## Procedimento

### 1. Delimitar a etapa

Liste os IDs `L-NNN` que a etapa cobre e onde estão implementados no código novo. Todo item coberto precisa ter ao menos um ponto de implementação ou um teste; o que não achar vai para "Divergências".

### 2. Validar contra o legado (de/para)

Para cada item da etapa, conforme o destino no de/para:

| Destino | O que conferir |
|---|---|
| Migra igual | O código novo reproduz a regra do legado (fórmula, ordem das operações, arredondamento ou truncamento, datas e fusos). Existe teste de paridade e ele passa. |
| Migra com mudança / Defeito corrigido | O código novo faz o comportamento aprovado no de/para, e não o do legado nem outro. Existe teste com o comportamento novo. |
| Não migra | Nada do item foi implementado. |

Confira também o inverso: **regra no código novo sem fonte** (sem `L-NNN`, sem decisão no plano) é divergência, porque regra não é inventada.

Dê atenção especial a **cálculos financeiros**: é onde uma reescrita costuma mudar o resultado sem ninguém perceber.

### 3. Validar contra o projeto modelo

Compare o código novo com o projeto modelo indicado na configuração:

- camadas, pastas e organização;
- nomes (classes, métodos, arquivos, rotas);
- bibliotecas: acesso a dados, log, validação e testes; pacote NuGet novo sem decisão registrada é divergência;
- padrão de testes (framework, estrutura, nomenclatura);
- tratamento de erros, log e validação de entrada;
- **segredos e dados de infraestrutura** (chaves, senhas, tokens, connection strings, certificados, IPs, nomes de servidor, URLs internas) em código, configuração versionada, testes ou documentos. Verifique também o que está versionado no git, não só os arquivos da etapa. Qualquer achado é **sempre divergência bloqueante**, não aceita decisão no plano: indique arquivo e linha (nunca o valor), proponha variável de ambiente ou cofre e, se já foi commitado, a troca do segredo. Confira também se o hook `.git/hooks/pre-commit` está instalado; se não estiver, registre como atenção;
- **referência ao código do legado** a partir do código novo.

Divergência só é aceitável se estiver em "Decisões que divergem do projeto modelo", no plano, com aprovação.

**Integridade do legado e do projeto modelo.** Em cada um, rode `git --no-optional-locks status --porcelain` e `git rev-parse HEAD` e compare com a seção "Estado dos repositórios de referência" do `INVENTARIO.md`:

- arquivo modificado, criado ou apagado que não estava no estado inicial: **divergência bloqueante**; liste os arquivos e não reverta por conta própria;
- commit diferente do inicial: **atenção**, o usuário confirma se foi uma atualização esperada;
- sem git ou sem estado inicial registrado: "não verificado".

### 4. Validar a carga de dados (se a etapa incluir)

Confira o mapeamento de campos, a conversão de tipos, o tratamento de nulos, inválidos e órfãos, e se as verificações previstas no plano (contagens, totais, amostras) existem e passam.

### 5. Rodar build e testes

Rode o build e os testes do projeto novo para a etapa. Registre quantos passaram e quais falharam. Teste de paridade que falha é divergência.

### 6. Classificar e dar o veredito

Cada verificação recebe um resultado:

- **Conforme**: confere, com evidência;
- **Divergência**: não confere; bloqueia a aprovação;
- **Atenção**: confere, mas há risco ou ponto a observar; não bloqueia;
- **Não verificado**: não foi possível verificar, com o motivo.

Veredito recomendado:

- **Aprovada**: sem divergências e sem "não verificado" relevante;
- **Aprovada com ressalvas**: só atenções ou "não verificado" que o desenvolvedor pode aceitar;
- **Reprovada**: qualquer divergência.

### 7. Gravar o relatório

Grave `validacao-<etapa>.md` na pasta de saída:

```markdown
# Validação da etapa: <etapa>

**Data:** <AAAA-MM-DD> · **Rodada:** <n> · **Veredito recomendado:** <Aprovada | Aprovada com ressalvas | Reprovada>

## Itens validados contra o legado

| ID | Destino | Evidência no legado | Evidência no código novo | Teste | Resultado |
|---|---|---|---|---|---|
| L-001 | Migra igual | `Cobranca.cs:212` | `JurosService.cs:40` | `JurosServiceTests.cs:18` passou | Conforme |

## Aderência ao projeto modelo

| Verificação | Evidência | Resultado |
|---|---|---|
| Camadas e pastas | <caminho> | Conforme |
| Bibliotecas | <caminho> | Divergência |

## Carga de dados
<resultado ou "fora desta etapa">

## Build e testes
<comando, total, passaram, falharam>

## Divergências
<ID ou verificação, o que está diferente, evidência, o que corrigir>

## Atenções
<pontos a observar>

## Não verificado
<o que não foi possível verificar e por quê>
```

### 8. Entregar

Resuma em poucas linhas: o veredito recomendado, quantos itens por resultado e as divergências principais. Se houver divergência, indique `__SPECKIT_COMMAND_IMPLEMENT__` para corrigir e depois uma nova rodada de `__SPECKIT_COMMAND_MIA-MIGRATION_VALIDAR-ETAPA__`. Se não houver, lembre que a aprovação da etapa é do desenvolvedor.

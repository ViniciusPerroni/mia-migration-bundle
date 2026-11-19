---
description: "Mapeia o legado (somente leitura) e gera o inventário com evidência caminho:linha"
---

# Mapear o legado

Levante **o que** o sistema antigo faz, para que nada se perca na migração. O legado diz o que o sistema faz, não como construir o novo: a arquitetura do sistema novo vem do projeto modelo.

O resultado é um único arquivo, `inventario.md`, na pasta de saída. O comando `__SPECKIT_COMMAND_MIA-MIGRATION_DE-PARA__` lê esse arquivo.

## Entrada do usuário

```text
$ARGUMENTS
```

Pode indicar um foco (um módulo, uma pasta, uma funcionalidade). Sem foco, mapeie o programa inteiro.

## Princípio

**Toda afirmação cita `caminho:linha`**, com o caminho relativo à raiz do repositório do legado. O que não for encontrado fica marcado como "não verificado". Um inventário com lacunas declaradas vale mais que um inventário completo e inventado.

## Regras

1. **Não altere nada** no legado nem no projeto modelo. Escreva só na pasta de saída e, na etapa de configuração, no `mia-migration-config.yml`.
2. **Não rode** build, instalação de dependências, testes nem o sistema.
3. **Nunca copie segredos** (connection strings, senhas, tokens, chaves). Cite o arquivo e o nome da chave.
4. **Não estime métricas** que você não mediu.
5. **Descubra a tecnologia do legado lendo o próprio projeto** (arquivos de projeto, extensões, pastas). Não assuma linguagem nem framework.

## Pré-requisitos

Os outros comandos (`de-para` e `validar-etapa`) só leem a configuração. Quem a preenche é este comando.

### Configuração

1. Leia `.specify/extensions/mia-migration/mia-migration-config.yml`, se existir. Os valores que já estiverem lá (e que não sejam texto `<...>` do modelo) viram a **sugestão** das perguntas.
2. **Sempre pergunte** os dois caminhos, uma pergunta por vez, mesmo que a configuração já esteja preenchida:
   - **Legado:** "Qual o caminho do projeto legado (o código do sistema antigo)?"
   - **Projeto modelo:** "Qual o caminho do projeto modelo .NET (referência de arquitetura, nomes e testes)?"

   Em cada pergunta:
   - traga a sugestão primeiro, se houver: o valor da configuração. Sem valor na configuração, não invente um caminho: apenas pergunte;
   - o legado e o projeto modelo são, em regra, **outros repositórios, fora do repositório da aplicação nova**. Espere caminho absoluto (por exemplo `C:\repos\sistema-legado`), mas aceite também caminho relativo à raiz do repositório;
   - **nunca copie** o legado nem o projeto modelo para dentro do repositório da aplicação nova: o repositório novo guarda só o código novo e os artefatos de migração;
   - se o usuário responder só "ok" ou "sim", use a sugestão.
3. Valide cada resposta: o caminho existe, é uma pasta, tem arquivos de verdade e **legado e projeto modelo não são a mesma pasta**. Se algo falhar, diga o que e pergunte de novo. Se o caminho estiver fora da pasta de trabalho, o ambiente pode pedir permissão de leitura ao usuário: isso é esperado. Se mesmo assim você não conseguir lê-lo, diga isso e peça outro caminho.
4. A pasta de saída **não é perguntada**: use a da configuração ou `.specify/migracao/`. Só mude se o usuário pedir.
5. Se os caminhos informados forem diferentes dos da configuração, mostre os valores e **peça confirmação antes de gravar**. Grave o arquivo neste formato, mantendo os comentários do modelo:

```yaml
legado: "<caminho do legado>/"
projeto_modelo: "<caminho do projeto modelo>/"
saida: "<pasta de saída>/"
```

6. **Se o usuário não souber os caminhos**, pare e diga o que falta.
7. Se `inventario.md` já existir, pergunte se deve sobrescrever ou complementar.

## Procedimento

### 1. Reconhecer o legado

Identifique a linguagem, o runtime, a forma de build e a organização das pastas, sempre com a evidência. Liste os pontos de entrada: telas, rotas, controllers, handlers, jobs, comandos.

### 2. Levantar, por eixo

Se o agente permitir subtarefas, rode um eixo por subtarefa. Senão, faça um por vez.

| Eixo | O que levantar |
|---|---|
| Dados | Entidades, campos (tipo, obrigatório, tamanho), enums, relações, tabelas e scripts de banco |
| Regras | Validações (no modelo, no serviço, só na tela), cálculos, arredondamentos, estados e transições, permissões, regras em código comentado |
| Telas e fluxos | Cada tela ou rota, campos exibidos, filtros, ações, o fluxo de cada uma |
| Relatórios, jobs e integrações | Relatórios, tarefas agendadas, e-mails, arquivos gerados, integrações externas |

Dê atenção especial a **cálculos financeiros**: fórmula, ordem das operações, arredondamento ou truncamento, datas e fusos. É onde uma reescrita costuma mudar o resultado sem ninguém perceber.

### 3. Separar o que é implícito ou defeito

Marque à parte:
- **regras implícitas**: comportamento que existe só porque o código se comporta assim;
- **possíveis defeitos**: campo que nunca é salvo, regra comentada, validação só na tela, ausência de autorização no servidor.

Não decida nada sobre eles. Isso é trabalho do de/para.

### 4. Gravar o inventário

Grave `inventario.md` na pasta de saída com esta estrutura:

```markdown
# Inventário do legado

**Legado:** <caminho> · **Tecnologia identificada:** <com evidência> · **Data:** <AAAA-MM-DD>

## Itens

| ID | Tipo | Item | Evidência |
|---|---|---|---|
| L-001 | Regra | Juros de mora de 0,033% ao dia | `Cobranca.cs:212` |
| L-002 | Regra | Arredondamento por truncamento | `Cobranca.cs:230` |
| L-003 | Tela | Segunda via de boleto | `SegundaVia.aspx` |

Tipos: Dado, Regra, Tela, Fluxo, Relatório, Job, Integração.

## Regras implícitas
<ID, descrição, evidência>

## Possíveis defeitos
<ID, descrição, evidência>

## Não verificado
<o que se procurou e não se achou>
```

Cada item recebe um ID `L-NNN` único. O de/para usa esses IDs.

### 5. Entregar

Resuma em poucas linhas: tecnologia identificada, quantidade de itens por tipo, implícitos, possíveis defeitos e lacunas. Indique o próximo passo: `__SPECKIT_COMMAND_MIA-MIGRATION_DE-PARA__`.

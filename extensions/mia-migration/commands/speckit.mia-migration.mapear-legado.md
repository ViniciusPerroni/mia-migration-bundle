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

**Toda afirmação cita `caminho:linha`.** O que não for encontrado fica marcado como "não verificado". Um inventário com lacunas declaradas vale mais que um inventário completo e inventado.

## Regras

1. **Não altere nada** no legado nem no projeto modelo. Escreva só na pasta de saída e, na etapa de configuração, no `mia-migration-config.yml`.
2. **Não rode** build, instalação de dependências, testes nem o sistema.
3. **Nunca copie segredos** (connection strings, senhas, tokens, chaves). Cite o arquivo e o nome da chave.
4. **Não estime métricas** que você não mediu.
5. **Descubra a tecnologia do legado lendo o próprio projeto** (arquivos de projeto, extensões, pastas). Não assuma linguagem nem framework.

## Pré-requisitos

Os outros comandos (`de-para` e `validar-etapa`) só leem a configuração. Quem a preenche é este comando.

### Configuração

1. Leia `.specify/extensions/mia-migration/mia-migration-config.yml`.
2. **Configuração incompleta:** se o arquivo não existir, ou se `legado`, `projeto_modelo` ou `saida` estiver vazio, ainda com texto `<...>` do modelo, ou apontar para uma pasta que não existe, **pergunte ao usuário** e preencha o arquivo (passos 3 a 5). Se estiver tudo preenchido e válido, não pergunte nada e siga para o passo 6.
3. **Perguntar**, uma pergunta por vez, sempre com uma sugestão:
   - **Legado:** "Em que pasta está o código do sistema antigo?" Sugira `base-legado/` se ela existir. Se não, procure pastas candidatas na raiz e ofereça as que encontrar.
   - **Projeto modelo:** "Em que pasta está o projeto modelo .NET (referência de arquitetura, nomes e testes)?" Procure pastas candidatas (por exemplo com `.sln` ou `.csproj`, fora do legado) e ofereça as que encontrar.
   - **Saída:** "Posso gravar os resultados em `.specify/migracao/`?" Essa é a sugestão padrão; só mude se o usuário pedir.
4. Valide cada resposta: o caminho existe, é uma pasta, tem arquivos de verdade e **legado e projeto modelo não são a mesma pasta**. Se algo falhar, diga o que e pergunte de novo.
5. Mostre os 3 valores e **peça confirmação antes de gravar**. Grave o arquivo com este formato, mantendo os comentários do modelo, com caminhos relativos à raiz do repositório:

```yaml
legado: "<pasta do legado>/"
projeto_modelo: "<pasta do projeto modelo>/"
saida: "<pasta de saída>/"
```

6. Confira que a pasta do legado e a do projeto modelo existem e têm arquivos de verdade. **Se o usuário não souber responder**, pare e diga o que falta.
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

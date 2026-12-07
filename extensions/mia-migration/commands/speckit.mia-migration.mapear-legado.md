---
description: "Mapeia o legado (somente leitura) e gera inventário, stack, arquitetura, domínio, qualidade, análise consolidada e PROJETO, com evidência caminho:linha"
---

# Mapear o legado

Levante **o que** o sistema antigo é e faz, para que nada se perca na migração. O legado diz o que o sistema faz, não como construir o novo: a arquitetura do sistema novo vem do projeto modelo.

Este comando funciona para qualquer linguagem ou framework. A tecnologia é descoberta lendo o próprio legado.

O resultado são **sete arquivos** na pasta de saída. O comando `__SPECKIT_COMMAND_MIA-MIGRATION_DE-PARA__` lê o `INVENTARIO.md`.

| Arquivo | Conteúdo |
|---|---|
| `INVENTARIO.md` | Solution/projetos, tamanho do código, primeiro commit e a lista de itens `L-NNN`, regras implícitas `I-NNN` e possíveis defeitos `D-NNN` |
| `STACK.md` | Linguagem, runtime, frameworks, dependências, build, dados, configuração e infraestrutura |
| `ARQUITETURA.md` | Estrutura, camadas, dependências entre projetos, pontos de entrada, integrações e pontos críticos de código |
| `DOMINIO.md` | Entidades, agrupamentos de domínio candidatos, regras de negócio e vocabulário |
| `QUALIDADE.md` | Testes, dívida técnica, segurança observada, logs e métricas (medidas ou "não medido") |
| `ANALISE-CONSOLIDADA.md` | Resumo das quatro análises, complexidade da migração e decisões confirmadas |
| `PROJETO.md` | Ficha do projeto de migração: objetivo, escopo, restrições e pendências |

## Entrada do usuário

```text
$ARGUMENTS
```

Pode indicar um foco (um módulo, uma pasta, uma funcionalidade). Sem foco, mapeie o programa inteiro.

## Princípio

**Toda afirmação cita `caminho:linha`**, com o caminho relativo à raiz do repositório do legado. Sem evidência, escreva "não verificado". Um mapeamento com lacunas declaradas vale mais que um mapeamento completo e inventado.

## Regras

1. **O legado e o projeto modelo são somente leitura.** Neles, não crie, edite, apague, mova nem formate arquivos; não rode build, restore, testes nem o sistema (gravam `bin/`, `obj/` e pacotes); e não use comandos git que mudem algo (commit, checkout, switch, pull, merge, reset, stash, clean). Se uma tarefa parecer exigir isso, **pare e pergunte**. Se o ambiente pedir permissão para escrever em um desses caminhos, a ação está errada: não peça a aprovação. Escreva só na pasta de saída e, na etapa de configuração, no `mia-migration-config.yml`.
2. **Não rode** build, instalação de dependências, testes nem o sistema: eles gravam arquivos e podem baixar pacotes. Comandos somente de leitura (contar linhas, `git log`) são permitidos.
3. **Nunca copie segredos nem dados de infraestrutura** (connection strings, senhas, tokens, chaves, IPs, nomes de servidor, URLs internas). Cite o arquivo e o nome da chave. Os documentos vão para o git. Segredo ou dado sensível fixo no código ou em configuração versionada do legado é um **possível defeito** (`D-NNN`): registre-o e avise o usuário que o valor pode precisar ser trocado.
4. **Métrica que você não mediu fica "não medido"**, com o comando ou ferramenta que mediria. Nunca estime cobertura, complexidade ciclomática nem acoplamento.
5. **Esforço é tamanho relativo: P, M ou G.** Nunca horas ou dias.
6. **Descubra a tecnologia lendo o próprio projeto** (arquivos de projeto, extensões, pastas). Não assuma linguagem nem framework.
7. Linha de modelo sem evidência no legado: apague a linha. Nenhum `{{...}}` ou `<...>` pode sobrar nos arquivos finais.

## Pré-requisitos

Os outros comandos (`de-para` e `validar-etapa`) só leem a configuração. Quem a preenche é este comando.

### Configuração

**Não procure, não liste pastas e não sugira caminho.** Quem informa os caminhos é o usuário. Faça exatamente isto, nesta ordem:

1. Pergunte, só isto, e **pare e aguarde a resposta**:

   > Qual o caminho do projeto legado?

2. Com a resposta, pergunte, só isto, e **pare e aguarde a resposta**:

   > Qual o caminho do projeto modelo?

3. Confira que cada caminho existe e é uma pasta. Se não existir, diga "caminho não encontrado" e repita a mesma pergunta. Não tente adivinhar nem procurar outro lugar.
4. Grave os dois caminhos exatamente como o usuário informou em `.specify/extensions/mia-migration/mia-migration-config.yml`, nos campos `legado` e `projeto_modelo`, mantendo `saida` e os comentários do arquivo. Se o arquivo não existir, crie-o com `saida: ".specify/migracao/"`.
5. Só depois de gravar, siga para a Fase 1.

**Nunca copie** o legado nem o projeto modelo para dentro do repositório da aplicação nova. Se o ambiente pedir permissão de leitura para uma pasta fora do repositório, é esperado.

## Estado inicial do legado e do projeto modelo

Antes de ler qualquer arquivo, anote o estado de **cada um dos dois** repositórios (somente leitura):

```text
git -C <caminho> rev-parse HEAD
git -C <caminho> --no-optional-locks status --porcelain
```

Registre no `INVENTARIO.md`, na seção **Estado dos repositórios de referência**: commit e arquivos já modificados. Sem git, escreva "não verificado". Antes da Entrega, rode os mesmos comandos e compare: **se algo mudou, avise o usuário imediatamente**, liste os arquivos e não tente reverter por conta própria.

## Fase 1: Verificação e inventário

1. **Mapeamento existente.** Se a pasta de saída já tiver `INVENTARIO.md` ou qualquer dos sete arquivos, pare e pergunte, uma pergunta, e aguarde: **retomar** (gerar só o que falta), **complementar** ou **refazer do zero** (sobrescreve).
2. **Projetos do legado.** Descubra a forma de organização do legado: arquivos de solução e de projeto (por exemplo `.sln`, `.slnx`, `.csproj`, `pom.xml`, `build.gradle`, `package.json`, `requirements.txt`), ignorando pastas de build e dependências (`bin/`, `obj/`, `target/`, `node_modules/`, `packages/`, `dist/`). Se houver mais de uma solução ou aplicação, pergunte qual mapear e aguarde.
3. **Grave o `INVENTARIO.md`** (a lista de itens é preenchida na Fase 2) com as seções:
   - **Projetos:** cada projeto com caminho e papel, lido do arquivo de solução ou de build.
   - **Tamanho do código:** total de linhas e os 20 maiores arquivos, **excluindo** código gerado, migrations e pastas de build ou dependência. Use um comando somente de leitura do shell disponível; se não for possível, "não medido".
   - **Primeiro commit:** `git log --max-parents=0 --format=%ad --date=short`. Sem repositório git, "não verificado".
   - Se o total passar de **100.000 linhas**, pergunte se mapeia tudo ou um subconjunto de projetos, aguarde e registre a resposta.

   Exemplos (adapte a extensão dos arquivos e as pastas excluídas à tecnologia descoberta):

   ```bash
   find . -name '*.<ext>' -not -path '*/<pasta-build>/*' -exec wc -l {} + | grep -v ' total$' | sort -rn | head -20
   ```

   ```powershell
   Get-ChildItem -Recurse -File -Filter *.<ext> | Where-Object { $_.FullName -notmatch '[\\/](<pasta-build>)[\\/]' } | ForEach-Object { [pscustomobject]@{ Linhas = @(Get-Content -LiteralPath $_.FullName).Count; Arquivo = Resolve-Path -Relative $_.FullName } } | Sort-Object Linhas -Descending | Select-Object -First 20
   ```

## Fase 2: Itens do inventário

Reconheça o legado (linguagem, runtime, forma de build, organização) e liste os pontos de entrada: telas, rotas, controllers, handlers, jobs, comandos. Depois levante, por eixo:

| Eixo | O que levantar |
|---|---|
| Dados | Entidades, campos (tipo, obrigatório, tamanho), enums, relações, tabelas e scripts de banco |
| Regras | Validações (no modelo, no serviço, só na tela), cálculos, arredondamentos, estados e transições, permissões, regras em código comentado |
| Telas e fluxos | Cada tela ou rota, campos exibidos, filtros, ações, o fluxo de cada uma |
| Relatórios, jobs e integrações | Relatórios, tarefas agendadas, e-mails, arquivos gerados, integrações externas |

Dê atenção especial a **cálculos financeiros**: fórmula, ordem das operações, arredondamento ou truncamento, datas e fusos. É onde uma reescrita costuma mudar o resultado sem ninguém perceber.

Marque à parte, **sem decidir nada** (isso é trabalho do de/para):
- **regras implícitas** (`I-NNN`): comportamento que existe só porque o código se comporta assim;
- **possíveis defeitos** (`D-NNN`): campo que nunca é salvo, regra comentada, validação só na tela, ausência de autorização no servidor.

Complete o `INVENTARIO.md` com estas seções, usando IDs únicos `L-NNN`, `I-NNN` e `D-NNN` (o de/para usa esses IDs):

```markdown
## Itens

| ID | Tipo | Item | Evidência |
|---|---|---|---|
| L-001 | Regra | Juros de mora de 0,033% ao dia | `Cobranca.cs:212` |

Tipos: Dado, Regra, Tela, Fluxo, Relatório, Job, Integração, Segurança, Tecnologia.

## Regras implícitas
<I-NNN, descrição, evidência>

## Possíveis defeitos
<D-NNN, descrição, evidência>

## Relatórios, jobs e integrações
<o que existe e o que se procurou e não se achou>

## Não verificado
<o que se procurou e não se achou, e lacunas>
```

## Fase 3: Quatro análises

Rode as quatro análises nesta ordem, cada uma gerando um arquivo. Se o agente permitir subtarefas, use uma por análise, **uma de cada vez**, e passe a cada uma: o tema, o caminho do legado, o contexto já coletado (`INVENTARIO.md` e as análises anteriores) e as Regras acima. Senão, faça aqui mesmo.

| Ordem | Saída | O que cobrir |
|---|---|---|
| 1 | `STACK.md` | Linguagem, runtime e versões; framework e bibliotecas principais com versões (olhe também arquivos de versão central ou de propriedades compartilhadas, não só o projeto); gerenciador de pacotes; build e CI; banco e acesso a dados; configuração e segredos (arquivo e nome da chave, nunca o valor); hospedagem ou infraestrutura evidente; indícios de tecnologia legada ou fora de suporte |
| 2 | `ARQUITETURA.md` | Estrutura de projetos e camadas; dependências entre projetos; pontos de entrada; padrões em uso; integrações externas; persistência; pontos críticos de código (classes ou arquivos muito grandes, a partir dos 20 maiores do inventário), sem medir acoplamento |
| 3 | `DOMINIO.md` | Entidades; **agrupamentos de domínio candidatos** (módulos ou contextos) e o que cada um contém; regras de negócio explícitas; regras implícitas marcadas com ❓; vocabulário do negócio; cálculos |
| 4 | `QUALIDADE.md` | Testes existentes (tipos e quantidade, com evidência); cobertura "não medido" + comando que mede; dívida técnica com evidência e esforço P/M/G; código morto ou comentado; segurança observada (autenticação, autorização, validação de entrada, segredos); logs e tratamento de erros |

Depois de cada análise: confira que o arquivo existe, busque `{{` e `<` de modelo não preenchido, e guarde um resumo curto (números principais, 3 achados mais importantes com `caminho:linha`, e perguntas que só o usuário responde) para a Fase 4. Se uma subtarefa falhar ou for recusada, faça a análise aqui mesmo.

## Fase 4: Consolidação

1. Leia os quatro arquivos da Fase 3. Não releia o código.
2. Grave `ANALISE-CONSOLIDADA.md` com: resumo por análise; números principais; agrupamentos de domínio candidatos (lista curta); os **3 débitos técnicos críticos**; **complexidade da migração**; e a seção "Decisões confirmadas" (preenchida na Fase 5).
3. Classifique a complexidade (**Baixa, Média ou Alta**) pela **pior dimensão**, entre: tamanho do código, tecnologia legada, acoplamento e pontos críticos, dívida técnica e testes. Justifique com os achados.

## Fase 5: Perguntas

Faça as perguntas **uma por vez**, com sugestões tiradas dos achados, e **aguarde cada resposta**:

1. Qual módulo ou agrupamento de domínio migrar primeiro? (sugestões: os de `DOMINIO.md`)
2. O que não pode mudar? (contratos de API, nomes de tabelas, integrações)
3. As integrações externas mantêm a interface atual ou podem mudar?
4. Qual a motivação da migração e o prazo?
5. As regras implícitas (❓ em `DOMINIO.md`) ainda valem? Pergunte só se houver alguma.

Registre as respostas na seção "Decisões confirmadas" do `ANALISE-CONSOLIDADA.md`.

## Fase 6: PROJETO.md

Só depois das respostas da Fase 5, grave `PROJETO.md` com: nome do sistema; objetivo e motivação; prazo; escopo (primeiro módulo a migrar); restrições (o que não pode mudar); integrações; tecnologia do legado e do projeto modelo; decisões confirmadas; e riscos. Campo sem resposta nem evidência fica "a confirmar".

## Entrega

Não faça commit: isso é decisão do usuário. Resuma em poucas linhas:

- tabela dos arquivos criados e o propósito de cada um;
- tecnologia identificada, quantidade de itens por tipo, implícitos e possíveis defeitos;
- agrupamentos de domínio candidatos (lista curta);
- os 3 débitos técnicos críticos;
- complexidade da migração;
- lacunas e o que ficou "a confirmar";
- confirmação de que o legado e o projeto modelo não foram alterados (ou o que mudou).

Indique o próximo passo: `__SPECKIT_COMMAND_MIA-MIGRATION_DE-PARA__`.

## Erros comuns

| Erro | Correção |
|---|---|
| Ler a versão da plataforma só no arquivo do projeto | Arquivos compartilhados da pasta e de gestão central de pacotes podem defini-la |
| Contar código gerado e migrations como código | São gerados: exclua do tamanho e dos "arquivos grandes" |
| Copiar uma connection string ou chave para o documento | Cite o arquivo e o nome da chave |
| Preencher cobertura ou complexidade "de olho" | Escreva "não medido" e o comando que mede |
| Ignorar arquivos que indicam tecnologia antiga (configs de framework legado, gerenciadores de pacote antigos) | Eles aumentam o tamanho da migração: registre em `STACK.md` |
| Decidir sobre implícitos ou defeitos | Só marque: a decisão é do de/para |
| Sugerir ou procurar o caminho do legado | Pergunte e aguarde o usuário informar |

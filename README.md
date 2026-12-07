# 🧭 mia-migration-bundle

Conjunto de peças que adapta o **GitHub Spec Kit** para migrar sistemas legados de forma controlada: primeiro se mapeia o que o legado faz, depois se decide o destino de cada item, e só então se especifica, planeja e implementa, com testes que provam que o sistema novo dá o mesmo resultado do antigo.

## 📑 Índice

1. [📌 Visão geral](#-visão-geral)
2. [🧩 O que o bundle contém](#-o-que-o-bundle-contém)
   - [🔌 Extensão mia-migration](#-extensão-mia-migration)
   - [🎛️ Preset mia-dotnet](#️-preset-mia-dotnet)
3. [🔄 Fluxo de atividades](#-fluxo-de-atividades)
4. [👥 O que cada ator faz](#-o-que-cada-ator-faz)
5. [🚀 Como usar](#-como-usar)
6. [🔒 Segurança](#-segurança)
7. [🛡️ Proteção do legado e do projeto modelo](#️-proteção-do-legado-e-do-projeto-modelo)
8. [📦 Pacotes zip](#-pacotes-zip)
9. [📁 Estrutura do repositório](#-estrutura-do-repositório)

---

## 📌 Visão geral

O bundle não substitui o Spec Kit. Ele se encaixa nele com duas peças:

| Peça | Tipo | Para que serve |
|---|---|---|
| 🔌 [`mia-migration`](extensions/mia-migration) | Extensão | Acrescenta os comandos de mapear o legado, fazer o de/para e validar cada etapa migrada, e um gancho antes do `specify` |
| 🎛️ [`mia-dotnet`](presets/mia-dotnet) | Preset | Faz os comandos que o Spec Kit já tem gerarem saídas com as regras da casa para .NET |

🏷️ **Versão:** 0.4.0 (MVP)

---

## 🧩 O que o bundle contém

### 🔌 Extensão mia-migration

| Item | O que faz |
|---|---|
| 🗺️ `/speckit.mia-migration.mapear-legado` | Pergunta o caminho do projeto legado e do projeto modelo, sem sugerir nem procurar nada, aguarda a resposta e só então grava o `mia-migration-config.yml`. Depois lê o legado sem alterá-lo, em qualquer tecnologia, e gera em `.specify/migracao/` sete arquivos: `INVENTARIO.md` (itens `L-NNN`, regras implícitas `I-NNN` e possíveis defeitos `D-NNN`), `STACK.md`, `ARQUITETURA.md`, `DOMINIO.md`, `QUALIDADE.md`, `ANALISE-CONSOLIDADA.md` (com a complexidade da migração) e `PROJETO.md`. Tudo com evidência `caminho:linha`. |
| 🔀 `/speckit.mia-migration.de-para` | Lê os artefatos do `mapear-legado` e, para cada item do inventário (`L`, `I` e `D`), registra o destino (migra igual, migra com mudança, não migra ou defeito corrigido), com motivo, comportamento novo e quem aprovou (nome e data). Confirma em lotes o que não tem dúvida, pergunta o que tem, confere contradições e gera `.specify/migracao/de-para.md`. |
| ✅ `/speckit.mia-migration.validar-etapa` | Valida uma etapa já implementada: confere se atende as regras do legado (de/para, com testes de paridade) e as questões técnicas do projeto modelo (camadas, nomes, bibliotecas, testes, segredos). Não altera nada; gera `.specify/migracao/validacao-<etapa>.md` com as divergências e um veredito recomendado. |
| 🪝 `/speckit.mia-migration.preparar-specify` | Gancho obrigatório antes do `/speckit.specify`: lê o de/para (para se não existir ou tiver pendentes), o `PROJETO.md` e o `DOMINIO.md`. Não precisa ser chamado à mão. |
| ⚙️ `config-template.yml` | Modelo do `mia-migration-config.yml`, criado em `.specify/extensions/mia-migration/`: onde estão o legado, o projeto modelo e a pasta de saída. |

### 🎛️ Preset mia-dotnet

| Item | O que faz |
|---|---|
| 📜 `constitution-addendum.md` | Acrescenta à constituição os postulados do banco: regra com fonte, legado somente leitura, projeto modelo como referência, nada muda em silêncio, nenhum segredo no código. |
| 📐 `plan-addendum.md` | Acrescenta ao plano as seções obrigatórias: aderência ao projeto modelo, carga de dados e paridade com o legado. |
| ☑️ `tasks-addendum.md` | Acrescenta às tarefas a carga de dados e os testes de paridade. |

---

## 🔄 Fluxo de atividades

![Diagrama de atividades por raia](docs/fluxo-atividades.svg)

---

## 👥 O que cada ator faz

### 🧑 Desenvolvedor

1. **Prepara o projeto:** inicializa o Spec Kit, instala a extensão e o preset e responde às perguntas do `mapear-legado` sobre onde estão o legado e o projeto modelo.
2. **Decide os destinos:** responde às perguntas do de/para sobre regras implícitas, defeitos, cálculos e itens que talvez não precisem migrar. Nenhuma regra do legado some sem essa decisão.
3. **Aprova o plano:** revisa o de/para, a paridade e o plano antes da implementação.
4. **Analisa a validação e aprova:** lê o relatório do `validar-etapa`, decide o que fazer com divergências e atenções e aprova a etapa e a virada.

### 🐙 GitHub Spec Kit

1. **`/speckit.constitution`:** grava na constituição os postulados do preset.
2. **`/speckit.specify`:** gera a especificação, depois do gancho que lê o de/para.
3. **`/speckit.plan`:** gera o plano técnico.
4. **`/speckit.tasks` e `/speckit.implement`:** geram as tarefas e implementam código e testes.

Em todos esses passos ele usa o que o preset `mia-dotnet` acrescentou.

### 🤖 Mia Migration Bundle

1. **Mapeia o legado:** produz o inventário, as quatro análises (stack, arquitetura, domínio, qualidade), a análise consolidada e o `PROJETO.md`, tudo com evidência.
2. **Conduz o de/para:** sugere destinos, pergunta só o que tem dúvida e grava as decisões.
3. **Valida a etapa migrada:** confere o código novo contra o de/para (regras do legado e testes de paridade) e contra o projeto modelo, e grava o relatório com o veredito. Se reprovada, o fluxo volta ao `implement`.
4. **Aplica as regras da casa (preset):** injeta postulados, seções do plano e tarefas obrigatórias nos passos do Spec Kit.

---

## 🚀 Como usar

> 🐍 **Pré-requisito no Windows:** os scripts do Spec Kit precisam de um Python 3 com PyYAML para juntar os adendos do preset. Se `python3` for só o atalho da Microsoft Store, `plan`, `tasks` e `constitution` falham. Aponte para o Python do próprio `specify` (instalado com `uv`) e reinicie o VS Code:
>
> ```powershell
> [Environment]::SetEnvironmentVariable('SPECKIT_PYTHON_EXECUTABLE', "$env:APPDATA\uv\tools\specify-cli\Scripts\python.exe", 'User')
> ```

```bash
# 1. No repositório do programa a migrar
specify init --here --force --integration generic --integration-options="--commands-dir .roo/commands/"

# 2. Instalar o bundle, direto do GitHub
specify extension add --from https://raw.githubusercontent.com/ViniciusPerroni/mia-migration-bundle/main/dist/mia-migration-0.4.0.zip
specify preset add --from https://raw.githubusercontent.com/ViniciusPerroni/mia-migration-bundle/main/dist/mia-dotnet-0.4.0.zip

# Alternativa em desenvolvimento: instalar direto das pastas
# specify extension add <caminho>/extensions/mia-migration --dev
# specify preset add --dev <caminho>/presets/mia-dotnet

# 3. A configuração (legado e projeto modelo) é preenchida pelo próprio
#    /speckit.mia-migration.mapear-legado, que pergunta o caminho do legado
#    e do projeto modelo a cada execução. O arquivo fica em:
#    .specify/extensions/mia-migration/mia-migration-config.yml
#    (também dá para editá-lo à mão)
```

> 📂 **Três repositórios separados:** o repositório da aplicação nova guarda só o código novo e os artefatos de migração (`.specify/`, `.roo/`). O legado e o projeto modelo ficam cada um no seu próprio repositório, e o `mapear-legado` pergunta o caminho absoluto de cada um (por exemplo `C:\repos\sistema-legado`). Nada é copiado para dentro do repositório novo.

> 💡 **Fork do Roo Code:** o Spec Kit 1.4.2 não tem a integração `roo`. A integração `generic` grava os comandos em `.roo/commands/`, que é a pasta que o fork lê. Esse fluxo foi testado com o `specify` 1.4.2 e o fork `mia-code` 1.0.1.

Depois, no agente, na ordem:

```
/speckit.constitution
/speckit.mia-migration.mapear-legado
/speckit.mia-migration.de-para
/speckit.specify
/speckit.plan
/speckit.tasks
/speckit.implement
/speckit.mia-migration.validar-etapa
```

> 🔁 Se a validação reprovar a etapa, corrija com `/speckit.implement` e rode `validar-etapa` de novo.

---

## 🔒 Segurança

Chaves, senhas e dados de infraestrutura não podem ser commitados. O bundle trata isso em duas camadas:

1. **Regras para o agente:** a constituição, o plano, as tarefas e o `validar-etapa` exigem variável de ambiente ou cofre de segredos, e tratam qualquer segredo no repositório como bloqueante.
2. **Bloqueio no git:** um hook `pre-commit` recusa o commit com chaves privadas, tokens, senhas, connection strings com senha, credenciais em URL e arquivos como `.env` e `.pfx`. IPs internos só geram aviso.

Instale o hook em **cada clone** da aplicação nova:

```powershell
if (Test-Path .git\hooks\pre-commit) { "Já existe um pre-commit: junte os dois à mão." }
else { Copy-Item .specify\extensions\mia-migration\scripts\pre-commit .git\hooks\pre-commit }
```

> ⚠️ **Limites:** o hook reconhece padrões comuns, não todo segredo nem nomes de servidor. Ele é local e pode ser ignorado com `--no-verify`. Para garantia, ative também a varredura de segredos no servidor git ou no CI. Falso positivo revisado: acrescente `mia:permitir` na linha.

---

## 🛡️ Proteção do legado e do projeto modelo

Os dois repositórios de referência nunca podem ser alterados. O bundle trata isso em três camadas:

1. **Regra para o agente:** a constituição e os comandos proíbem escrever, compilar ou rodar git que mude algo nesses repositórios.
2. **Detecção:** o `mapear-legado` registra o estado inicial e o `validar-etapa` compara. Qualquer arquivo mudado é divergência bloqueante.
3. **Bloqueio no Windows (recomendado):** retira a permissão de escrita da sua conta nas duas pastas. Leitura e `git status` continuam funcionando.

```powershell
# Bloquear (repita para o legado e para o projeto modelo)
icacls C:\repos\sistema-legado /deny "$env:USERDOMAIN\$($env:USERNAME):(OI)(CI)(WD,AD,WEA,WA,DE,DC)"

# Desbloquear quando precisar atualizar o repositório (git pull)
icacls C:\repos\sistema-legado /remove:d "$env:USERDOMAIN\$env:USERNAME"
```

No Mia Code, também mantenha **desligada** a aprovação automática de escrita fora do workspace.

---

## 📦 Pacotes zip

Cada peça é empacotada separadamente, com o manifesto na raiz do zip. Para gerar os pacotes em `dist/`:

```powershell
powershell -File scripts/build-packages.ps1
```

Saída: `dist/mia-migration-<versão>.zip` e `dist/mia-dotnet-<versão>.zip`. A versão vem do `extension.yml` e do `preset.yml`.

> ⚠️ As URLs de instalação apontam para os zips da `main`. Ao mudar uma peça, aumente a `version`, gere os zips de novo, faça o push e atualize a versão nas URLs.

---

## 📁 Estrutura do repositório

```
mia-migration-bundle/
├── docs/fluxo-atividades.svg
├── scripts/build-packages.ps1
├── dist/                          (zips gerados pelo script)
├── extensions/mia-migration/
│   ├── extension.yml
│   ├── config-template.yml
│   ├── scripts/pre-commit
│   └── commands/
│       ├── speckit.mia-migration.mapear-legado.md
│       ├── speckit.mia-migration.de-para.md
│       ├── speckit.mia-migration.validar-etapa.md
│       └── speckit.mia-migration.preparar-specify.md
└── presets/mia-dotnet/
    ├── preset.yml
    └── templates/
        ├── constitution-addendum.md
        ├── plan-addendum.md
        └── tasks-addendum.md
```

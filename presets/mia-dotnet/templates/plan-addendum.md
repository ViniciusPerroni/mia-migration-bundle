## Aderência ao projeto modelo .NET

- **Projeto modelo usado:** [caminho, conforme .specify/extensions/mia-migration/mia-migration-config.yml] (versão ou commit)
- **Camadas e pastas:** seguir a estrutura do projeto modelo. Toda divergência vai para "Decisões que divergem do projeto modelo".
- **Bibliotecas:** as mesmas do projeto modelo (acesso a dados, log, validação, testes). Pacote NuGet novo exige decisão registrada.

## Segredos e dados sensíveis

| Valor (só o nome, nunca o conteúdo) | Onde está no legado (arquivo e chave) | Como o sistema novo recebe |
|---|---|---|
| [ex.: chave da API externa] | [caminho:linha] | [variável de ambiente, cofre ou secret, conforme o projeto modelo] |

- **Arquivo de exemplo versionado:** [nome do arquivo, só com os nomes das variáveis]
- **Ignorados no git:** [arquivos locais com valores]

## Carga de dados do legado

Se o inventário e o de/para não indicarem dados a migrar (sem banco nem arquivos persistidos), escreva "Não se aplica", com o motivo e a evidência, e apague os itens abaixo.

- **Origem no legado:** [tabelas ou arquivos, com caminho:linha]
- **Mapeamento:** [campo antigo → campo novo, conversão de tipos, enums, datas e valores monetários]
- **Dados inválidos, nulos ou órfãos:** [o que fazer com cada caso, conforme o de/para]
- **Como conferir a carga:** [contagens, totais, amostras]

## Paridade com o legado

- **De/para usado:** de-para.md, na pasta de saída da migração
- **Precisa dar igual ao legado:** [IDs L-NNN, I-NNN ou D-NNN da seção "Precisa dar igual ao legado" do de/para]
- **Diferenças aprovadas:** [IDs L-NNN, I-NNN ou D-NNN "migra com mudança" e "defeito corrigido", com o comportamento esperado]
- **Como provar:** [para cada item que precisa dar igual: entrada, saída esperada do legado e teste que vai conferir]

## Decisões que divergem do projeto modelo

| Decisão | Motivo | Aprovada por |
|---|---|---|

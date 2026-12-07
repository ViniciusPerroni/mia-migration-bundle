## Antes de especificar (preset mia-dotnet)

Este repositório é uma migração de legado. Os artefatos do mapeamento ficam na pasta de saída da migração (`.specify/migracao/`, ou a indicada em `.specify/extensions/mia-migration/mia-migration-config.yml`).

1. Leia `de-para.md`.
   - Se não existir, pare e indique `__SPECKIT_COMMAND_MIA-MIGRATION_MAPEAR-LEGADO__` e depois `__SPECKIT_COMMAND_MIA-MIGRATION_DE-PARA__`.
   - Se tiver itens em "Pendentes", pare e peça para concluir o de/para.
2. Se existirem, leia também, sem parar caso faltem:
   - `PROJETO.md`: o **escopo** (qual módulo especificar), as **restrições** (o que não pode mudar) e os objetivos. A especificação cobre só esse escopo.
   - `DOMINIO.md`: o **vocabulário do negócio**, os agrupamentos de domínio e as entidades. Use os mesmos nomes dos termos do domínio na especificação.
   - `INVENTARIO.md`: apenas para conferir a evidência `caminho:linha` de um item citado.
3. Especifique **somente** os itens com destino "Migra igual", "Migra com mudança" ou "Defeito corrigido", dentro do escopo do `PROJETO.md`.
4. Itens "Não migra" e itens listados em "Fora desta rodada" entram na especificação apenas na seção de fora do escopo.
5. Cada requisito cita o ID de origem (`L-NNN`, `I-NNN` ou `D-NNN`).
6. Para "Migra com mudança" e "Defeito corrigido", o requisito descreve o **comportamento novo** registrado em "Diferenças aprovadas".
7. As "Lacunas herdadas" do de/para entram na especificação como premissas ou pontos a esclarecer.

{CORE_TEMPLATE}

## Postulados do banco para .NET

Valem para toda tarefa neste repositório. Se uma tarefa exigir violar algum deles, **pare e pergunte antes de implementar**.

1. **Regra de negócio tem fonte.** Toda regra vem de `caminho:linha` do legado, de um item do de/para (`L-NNN`, `I-NNN` ou `D-NNN`) ou de uma decisão registrada no plano. Regra sem fonte não é inventada: pergunte.
2. **O legado é somente leitura.** O código antigo é consultado, nunca alterado nem referenciado a partir do código novo.
3. **O projeto modelo .NET é a referência.** Arquitetura, camadas, nomes, bibliotecas e padrão de testes seguem o projeto modelo indicado em `.specify/extensions/mia-migration/mia-migration-config.yml`. Na dúvida, copie o padrão dele em vez de inventar um. Divergência só com decisão registrada no plano.
4. **Nada muda em silêncio.** O comportamento do legado só muda quando o de/para diz "migra com mudança" ou "defeito corrigido".
5. **Nenhum segredo** (connection string, senha, token, chave) vai para código, specs, testes ou documentos.

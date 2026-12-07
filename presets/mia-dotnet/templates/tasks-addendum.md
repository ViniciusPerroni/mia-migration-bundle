## Tarefas obrigatórias de migração (preset mia-dotnet)

- [ ] Implementar a carga de dados conforme a seção "Carga de dados do legado" do plano (se estiver como "Não se aplica", não criar esta tarefa)
- [ ] Para cada item de "Precisa dar igual ao legado", escrever um teste automatizado que compare com a saída do legado, no framework de testes do projeto modelo
- [ ] Para cada "Diferença aprovada", escrever um teste com o comportamento novo esperado
- [ ] Conferir que nenhum item com destino "Não migra" foi implementado
- [ ] Antes do primeiro commit, instalar o hook `pre-commit` do mia-migration: `.specify/extensions/mia-migration/scripts/pre-commit`
- [ ] Ler todo valor sensível de variável de ambiente ou cofre, conforme a seção "Segredos e dados sensíveis" do plano
- [ ] Criar o arquivo de exemplo sem valores e incluir os arquivos locais no `.gitignore`
- [ ] Conferir que nenhum segredo ou dado de infraestrutura está em código, configuração versionada, testes ou documentos
- [ ] Ao final de cada etapa, conferir que o legado e o projeto modelo não foram alterados (`git --no-optional-locks status --porcelain` em cada um)

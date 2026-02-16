# Diretrizes de Commit (Conventional Commits)

Este documento descreve o formato e as práticas recomendadas para mensagens de commit.

Observação: este arquivo explica o propósito de cada seção e mostra exemplos comentados — útil para leitura rápida. Para um manual mais detalhado, veja `wiki/Commits.md`.

Formato

- Cabeçalho: `tipo(escopo): descrição curta`
	- Explicação: o cabeçalho deve ser curto (≈50 caracteres) e resumir a mudança.
- Corpo (opcional): descrição mais longa, linhas de ~72 caracteres.
	- Explicação: use o corpo para contexto, motivações e detalhes que ajudem revisores.
- Footer (opcional): referências a issues e breaking changes.
	- Explicação: use `Closes #NNN` para fechar issues automaticamente; use `BREAKING CHANGE:` para mudanças incompatíveis.

Tipos comuns (cada tipo mostra quando deve ser usado)

- `feat`: nova funcionalidade — use quando adicionar comportamento novo.
- `fix`: correção de bug — use para correções que alteram comportamento.
- `docs`: alterações na documentação — não afeta código.
- `style`: formatação apenas (espaços, ponto-e-vírgula) — sem mudança na lógica.
- `refactor`: refatoração de código — altera estrutura sem mudar comportamento.
- `perf`: melhoria de performance — otimizações.
- `test`: adicionar/ajustar testes — alterações apenas em testes.
- `chore`: tarefas de manutenção — scripts, dependências, etc.
- `ci`: alterações em CI/CD — workflows e configuração de CI.
- `build`: alterações no processo de build — build scripts, config.
- `revert`: reverte um commit anterior — use `revert: <mensagem>`.

Escopo

O `escopo` é opcional e indica a área afetada: `feat(api): ...`, `fix(ui): ...`.
	- Explicação: use escopos quando a base de código tem vários submódulos ou áreas claras.

Exemplos válidos (comentados)

- `feat(auth): adicionar suporte a OAuth2`  --> adiciona nova feature na área `auth`
- `fix(api): tratar resposta nula no endpoint /users`  --> correção na API que evita crashes
- `docs(readme): atualizar instruções de setup`  --> atualização de documentação apenas

Breaking changes

Use o footer com `BREAKING CHANGE:` seguido da descrição e versão se aplicável.
	- Explicação: documente o impacto e passos de migração no texto do breaking change.

Referenciando issues

Use `Fixes #123` ou `Closes #123` no footer para fechar issues automaticamente ao merge.

Ferramentas recomendadas

- `commitlint` com `@commitlint/config-conventional` para lint de commits.
- `husky` para instalar hooks locais (`commit-msg`).

Modelo rápido (exemplo comentado)

```
tipo(escopo): descrição curta

Descrição opcional mais longa explicando o porquê da mudança.

BREAKING CHANGE: descrição da quebra (opcional)
Fixes #123
```

<!-- Manual completo de commits. Use este arquivo como ponto central para o
	manual que também está disponível em `wiki/Commits.md`. -->

# Manual Completo de Commits

Este arquivo é o começo do manual detalhado. Aqui documentaremos:

- Regras completas de `Conventional Commits` com exemplos por tipo.
- Integração com ferramentas (commitlint, husky, CI).
- Exemplo de processos de revisão e releases.
---

1) Tipos e significado

- `feat`: introduz uma nova funcionalidade
- `fix`: corrige um bug
- `docs`: documentação
- `style`: mudanças que não afetam o código (espaçamento, formatação)
- `refactor`: alterações internas sem mudar comportamento
- `perf`: melhorias de performance
- `test`: adição/alteração de testes
- `chore`: tarefas de manutenção

2) Regras detalhadas

- Cabeçalho: `tipo(escopo): descrição curta` onde `descrição curta` não termina com `.`
- Corpo: explique motivo e contexto
- Footer: `BREAKING CHANGE:` e `Closes #123`

3) Integração com CI

- Incluir job de commitlint em PRs (já presente em `.github/workflows/commitlint.yml`).

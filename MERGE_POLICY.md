# Política de Merge e Branches

Este arquivo descreve a política de branches e o fluxo de merge recomendado.

Objetivo

- Manter histórico limpo e garantir que mudanças passem por revisão e CI.

Branches (explicação)

- `main` — branch protegida: sempre estável; alterações somente via PRs aprovados.
	- Explicação: configure proteções de branch no GitHub (revisões, status checks).
- `develop` (opcional) — integração contínua antes do release.
- `feature/*` — novas funcionalidades; crie a partir de `main`.
- `fix/*` — correções de bugs.
- `hotfix/*` — correções críticas aplicadas diretamente sobre `main` quando necessário.

Fluxo de trabalho (passo a passo)

1. Crie uma branch a partir de `main`: `feature/minha-funcionalidade`.
	 - Explicação: garanta que `main` esteja atualizada antes de criar a branch.
2. Faça commits seguindo as diretrizes (Conventional Commits).
3. Abra um Pull Request descrevendo o que foi feito e linkando issues.
4. Pelo menos 1 (ou 2) aprovadores são necessários; confirme que CI passou.
5. Prefira `Squash and merge` para commits pequenos e quando quiser um histórico linear.
6. Use `Rebase and merge` quando quiser preservar commits atômicos de feature.

Regras de proteção para `main` (sugestões)

- Requerer Pull Request para merges.
- Requerer status checks (CI) passando.
- Requerer aprovação de revisores.
- Opcional: exigir que a branch esteja atualizada com `main` antes do merge.

Conflitos

- Resolva conflitos localmente e reenvie a branch. Não fazer merges diretos em `main` sem PR.

# Exemplos Reais de Commits (comentados)

Este arquivo mostra exemplos práticos de mensagens de commit seguindo Conventional Commits,
com explicações sobre cada linha.

---

1) Nova funcionalidade

```
feat(auth): adicionar suporte a OAuth2

Implementa fluxo de login via OAuth2 usando provedores X e Y.

Fixes #42
```

- `feat(auth): adicionar suporte a OAuth2` — tipo `feat` (feature), escopo `auth` e descrição curta.
- Corpo: explica o que foi implementado e o motivo.
- `Fixes #42` — refere-se à issue relacionada; ao merge, o GitHub fecha a issue.

---

2) Correção de bug

```
fix(api): tratar null pointer em /users

Corrige erro quando a lista de usuários é nula.
```

- `fix(api): ...` — tipo `fix`, escopo `api`.
- Corpo: descreve a correção em uma frase curta.

---

3) Breaking change

```
refactor(db): alterar schema de users

BREAKING CHANGE: campo `email` agora é obrigatório e formatado.
```

- Aqui é obrigatório documentar impacto e passos de migração no `BREAKING CHANGE:`.

---

4) Revert

```
revert: feat(auth): adicionar suporte a OAuth2

This reverts commit abc1234.
```

- Use `revert:` para indicar que a mudança desfaz um commit anterior; inclua referência ao SHA.

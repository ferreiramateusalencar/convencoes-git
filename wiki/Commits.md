# Commits — Guia Completo

Esta página é o manual detalhado para escrever mensagens de commit consistentes e úteis.

1) Estrutura da mensagem

- **Cabeçalho**: `tipo(escopo): descrição curta`
  - `tipo`: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`, `ci`, `build`, `revert`
  - `escopo` (opcional): área do código afetada, ex.: `auth`, `api`, `ui`
  - `descrição curta`: 50 caracteres aproximados, não terminar com ponto final.

- **Corpo** (opcional): explique o *porquê* da mudança, contexto e alternativas consideradas. Quebre linhas em ~72 caracteres.

- **Footer** (opcional): referências a issues (`Closes #123`) e `BREAKING CHANGE:` seguido da descrição.

2) Exemplos

```
feat(auth): adicionar suporte a OAuth2

Implementa o fluxo OAuth2 com provedores X e Y. Mantém compatibilidade
com os tokens existentes e adiciona testes end-to-end.

Closes #42
```

```
fix(api): tratar resposta nula em /users

Corrige NullPointer quando a API retorna `null` para lista de usuários.
```

3) Breaking changes

Use o footer com `BREAKING CHANGE:` e descreva migração necessária. Exemplo:

```
refactor(db): alterar schema de users

BREAKING CHANGE: campo `email` agora é obrigatório. Atualizar scripts de
migração antes de aplicar.
```

4) Ferramentas e integração

- `commitlint` com `@commitlint/config-conventional`: valida mensagens no CI.
- `husky`: instala hooks locais (`commit-msg`) que chamam `commitlint`.
- Arquivo de configuração: `commitlint.config.js` (baseado em `@commitlint/config-conventional`).

Instalação rápida (local)

```bash
npm install --save-dev husky @commitlint/cli @commitlint/config-conventional
npx husky install
npx husky add .husky/commit-msg "npx --no-install commitlint --edit $1"
```

5) Boas práticas

- Faça commits pequenos e atômicos.
- Prefira mensagens que expliquem motivo, não só o que foi feito.
- Use `scope` quando fizer sentido para facilitar pesquisa.

6) FAQ rápido

- P: Posso usar mais de um tipo no mesmo commit? R: Não — use commits separados para responsabilidades distintas.
- P: Como escrever messages para merges? R: No caso de squash merge, a mensagem final deve seguir o padrão.

Links relacionados
- `COMMIT_GUIDELINES.md` — versão curta no repositório
- `COMMIT_EXAMPLES.md` — exemplos práticos

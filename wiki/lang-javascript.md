# JavaScript / TypeScript — Convenções e notas específicas

Esta página lista convenções recomendadas para projetos em JavaScript/TypeScript no GitHub.

1) `.gitignore` recomendado

- Ignorar `node_modules/` e arquivos de build (`dist/`, `build/`).
- Ignorar arquivos de IDE/Editor e variáveis de ambiente.

2) Mensagens de commit e `scope`

- Escopos comuns: `cli`, `api`, `ui`, `build`, `deps`.
- Exemplos: `feat(api): adicionar endpoint /status`, `chore(deps): atualizar lodash`.

3) CI e testes

- Rodar `npm ci` + `npm test` no CI.
- Validar `lint` (ESLint) e `typecheck` (TypeScript) antes do merge.

4) Releases

- Recomendo `semantic-release` para gerar changelogs automaticamente com base em Conventional Commits.

Referências
- https://github.com/github/gitignore/blob/main/Node.gitignore

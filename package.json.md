# `package.json` — explicação dos campos

Este arquivo descreve dependências de desenvolvimento e scripts usados neste projeto.

- `name`: nome do pacote (não é publicado)
- `version`: versão do projeto
- `private`: marcado como `true` para evitar publicação acidental no npm
- `devDependencies`: ferramentas de desenvolvimento
  - `@commitlint/cli`: CLI para validar mensagens de commit
  - `@commitlint/config-conventional`: regras baseadas em Conventional Commits
  - `husky`: gerenciador de hooks Git
- `scripts`:
  - `prepare`: comando executado após `npm install` para instalar `husky`
  - `commitlint`: atalho para verificar versão do commitlint (útil em CI)

Observação: JSON não aceita comentários; por isso fornecemos este arquivo explicativo em Markdown.

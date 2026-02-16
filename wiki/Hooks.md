# Hooks — Validação Local e Gerenciamento com Husky

Esta página explica como usar hooks Git para aplicar validações locais (ex.: lint de commit).

1) Hook simples incluído

- Arquivo de exemplo: `hooks/commit-msg` — script shell que valida formato conventional commits.
- Instalação manual (copiar para `.git/hooks/`):

```bash
cp hooks/commit-msg .git/hooks/commit-msg
chmod +x .git/hooks/commit-msg
```

2) Usando `husky` (recomendado)

Instale dependências e configure o hook para chamar `commitlint`:

```bash
npm install --save-dev husky @commitlint/cli @commitlint/config-conventional
npx husky install
npx husky add .husky/commit-msg "npx --no-install commitlint --edit $1"
```

3) Exemplo de `commit-msg` com `commitlint`

- O hook deve chamar: `npx --no-install commitlint --edit $1`

4) Boas práticas

- Mantenha hooks simples e rápidos para não bloquear o fluxo de trabalho.
- Use hooks para qualidade (lint, testes rápidos), não para longas pipelines.

5) Resolução de problemas

- Se o hook falhar localmente, verifique permissões (`chmod +x`) e PATH.
- Para equipes Windows, prefira scripts que funcionem em cross-platform ou instruções via `husky`.

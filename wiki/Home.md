# Wiki — Convenções Git

Bem-vindo à Wiki do repositório de `convencoes-git`. Esta Wiki contém o manual completo e páginas de referência para padronizar uso de Git/GitHub na sua equipe.

Páginas principais
- **Commits** — Guia completo e exemplos detalhados sobre mensagens de commit e integração com ferramentas.
- **Hooks** — Como usar hooks locais e `husky` para validar commits automaticamente.
- **CI/CD** — Exemplos de workflows (commitlint, testes, release) e práticas recomendadas.
- **Exemplos** — Commits e PRs reais exemplificando boas práticas.

Como usar

- Leia primeiro `Commits` para entender o padrão de mensagens.
- Siga `Hooks` para configurar validação local (ou use `husky`).
- Garanta que a pipeline em `CI/CD` valide commits e testes antes do merge.

 Links rápidos no repositório
 - `COMMIT_GUIDELINES.md` — versão concisa do guia de commits
 - `.github/workflows/commitlint.yml` — workflow de exemplo para lint de commits
 - `hooks/commit-msg` — exemplo de hook de validação

 Páginas por linguagem
 - JavaScript / TypeScript: `wiki/lang-javascript.md`
 - Python: `wiki/lang-python.md`
 - Java: `wiki/lang-java.md`
 - Go: `wiki/lang-go.md`
 - C# / .NET: `wiki/lang-csharp.md`
 - Ruby: `wiki/lang-ruby.md`
 - PHP: `wiki/lang-php.md`
 - Rust: `wiki/lang-rust.md`

 Quer que eu publique estas páginas como Wiki do GitHub automaticamente (criar páginas na seção Wiki)? Posso orientar os passos ou gerar um script que use a API do GitHub.

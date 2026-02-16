# Go — Convenções e notas específicas

1) `.gitignore` recomendado

- Ignorar `bin/`, `pkg/`, `vendor/` (se aplicável) e arquivos temporários.

2) Mensagens de commit e `scope`

- Escopos comuns: `cmd`, `pkg`, `internal`, `deps`.

3) CI e testes

- Rodar `go test ./...` e `go vet` no CI.

Referências
- https://github.com/github/gitignore/blob/main/Go.gitignore

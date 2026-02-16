# C# / .NET — Convenções e notas específicas

1) `.gitignore` recomendado

- Ignorar `bin/`, `obj/`, `*.user`, `.vs/` e pacotes NuGet locais.

2) Mensagens de commit e `scope`

- Escopos comuns: `api`, `core`, `ui`, `tests`, `build`.

3) CI e testes

- Usar GitHub Actions com imagem `windows-latest` ou `ubuntu-latest` conforme necessidade.
- Rodar `dotnet restore`, `dotnet build` e `dotnet test` no CI.

Referências
- https://github.com/github/gitignore/blob/main/VisualStudio.gitignore

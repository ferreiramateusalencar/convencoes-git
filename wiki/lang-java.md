# Java — Convenções e notas específicas

1) `.gitignore` recomendado

- Ignorar `target/`, `*.class` e arquivos de IDE (Eclipse/IntelliJ).

2) Mensagens de commit e `scope`

- Escopos comuns: `core`, `api`, `service`, `build`, `deps`.

3) CI e testes

- Rodar `mvn -B -DskipTests=false test` ou `gradle test` no CI.

Referências
- https://github.com/github/gitignore/blob/main/Java.gitignore

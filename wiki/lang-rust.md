# Rust — Convenções e notas específicas

1) `.gitignore` recomendado

- Ignorar `target/`, `**/*.rs.bk`, e arquivos de IDE.

2) Mensagens de commit e `scope`

- Escopos comuns: `crate`, `cli`, `lib`, `tests`.

3) CI e testes

- Usar `cargo test`, `cargo fmt -- --check` e `cargo clippy` no CI.

Referências
- https://github.com/github/gitignore/blob/main/Rust.gitignore

# CI/CD — Validação em Pull Requests e Exemplo de Workflows

Esta página lista práticas e exemplos para integrar validações em CI/CD.

1) Objetivos

- Validar mensagens de commit (`commitlint`).
- Rodar testes automatizados.
- Garantir qualidade antes do merge.

2) Exemplo: workflow de commitlint (já presente)

- Local: `.github/workflows/commitlint.yml` — roda em PRs e valida mensagens de commit usando `@commitlint/cli`.

3) Exemplo de pipeline recomendada

- `commitlint` (lint de commits)
- `install` (instala dependências)
- `lint` (checagens de estilo)
- `test` (testes automatizados)
- `build` (opcional)

4) Exemplo simplificado de job para testes (yaml)

```yaml
name: CI
on: [pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Setup Node
        uses: actions/setup-node@v4
        with: { node-version: '18' }
      - run: npm ci
      - run: npm test
```

5) Recomendações de proteção de branch

- Requerer PRs para `main`.
- Requerer status checks (CI) passando.
- Requerer revisão de pelo menos 1-2 revisores.

6) Releases automáticos (opcional)

- Use ferramentas como `semantic-release` para gerar changelogs e publicar automaticamente quando PRs com `feat`/`fix` são merged.

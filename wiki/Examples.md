# Exemplos — Commits e Pull Requests

Exemplos reais para servir de guia quando for escrever commits e PRs.

1) Commit de feature pequeno

```
feat(ui): adicionar botão de exportar

Adiciona botão de exportação na tela de relatórios. O botão usa o mesmo
estilo do restante da aplicação e dispara evento `export:csv`.
```

2) Commit de correção

```
fix(api): tratar erro 500 em /reports

Corrige tratamento quando o serviço externo retorna 500. Agora retorna
uma mensagem amigável para o usuário e registra no Sentry.
```

3) Pull Request bem descrito

Título do PR: `feat(auth): adicionar login via Google`

Descrição do PR:

- **O que:** Adiciona fluxo de login via Google usando OAuth2.
- **Por quê:** Facilita onboarding de novos usuários.
- **Como testar:** 1) Iniciar app; 2) Clicar em "Login com Google"; 3) Confirmar login.
- **Checklist:** testes/ docs/ revisão.

4) Mensagem de Merge (quando fizer squash)

```
feat(auth): adicionar login via Google

Adiciona suporte ao login com Google e atualiza README com instruções de
configuração.

Closes #99
```

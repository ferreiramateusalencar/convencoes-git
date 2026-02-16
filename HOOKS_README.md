<!-- Descrição dos hooks disponíveis e instruções de instalação manual. -->

# Hooks disponíveis

- `hooks/commit-msg` — valida o formato da mensagem de commit (Conventional Commits)

Instalação manual:

```bash
cp hooks/commit-msg .git/hooks/commit-msg
chmod +x .git/hooks/commit-msg
```

Ou use `husky` para gerenciar hooks automaticamente.

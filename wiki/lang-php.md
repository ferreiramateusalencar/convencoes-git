# PHP — Convenções e notas específicas

1) `.gitignore` recomendado

- Ignorar `vendor/`, `composer.lock` (dependendo do workflow), caches e logs.

2) Mensagens de commit e `scope`

- Escopos comuns: `src`, `web`, `tests`, `deps`.

3) CI e testes

- Rodar `composer install` e `vendor/bin/phpunit` no CI.

Referências
- https://github.com/github/gitignore/blob/main/PHP.gitignore

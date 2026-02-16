# Python — Convenções e notas específicas

1) `.gitignore` recomendado

- Ignorar `__pycache__/`, `venv/`, `build/`, `dist/` e caches.

2) Mensagens de commit e `scope`

- Escopos comuns: `app`, `cli`, `api`, `tests`, `deps`.

3) CI e testes

- Rodar `pip install -r requirements.txt` e `pytest` no CI.
- Verificar `flake8`/`pylint` e `mypy` quando aplicável.

Referências
- https://github.com/github/gitignore/blob/main/Python.gitignore
# Python — Convenções e notas específicas

1) `.gitignore` recomendado

- Ignorar `venv/`, `__pycache__/`, arquivos `.pyc`, `.pytest_cache/` e diretórios de build.

2) Mensagens de commit e `scope`

- Escopos comuns: `cli`, `api`, `tests`, `deps`, `infra`.

3) CI e testes

- Rodar `pip install -r requirements.txt` (ou `poetry install`) e `pytest` no CI.
- Rodar `flake8` e `mypy` quando aplicável.

Referências
- https://github.com/github/gitignore/blob/main/Python.gitignore

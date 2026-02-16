# Publicar Wiki - instruções

Estes scripts ajudam a publicar as páginas locais (`wiki/`) na Wiki do GitHub.

Requisitos
- `git` instalado e em PATH.
- Ter um token com permissão `repo` (ou `public_repo` para repositórios públicos).
- `rsync` para o script `publish_wiki.sh` (disponível no Git Bash / Linux / macOS).

Variáveis de ambiente
- `GITHUB_TOKEN` — token de acesso (ex.: GH_PAT)
- `GITHUB_OWNER` — dono do repositório (usuário ou organização)
- `GITHUB_REPO` — nome do repositório (ex.: convencoes-git)
- `GIT_AUTHOR_NAME` (opcional) — nome do autor do commit
- `GIT_AUTHOR_EMAIL` (opcional) — email do autor do commit

Uso (Bash)

```bash
export GITHUB_TOKEN="ghp_xxx"
export GITHUB_OWNER="ferreiramateusalencar"
export GITHUB_REPO="convencoes-git"
./scripts/publish_wiki.sh
```

Uso (PowerShell)

```powershell
$env:GITHUB_TOKEN = 'ghp_xxx'
$env:GITHUB_OWNER = 'ferreiramateusalencar'
$env:GITHUB_REPO  = 'convencoes-git'
.\scripts\publish_wiki.ps1
```

Segurança
- Não coloque tokens diretamente em arquivos versionados. Prefira variáveis de ambiente ou secrets do CI.

Automação (opcional)
- Você pode adicionar um workflow que, quando arquivos em `wiki/` mudarem na `main`, execute este script em uma runner e publique a Wiki automaticamente usando um token de deploy salvo em `Secrets`.

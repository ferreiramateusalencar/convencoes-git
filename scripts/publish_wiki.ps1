<#
publish_wiki.ps1
Script PowerShell para publicar o conteúdo da pasta 'wiki/' na Wiki do GitHub.
Uso (PowerShell):
  $env:GITHUB_TOKEN = '<token>'
  $env:GITHUB_OWNER = 'owner'
  $env:GITHUB_REPO  = 'repo'
  .\scripts\publish_wiki.ps1
#>

Param()

if (-not $env:GITHUB_TOKEN -or -not $env:GITHUB_OWNER -or -not $env:GITHUB_REPO) {
    Write-Error "ERRO: defina GITHUB_TOKEN, GITHUB_OWNER e GITHUB_REPO como variáveis de ambiente"
    exit 1
}

$wikiSrc = Join-Path $PSScriptRoot "..\wiki"
if (-not (Test-Path $wikiSrc)) {
    Write-Error "ERRO: pasta 'wiki/' não encontrada. Crie suas páginas em 'wiki/'"
    exit 1
}

$tmpDir = Join-Path $env:TEMP ([System.Guid]::NewGuid().ToString())
New-Item -ItemType Directory -Path $tmpDir | Out-Null

$remoteUrl = "https://$($env:GITHUB_TOKEN)@github.com/$($env:GITHUB_OWNER)/$($env:GITHUB_REPO).wiki.git"
Write-Host "Clonando $remoteUrl para $tmpDir"
git clone $remoteUrl $tmpDir

# Copiar arquivos (exclui .git)
Write-Host "Sincronizando páginas da wiki..."
Get-ChildItem -Path $wikiSrc -Recurse | ForEach-Object {
    $target = $_.FullName.Replace($wikiSrc, $tmpDir)
    <#
    publish_wiki.ps1
    Script PowerShell para publicar o conteúdo da pasta 'wiki/' na Wiki do GitHub.
    Uso (PowerShell):
      $env:GITHUB_TOKEN = '<token>'
      $env:GITHUB_OWNER = 'owner'
      $env:GITHUB_REPO  = 'repo'
      .\scripts\publish_wiki.ps1
    #>

    Param()

    # Verifica variáveis de ambiente necessárias
    if (-not $env:GITHUB_TOKEN -or -not $env:GITHUB_OWNER -or -not $env:GITHUB_REPO) {
        Write-Error "ERRO: defina GITHUB_TOKEN, GITHUB_OWNER e GITHUB_REPO como variáveis de ambiente"
        exit 1
    }

    $wikiSrc = Join-Path $PSScriptRoot "..\wiki"
    if (-not (Test-Path $wikiSrc)) {
        Write-Error "ERRO: pasta 'wiki/' não encontrada. Crie suas páginas em 'wiki/'"
        exit 1
    }

    # Diretório temporário para clonar a wiki remota
    $tmpDir = Join-Path $env:TEMP ([System.Guid]::NewGuid().ToString())
    New-Item -ItemType Directory -Path $tmpDir | Out-Null

    $remoteUrl = "https://$($env:GITHUB_TOKEN)@github.com/$($env:GITHUB_OWNER)/$($env:GITHUB_REPO).wiki.git"
    Write-Host "Clonando $remoteUrl para $tmpDir"
    git clone $remoteUrl $tmpDir

    # Copiar arquivos (exclui .git)
    Write-Host "Sincronizando páginas da wiki..."
    Get-ChildItem -Path $wikiSrc -Recurse | ForEach-Object {
        $target = $_.FullName.Replace($wikiSrc, $tmpDir)
        if ($_.PSIsContainer) {
            if (-not (Test-Path $target)) { New-Item -ItemType Directory -Path $target | Out-Null }
        } else {
            Copy-Item -Path $_.FullName -Destination $target -Force
        }
    }

    Set-Location $tmpDir

    # Configurar autor do commit (opcional)
    if ($env:GIT_AUTHOR_NAME) { git config user.name $env:GIT_AUTHOR_NAME }
    if ($env:GIT_AUTHOR_EMAIL) { git config user.email $env:GIT_AUTHOR_EMAIL }

    # Se houver alterações, commita e envia
    $status = git status --porcelain
    if ($status) {
        git add -A
        git commit -m "docs(wiki): atualiza páginas da Wiki"
        Write-Host "Enviando alterações para a Wiki remota..."
        git push origin HEAD
        Write-Host "Wiki publicada com sucesso."
    } else {
        Write-Host "Sem alterações para publicar."
    }

    # Limpeza
    Set-Location $PSScriptRoot
    Remove-Item -Recurse -Force $tmpDir

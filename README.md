# Convenções Git - Caderno de Bolso

Este repositório contém convenções e padrões para uso com Git e GitHub, focado especialmente em mensagens de commit, fluxo de merge, templates e automações. Use o `README.md` como um caderno de bolso: rápido, prático e com exemplos.


Links rápidos
- **Guia de commits:** [COMMIT_GUIDELINES.md](COMMIT_GUIDELINES.md)
- **Exemplos reais:** [COMMIT_EXAMPLES.md](COMMIT_EXAMPLES.md)
- **Política de merge:** [MERGE_POLICY.md](MERGE_POLICY.md)
- **Templates:** [.github/ISSUE_TEMPLATE/](.github/ISSUE_TEMPLATE/) e [.github/PULL_REQUEST_TEMPLATE.md](.github/PULL_REQUEST_TEMPLATE.md)

Breve explicação do repositório

Este repositório contém convenções, templates e automações para uso de Git/GitHub. Cada arquivo no repositório possui explicações e comentários que descrevem o objetivo do arquivo e o papel de cada trecho relevante. A documentação mais completa está na Wiki do projeto.

Wiki (manuais completos)
- Página inicial: `wiki/Home.md` — visão geral e links.
- Commits: `wiki/Commits.md` — manual detalhado para mensagens de commit.
- Hooks: `wiki/Hooks.md` — instalação e boas práticas.
- CI/CD: `wiki/CI-CD.md` — exemplos de workflows.
- Exemplos: `wiki/Examples.md` — exemplos reais.
- Convenções por linguagem: `wiki/lang-*.md` (JavaScript, TypeScript, Python, Java, Go, C#, Ruby, PHP, Rust)

Onde procurar comentários nos arquivos

- Arquivos de configuração (ex.: `commitlint.config.js`) têm comentários explicando opções.
- Scripts (ex.: `scripts/publish_wiki.sh`, `scripts/publish_wiki.ps1`) incluem comentários linha-a-linha explicando cada etapa.
- Arquivos que não aceitam comentários (ex.: `package.json`) possuem um arquivo companion `package.json.md` que explica cada campo.

Arquivos principais do repositório (resumo rápido)

- `README.md`: caderno de bolso, resumo e links rápidos para a Wiki.
- `COMMIT_GUIDELINES.md`: diretrizes concisas sobre mensagens de commit.
- `COMMIT_GUIDELINES_FULL.md`: manual mais detalhado (início do conteúdo do manual).
- `COMMIT_EXAMPLES.md`: exemplos práticos de commits com comentários.
- `MERGE_POLICY.md`: política de branches e merges.
- `.gitignore` / `.gitattributes`: arquivos de configuração com comentários explicando cada parte.
- `hooks/commit-msg`: hook de exemplo para validar mensagens de commit localmente.
- `package.json` + `package.json.md`: dependências dev e explicação em `package.json.md`.
- `.github/workflows/`: workflows de CI e publicação automática da Wiki.
- `scripts/publish_wiki.*`: scripts para publicar o conteúdo de `wiki/` na Wiki do GitHub.
- `wiki/`: páginas de documentação que podem ser publicadas na Wiki do repositório.
- `gitignore_templates/`: exemplos de `.gitignore` por linguagem (Node, Python, Java, Go, C#, Ruby, PHP, Rust, TypeScript).

Como usar os templates de `.gitignore`

Se quiser começar rapidamente com um `.gitignore` para sua linguagem, copie o template correspondente do diretório `gitignore_templates/` para o root do projeto.

Bash (Linux / macOS / Git Bash):

```bash
# Exemplo: copiar template Node para o root
cp gitignore_templates/Node.gitignore .gitignore
```
 
## Padrões de commits 📜

De acordo com a documentação do **[Conventional Commits](https://www.conventionalcommits.org/pt-br)**, commits semânticos são uma convenção simples para ser utilizada nas mensagens de commit. Essa convenção define um conjunto de regras para criar um histórico de commit explícito, o que facilita a criação de ferramentas automatizadas.

Esses commits auxiliarão você e sua equipe a entenderem de forma facilitada quais alterações foram realizadas no trecho de código que foi commitado.

Essa identificação ocorre por meio de uma palavra e emoji que identifica se aquele commit realizado se trata de uma alteração de código, atualização de pacotes, documentação, alteração de visual, teste...

## Tipo e descrição 🦄

O commit semântico possui os elementos estruturais abaixo (tipos), que informam a intenção do seu commit ao utilizador(a) de seu código.

- `feat`- Commits do tipo feat indicam que seu trecho de código está incluindo um **novo recurso** (se relaciona com o MINOR do versionamento semântico).

- `fix` - Commits do tipo fix indicam que seu trecho de código commitado está **solucionando um problema** (bug fix), (se relaciona com o PATCH do versionamento semântico).

- `docs` - Commits do tipo docs indicam que houveram **mudanças na documentação**, como por exemplo no Readme do seu repositório. (Não inclui alterações em código).

- `test` - Commits do tipo test são utilizados quando são realizadas **alterações em testes**, seja criando, alterando ou excluindo testes unitários. (Não inclui alterações em código)

- `build` - Commits do tipo build são utilizados quando são realizadas modificações em **arquivos de build e dependências**.

- `perf` - Commits do tipo perf servem para identificar quaisquer alterações de código que estejam relacionadas a **performance**.

- `style` - Commits do tipo style indicam que houveram alterações referentes a **formatações de código**, semicolons, trailing spaces, lint... (Não inclui alterações em código).

- `refactor` - Commits do tipo refactor referem-se a mudanças devido a **refatorações que não alterem sua funcionalidade**, como por exemplo, uma alteração no formato como é processada determinada parte da tela, mas que manteve a mesma funcionalidade, ou melhorias de performance devido a um code review.

- `chore` - Commits do tipo chore indicam **atualizações de tarefas** de build, configurações de administrador, pacotes... como por exemplo adicionar um pacote no gitignore. (Não inclui alterações em código)

- `ci` - Commits do tipo ci indicam mudanças relacionadas a **integração contínua** (_continuous integration_).

- `raw` - Commits do tipo raw indicam mudanças relacionadas a arquivos de configurações, dados, features, parâmetros.

- `cleanup` - Commits do tipo cleanup são utilizados para remover código comentado, trechos desnecessários ou qualquer outra forma de limpeza do código-fonte, visando aprimorar sua legibilidade e manutenibilidade.

- `remove` - Commits do tipo remove indicam a exclusão de arquivos, diretórios ou funcionalidades obsoletas ou não utilizadas, reduzindo o tamanho e a complexidade do projeto e mantendo-o mais organizado.

## 🛠️ Como instalar o arquivo `commit-msg.sh` para validar mensagens de commits com conventional commits

### Passo 1: Certifique-se de que o Git está instalado 🌟

Antes de tudo, verifique se o Git está instalado na sua máquina. Abra o terminal e execute:

```bash
git --version
```

Se você receber uma versão do Git como resposta, está tudo certo! Caso contrário, baixe e instale o Git aqui: [Git Downloads](https://git-scm.com/downloads).

### Passo 2: Localize o arquivo `commit-msg.sh` 📂

O arquivo `commit-msg.sh` deve estar disponível no repositório do seu projeto ou em um diretório específico. Certifique-se de que ele está acessível. Se não estiver, faça o download ou clone o repositório onde ele está localizado.

Por exemplo:

```bash
git clone https://github.com/seu-repositorio/projeto.git
cd projeto
```

### Passo 3: Crie o diretório `.git/hooks` (se ainda não existir) 📁

Os hooks do Git ficam no diretório `.git/hooks`. Verifique se ele existe no seu projeto:

```bash
ls -la .git/hooks
```

Se o diretório não existir, crie-o:

```bash
mkdir -p .git/hooks
```

### Passo 4: Copie o arquivo `commit-msg.sh` para o diretório `.git/hooks` 📋

Copie o arquivo `commit-msg.sh` para o diretório `.git/hooks` e renomeie-o para `commit-msg` (sem extensão):

```bash
cp caminho/para/commit-msg.sh .git/hooks/commit-msg
```

> **Nota:** Substitua `caminho/para/commit-msg.sh` pelo caminho real do arquivo.

### Passo 5: Dê permissão de execução ao script ✅

Para que o Git possa executar o script, você precisa dar permissão de execução:

```bash
chmod +x .git/hooks/commit-msg
```

### Passo 6: Teste o hook de commit 💻

Agora, tente fazer um commit no seu projeto. Por exemplo:

```bash
git add .
git commit -m "feat: adicionar funcionalidade xyz"
```

Se a mensagem de commit seguir o padrão **Conventional Commits**, o commit será aceito. Caso contrário, o hook irá bloquear o commit e exibir uma mensagem de erro.

### Passo 7: Personalize o script (opcional) 🎨

Se necessário, abra o arquivo `.git/hooks/commit-msg` em um editor de texto e personalize as regras de validação para atender às necessidades do seu projeto.

## Recomendações 🎉

- Adicione um tipo consistente com o título do conteúdo.
- Recomendamos que na primeira linha deve ter no máximo 4 palavras.
- Para descrever com detalhes, usar a descrição do commit.
- Usar um emoji no início da mensagem de commit representando sobre o commit.
- Os links precisam ser adicionados em sua forma mais autêntica, ou seja: sem encurtadores de link e links afiliados.

## Complementos de commits 💻

- **Rodapé:** informação sobre o revisor e número do card no Trello ou Jira. Exemplo: Reviewed-by: Elisandro Mello Refs #133
- **Corpo:** descrições mais precisas do que está contido no commit, apresentando impactos e os motivos pelos quais foram empregadas as alterações no código, como também instruções essenciais para intervenções futuras. Exemplo: see the issue for details on typos fixed.
- **Descrições:** uma descrição sucinta da mudança. Exemplo: correct minor typos in code

## Padrões de emojis 💈

<table>
	<thead>
		<tr>
			<th>Tipo do commit</th>
			<th>Emoji</th>
			<th>Palavra-chave</th>
		</tr>
	</thead>
 <tbody>
		<tr>
			<td>Acessibilidade</td>
			<td>♿ <code>:wheelchair:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Adicionando um teste</td>
			<td>✅ <code>:white_check_mark:</code></td>
			<td><code>test</code></td>
		</tr>
		<tr>
			<td>Atualizando a versão de um submódulo</td>
			<td>⬆️ <code>:arrow_up:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Retrocedendo a versão de um submódulo</td>
			<td>⬇️ <code>:arrow_down:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Adicionando uma dependência</td>
			<td>➕ <code>:heavy_plus_sign:</code></td>
			<td><code>build</code></td>
		</tr>
		<tr>
			<td>Alterações de revisão de código</td>
			<td>👌 <code>:ok_hand:</code></td>
			<td><code>style</code></td>
		</tr>
		<tr>
			<td>Animações e transições</td>
			<td>💫 <code>:dizzy:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Bugfix</td>
			<td>🐛 <code>:bug:</code></td>
			<td><code>fix</code></td>
		</tr>
		<tr>
			<td>Comentários</td>
			<td>💡 <code>:bulb:</code></td>
			<td><code>docs</code></td>
		</tr>
		<tr>
			<td>Commit inicial</td>
			<td>🎉 <code>:tada:</code></td>
			<td><code>init</code></td>
		</tr>
		<tr>
			<td>Configuração</td>
			<td>🔧 <code>:wrench:</code></td>
			<td><code>chore</code></td>
		</tr>
		<tr>
			<td>Deploy</td>
			<td>🚀 <code>:rocket:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Documentação</td>
			<td>📚 <code>:books:</code></td>
			<td><code>docs</code></td>
		</tr>
		<tr>
			<td>Em progresso</td>
			<td>🚧 <code>:construction:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Estilização de interface</td>
			<td>💄 <code>:lipstick:</code></td>
			<td><code>feat</code></td>
		</tr>
		<tr>
			<td>Infraestrutura</td>
			<td>🧱 <code>:bricks:</code></td>
			<td><code>ci</code></td>
		</tr>
		<tr>
			<td>Lista de ideias (tasks)</td>
			<td>🔜 <code> :soon: </code></td>
			<td></td>
		</tr>
		<tr>
			<td>Mover/Renomear</td>
			<td>🚚 <code>:truck:</code></td>
			<td><code>chore</code></td>
		</tr>
		<tr>
			<td>Novo recurso</td>
			<td>✨ <code>:sparkles:</code></td>
			<td><code>feat</code></td>
		</tr>
		<tr>
			<td>Package.json em JS</td>
			<td>📦 <code>:package:</code></td>
			<td><code>build</code></td>
		</tr>
		<tr>
			<td>Performance</td>
			<td>⚡ <code>:zap:</code></td>
			<td><code>perf</code></td>
		</tr>
		<tr>
				<td>Refatoração</td>
				<td>♻️ <code>:recycle:</code></td>
				<td><code>refactor</code></td>
		</tr>
		<tr>
			<td>Limpeza de Código</td>
			<td>🧹 <code>:broom:</code></td>
			<td><code>cleanup</code></td>
		</tr>
		<tr>
			<td>Removendo um arquivo</td>
			<td>🗑️ <code>:wastebasket:</code></td>
			<td><code>remove</code></td>
		</tr>
		<tr>
			<td>Removendo uma dependência</td>
			<td>➖ <code>:heavy_minus_sign:</code></td>
			<td><code>build</code></td>
		</tr>
		<tr>
			<td>Responsividade</td>
			<td>📱 <code>:iphone:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Revertendo mudanças</td>
			<td>💥 <code>:boom:</code></td>
			<td><code>fix</code></td>
		</tr>
		<tr>
			<td>Segurança</td>
			<td>🔒️ <code>:lock:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>SEO</td>
			<td>🔍️ <code>:mag:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Tag de versão</td>
			<td>🔖 <code>:bookmark:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Teste de aprovação</td>
			<td>✔️ <code>:heavy_check_mark:</code></td>
			<td><code>test</code></td>
		</tr>
		<tr>
			<td>Testes</td>
			<td>🧪 <code>:test_tube:</code></td>
			<td><code>test</code></td>
		</tr>
		<tr>
			<td>Texto</td>
			<td>📝 <code>:pencil:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Tipagem</td>
			<td>🏷️ <code>:label:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Tratamento de erros</td>
			<td>🥅 <code>:goal_net:</code></td>
			<td></td>
		</tr>
		<tr>
			<td>Dados</td>
			<td>🗃️ <code>:card_file_box:</code></td>
			<td><code>raw</code></td>
		</tr>
	</tbody>
</table>

## 💻 Exemplos

<table>
	<thead>
		<tr>
			<th>Comando Git</th>
			<th>Resultado no GitHub</th>
		</tr>
	</thead>
 <tbody>
		<tr>
			<td>
				<code>git commit -m ":tada: Commit inicial"</code>
			</td>
			<td>🎉 Commit inicial</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":books: docs: Atualização do README"</code>
			</td>
			<td>📚 docs: Atualização do README</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":bug: fix: Loop infinito na linha 50"</code>
			</td>
			<td>🐛 fix: Loop infinito na linha 50</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":sparkles: feat: Página de login"</code>
			</td>
			<td>✨ feat: Página de login</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":bricks: ci: Modificação no Dockerfile"</code>
			</td>
			<td>🧱 ci: Modificação no Dockerfile</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":recycle: refactor: Passando para arrow functions"</code>
			</td>
			<td>♻️ refactor: Passando para arrow functions</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":zap: perf: Melhoria no tempo de resposta"</code>
			</td>
			<td>⚡ perf: Melhoria no tempo de resposta</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":boom: fix: Revertendo mudanças ineficientes"</code>
			</td>
			<td>💥 fix: Revertendo mudanças ineficientes</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":lipstick: feat: Estilização CSS do formulário"</code>
			</td>
			<td>💄 feat: Estilização CSS do formulário</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":test_tube: test: Criando novo teste"</code>
			</td>
			<td>🧪 test: Criando novo teste</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":bulb: docs: Comentários sobre a função LoremIpsum( )"</code>
			</td>
			<td>💡 docs: Comentários sobre a função LoremIpsum( )</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":card_file_box: raw: RAW Data do ano aaaa"</code>
			</td>
			<td>🗃️ raw: RAW Data do ano aaaa</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":broom: cleanup: Eliminando blocos de código comentados e variáveis não utilizadas na função de validação de formulário"</code>
			</td>
			<td>🧹 cleanup: Eliminando blocos de código comentados e variáveis não utilizadas na função de validação de formulário</td>
		</tr>
		<tr>
			<td>
				<code>git commit -m ":wastebasket: remove: Removendo arquivos não utilizados do projeto para manter a organização e atualização contínua"</code>
			</td>
			<td>🗑️ remove: Removendo arquivos não utilizados do projeto para manter a organização e atualização contínua</td>
		</tr>
	</tbody>
</table>

## Principais comandos do Git 📜


PowerShell (Windows):

```powershell
# Exemplo: copiar template Node para o root
Copy-Item gitignore_templates\Node.gitignore .gitignore
```

Depois de copiar, revise o `.gitignore` e adapte conforme as necessidades do seu projeto (ex.: adicionar `dist/`, `venv/`, `target/` específicos).

Leia a Wiki para o manual completo. Use `scripts/README_publish_wiki.md` para publicar a Wiki automaticamente.

Links do Wiki no GitHub

Você pode publicar estas páginas na Wiki do GitHub usando os scripts em `scripts/` ou usando o workflow automático (ver `.github/workflows/publish_wiki_auto.yml`).


Resumo rápido — como escrever um commit (Conventional Commits)

- Formato: `tipo(escopo): descrição curta`
- Tipos mais usados: `feat`, `fix`, `docs`, `chore`, `refactor`, `test`, `perf`, `ci`, `build`, `style`, `revert`
- Exemplo: `feat(auth): adicionar suporte a OAuth2`

Mensagens recomendadas
- Mantenha a linha de título em ~50 caracteres.
- Separe corpo do cabeçalho com uma linha em branco e detalhe o que e porquê (não como).
- Use o footer para referências a issues e breaking changes.

Instalação rápida do hook local (opcional)

```bash
cp hooks/commit-msg .git/hooks/commit-msg
chmod +x .git/hooks/commit-msg
```

Usando `husky` + `commitlint` (opcional)

```bash
npm install --save-dev husky @commitlint/cli @commitlint/config-conventional
npx husky install
npx husky add .husky/commit-msg "npx --no-install commitlint --edit $1"
```

Leitura completa e documentação
- Guia completo de commits: [COMMIT_GUIDELINES.md](COMMIT_GUIDELINES.md)
- Política de merges e proteção de branch: [MERGE_POLICY.md](MERGE_POLICY.md)
- Exemplos reais: [COMMIT_EXAMPLES.md](COMMIT_EXAMPLES.md)

Quer que eu crie a Wiki com um manual detalhado agora? Posso scaffolder a página inicial.
# 📚 Convenções de Git & GitHub

Este repositório reúne **padrões, diretrizes e boas práticas para uso de Git e GitHub**, com foco principal na **padronização de mensagens de commit**, organização de branches, Pull Requests e versionamento.

O objetivo é tornar o histórico do projeto **legível, consistente e escalável**, facilitando a colaboração entre pessoas e equipes.

---

## 🎯 Objetivos

- Padronizar mensagens de commit
- Melhorar a leitura do histórico do Git
- Facilitar code reviews e auditorias
- Automatizar versionamento e changelogs
- Reduzir ruído na comunicação técnica
- Criar uma cultura de engenharia mais madura

---

## 📌 O que este repositório cobre

- ✅ Convenção de commits (baseado em Conventional Commits)
- ✅ Tipos de commit e seus usos
- ✅ Exemplos práticos de mensagens
- ✅ Boas práticas de escrita
- ✅ Sugestão de uso de emojis (opcional)
- ✅ Templates de commit, issues e PRs
- ✅ Políticas de merge e branches (opcional)
- ✅ Sugestões de automação (CI, hooks, lint)

---

## 🧠 Filosofia

> Commit é comunicação, não burocracia.

- Clareza > estilo pessoal  
- Consistência > criatividade  
- Comunicação > ego  
- Histórico limpo > pressa  

Um bom commit deve permitir que qualquer pessoa entenda **o que mudou, por que mudou e qual o impacto**, mesmo meses depois.

---

## 📝 Padrão de Mensagem de Commit

### Estrutura obrigatória

```txt
<tipo>(<escopo opcional>): <descrição curta>

<descrição detalhada opcional>

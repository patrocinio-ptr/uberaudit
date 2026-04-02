@echo off
REM Script de configuracao automatica do repositorio UberAudit

echo 🚀 Configurando repositorio UberAudit...

REM Navegar para o diretorio do projeto
cd /d "%~dp0uberaudit\uberaudit"

REM Copiar arquivos de documentacao
echo 📄 Copiando arquivos de documentacao...
copy ..\..\repos\uberaudit\README.md .
copy ..\..\repos\uberaudit\.gitignore .
copy ..\..\repos\uberaudit\LICENSE .
copy ..\..\repos\uberaudit\CONTRIBUTING.md .

REM Inicializar repositorio Git
echo 🔧 Inicializando repositorio Git...
git init

REM Adicionar todos os arquivos
echo ➕ Adicionando arquivos...
git add .

REM Primeiro commit
echo 💾 Fazendo commit inicial...
git commit -m "Initial commit: UberAudit v3 - Ferramenta de auditoria Uber for Business - Validacao de politicas de transporte - Geracao de relatorios Excel - Interface grafica e modo CLI - Configuracoes personalizaveis"

REM Renomear branch para main
echo 🌿 Criando branch main...
git branch -M main

REM Adicionar remote
echo 🔗 Conectando ao GitHub...
git remote add origin https://github.com/patrocinio-ptr/uberaudit.git

REM Push para GitHub
echo ☁️  Fazendo upload para GitHub...
git push -u origin main

REM Criar branches de versao
echo 🌳 Criando branches v1, v2, v3...
git checkout -b v1
git push -u origin v1

git checkout main
git checkout -b v2
git push -u origin v2

git checkout main
git checkout -b v3
git push -u origin v3

REM Voltar para main
git checkout main

echo.
echo ✅ UberAudit configurado com sucesso!
echo.
echo 📋 Branches criadas:
echo    - main (branch principal)
echo    - v1
echo    - v2
echo    - v3
echo.
echo ⚠️  PROXIMO PASSO: Configure a protecao da branch main no GitHub:
echo    1. Va para: https://github.com/patrocinio-ptr/uberaudit/settings/branches
echo    2. Clique em 'Add branch protection rule'
echo    3. Branch name pattern: main
echo    4. Marque:
echo       ✓ Require a pull request before merging
echo       ✓ Require approvals (1)
echo    5. Clique em 'Create'
echo.
pause

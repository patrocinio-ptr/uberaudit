@echo off
REM Script de configuracao automatica do repositorio GrowthMap

echo 🚀 Configurando repositorio GrowthMap...

REM Navegar para o diretorio do projeto
cd /d "%~dp0growthmap\growthmap_v3"

REM Copiar arquivos de documentacao
echo 📄 Copiando arquivos de documentacao...
copy ..\..\repos\growthmap\README.md .
copy ..\..\repos\growthmap\.gitignore .
copy ..\..\repos\growthmap\LICENSE .
copy ..\..\repos\growthmap\CONTRIBUTING.md .

REM Inicializar repositorio Git
echo 🔧 Inicializando repositorio Git...
git init

REM Adicionar todos os arquivos
echo ➕ Adicionando arquivos...
git add .

REM Primeiro commit
echo 💾 Fazendo commit inicial...
git commit -m "Initial commit: GrowthMap v3 - Sistema de envio automatizado de emails - Interface grafica com Tkinter - Integracao com Microsoft Graph API - 32 testes automatizados - Sistema de retomada e recall"

REM Renomear branch para main
echo 🌿 Criando branch main...
git branch -M main

REM Adicionar remote
echo 🔗 Conectando ao GitHub...
git remote add origin https://github.com/patrocinio-ptr/growthmap.git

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
echo ✅ GrowthMap configurado com sucesso!
echo.
echo 📋 Branches criadas:
echo    - main (branch principal)
echo    - v1
echo    - v2
echo    - v3
echo.
echo ⚠️  PROXIMO PASSO: Configure a protecao da branch main no GitHub:
echo    1. Va para: https://github.com/patrocinio-ptr/growthmap/settings/branches
echo    2. Clique em 'Add branch protection rule'
echo    3. Branch name pattern: main
echo    4. Marque:
echo       ✓ Require a pull request before merging
echo       ✓ Require approvals (1)
echo    5. Clique em 'Create'
echo.
pause

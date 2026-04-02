#!/bin/bash
# Script de configuração automática do repositório UberAudit

set -e  # Para na primeira erro

echo "🚀 Configurando repositório UberAudit..."

# Navegar para o diretório do projeto
cd "$(dirname "$0")/uberaudit/uberaudit"

# Copiar arquivos de documentação
echo "📄 Copiando arquivos de documentação..."
cp ../../repos/uberaudit/README.md .
cp ../../repos/uberaudit/.gitignore .
cp ../../repos/uberaudit/LICENSE .
cp ../../repos/uberaudit/CONTRIBUTING.md .

# Inicializar repositório Git
echo "🔧 Inicializando repositório Git..."
git init

# Adicionar todos os arquivos
echo "➕ Adicionando arquivos..."
git add .

# Primeiro commit
echo "💾 Fazendo commit inicial..."
git commit -m "Initial commit: UberAudit v3

- Ferramenta de auditoria Uber for Business
- Validação de políticas de transporte
- Geração de relatórios Excel
- Interface gráfica e modo CLI
- Configurações personalizáveis"

# Renomear branch para main
echo "🌿 Criando branch main..."
git branch -M main

# Adicionar remote
echo "🔗 Conectando ao GitHub..."
git remote add origin https://github.com/patrocinio-ptr/uberaudit.git

# Push para GitHub
echo "☁️  Fazendo upload para GitHub..."
git push -u origin main

# Criar branches de versão
echo "🌳 Criando branches v1, v2, v3..."
git checkout -b v1
git push -u origin v1

git checkout main
git checkout -b v2
git push -u origin v2

git checkout main
git checkout -b v3
git push -u origin v3

# Voltar para main
git checkout main

echo "✅ UberAudit configurado com sucesso!"
echo ""
echo "📋 Branches criadas:"
echo "   - main (branch principal)"
echo "   - v1"
echo "   - v2"
echo "   - v3"
echo ""
echo "⚠️  PRÓXIMO PASSO: Configure a proteção da branch main no GitHub:"
echo "   1. Vá para: https://github.com/patrocinio-ptr/uberaudit/settings/branches"
echo "   2. Clique em 'Add branch protection rule'"
echo "   3. Branch name pattern: main"
echo "   4. Marque:"
echo "      ✓ Require a pull request before merging"
echo "      ✓ Require approvals (1)"
echo "   5. Clique em 'Create'"

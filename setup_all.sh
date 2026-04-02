#!/bin/bash
# Script mestre - Configura AMBOS os repositórios de uma vez

set -e

echo "🎯 Configuração Automática dos Repositórios GitHub"
echo "=================================================="
echo ""
echo "Este script vai configurar:"
echo "  ✓ growthmap"
echo "  ✓ uberaudit"
echo ""
echo "Para cada repositório, será criado:"
echo "  ✓ Branch main com todos os arquivos"
echo "  ✓ Branches v1, v2, v3"
echo "  ✓ Upload para GitHub"
echo ""
read -p "Pressione ENTER para continuar..."

# Configurar GrowthMap
echo ""
echo "═══════════════════════════════════════"
echo "  CONFIGURANDO GROWTHMAP"
echo "═══════════════════════════════════════"
bash setup_growthmap.sh

# Configurar UberAudit
echo ""
echo "═══════════════════════════════════════"
echo "  CONFIGURANDO UBERAUDIT"
echo "═══════════════════════════════════════"
bash setup_uberaudit.sh

echo ""
echo "🎉 TUDO PRONTO!"
echo "==============="
echo ""
echo "✅ Ambos os repositórios foram configurados:"
echo "   • https://github.com/patrocinio-ptr/growthmap"
echo "   • https://github.com/patrocinio-ptr/uberaudit"
echo ""
echo "📋 Branches criadas em cada repositório:"
echo "   - main (branch principal)"
echo "   - v1"
echo "   - v2"
echo "   - v3"
echo ""
echo "⚠️  ÚLTIMO PASSO - Proteger a branch main:"
echo ""
echo "GrowthMap:"
echo "  → https://github.com/patrocinio-ptr/growthmap/settings/branches"
echo ""
echo "UberAudit:"
echo "  → https://github.com/patrocinio-ptr/uberaudit/settings/branches"
echo ""
echo "Para cada um:"
echo "  1. Clique em 'Add branch protection rule'"
echo "  2. Branch name pattern: main"
echo "  3. Marque:"
echo "     ✓ Require a pull request before merging"
echo "     ✓ Require approvals (1 pessoa)"
echo "  4. Clique em 'Create'"
echo ""

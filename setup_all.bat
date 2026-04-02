@echo off
REM Script mestre - Configura AMBOS os repositorios de uma vez

echo 🎯 Configuracao Automatica dos Repositorios GitHub
echo ==================================================
echo.
echo Este script vai configurar:
echo   ✓ growthmap
echo   ✓ uberaudit
echo.
echo Para cada repositorio, sera criado:
echo   ✓ Branch main com todos os arquivos
echo   ✓ Branches v1, v2, v3
echo   ✓ Upload para GitHub
echo.
pause

REM Configurar GrowthMap
echo.
echo ═══════════════════════════════════════
echo   CONFIGURANDO GROWTHMAP
echo ═══════════════════════════════════════
call setup_growthmap.bat

REM Configurar UberAudit
echo.
echo ═══════════════════════════════════════
echo   CONFIGURANDO UBERAUDIT
echo ═══════════════════════════════════════
call setup_uberaudit.bat

echo.
echo 🎉 TUDO PRONTO!
echo ===============
echo.
echo ✅ Ambos os repositorios foram configurados:
echo    • https://github.com/patrocinio-ptr/growthmap
echo    • https://github.com/patrocinio-ptr/uberaudit
echo.
echo 📋 Branches criadas em cada repositorio:
echo    - main (branch principal)
echo    - v1
echo    - v2
echo    - v3
echo.
echo ⚠️  ULTIMO PASSO - Proteger a branch main:
echo.
echo GrowthMap:
echo   → https://github.com/patrocinio-ptr/growthmap/settings/branches
echo.
echo UberAudit:
echo   → https://github.com/patrocinio-ptr/uberaudit/settings/branches
echo.
echo Para cada um:
echo   1. Clique em 'Add branch protection rule'
echo   2. Branch name pattern: main
echo   3. Marque:
echo      ✓ Require a pull request before merging
echo      ✓ Require approvals (1 pessoa)
echo   4. Clique em 'Create'
echo.
pause

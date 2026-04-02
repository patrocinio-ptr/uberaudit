# 🚀 Guia de Configuração Automática dos Repositórios

## ✅ Repositórios Já Criados

Ambos os repositórios foram criados no GitHub:
- **growthmap**: https://github.com/patrocinio-ptr/growthmap
- **uberaudit**: https://github.com/patrocinio-ptr/uberaudit

Agora vamos fazer o upload dos arquivos, criar as branches e proteger a main!

---

## 📦 Preparação

### 1. Extrair os Arquivos

Extraia os seguintes arquivos no mesmo diretório:
- `GrowthMap_v3__1_.zip` → pasta `growthmap`
- `uberaudit_v3__1_.zip` → pasta `uberaudit`
- `github_docs.zip` → pasta `repos`
- Scripts de configuração (todos os arquivos .sh e .bat)

Estrutura final:
```
/sua-pasta/
├── growthmap/
│   └── growthmap_v3/
├── uberaudit/
│   └── uberaudit/
├── repos/
│   ├── growthmap/
│   └── uberaudit/
├── setup_all.sh        ← Execute este (Linux/Mac)
├── setup_all.bat       ← Execute este (Windows)
├── setup_growthmap.sh
├── setup_growthmap.bat
├── setup_uberaudit.sh
└── setup_uberaudit.bat
```

---

## 🎯 Execução (OPÇÃO MAIS FÁCIL)

### Windows

1. Clique duplo em `setup_all.bat`
2. O script vai configurar TUDO automaticamente!
3. Quando pedir autenticação do Git, use suas credenciais do GitHub

### Linux/Mac

1. Abra o terminal na pasta
2. Execute: `chmod +x *.sh`
3. Execute: `./setup_all.sh`
4. Quando pedir autenticação do Git, use suas credenciais do GitHub

---

## 🔧 O Que os Scripts Fazem

Para **cada** repositório (growthmap e uberaudit):

1. ✅ Copia arquivos de documentação (README, .gitignore, LICENSE, CONTRIBUTING)
2. ✅ Inicializa repositório Git
3. ✅ Adiciona todos os arquivos
4. ✅ Faz commit inicial com mensagem descritiva
5. ✅ Cria branch main
6. ✅ Conecta ao repositório remoto no GitHub
7. ✅ Faz upload (push) para GitHub
8. ✅ Cria branches v1, v2, v3
9. ✅ Faz upload de todas as branches

---

## 🔒 Último Passo: Proteger a Branch Main

Após executar os scripts, você precisa proteger a branch main no GitHub para que não seja fácil dar push direto nela.

### Para GrowthMap:

1. Acesse: https://github.com/patrocinio-ptr/growthmap/settings/branches
2. Clique em **"Add branch protection rule"**
3. Em "Branch name pattern", digite: `main`
4. Marque as seguintes opções:
   - ✅ **Require a pull request before merging**
   - ✅ **Require approvals** (defina 1 pessoa)
   - ✅ **Dismiss stale pull request approvals when new commits are pushed** (opcional mas recomendado)
   - ✅ **Require status checks to pass before merging** (se você tiver CI/CD)
5. Clique em **"Create"** no final da página

### Para UberAudit:

Repita o mesmo processo:
1. Acesse: https://github.com/patrocinio-ptr/uberaudit/settings/branches
2. Siga os mesmos passos acima

---

## 🌳 Branches Criadas

Cada repositório terá:
- **main** - Branch principal (protegida)
- **v1** - Versão 1
- **v2** - Versão 2
- **v3** - Versão 3 (atual)

---

## 🔐 Autenticação do Git

### Opção 1: Personal Access Token (Recomendado)

1. Acesse: https://github.com/settings/tokens
2. Clique em "Generate new token" → "Generate new token (classic)"
3. Nome: "Git CLI Access"
4. Marque: **repo** (acesso total a repositórios)
5. Clique em "Generate token"
6. **COPIE O TOKEN** (você não verá novamente!)
7. Quando o Git pedir senha, cole o token

### Opção 2: GitHub CLI (Mais fácil)

```bash
# Instalar GitHub CLI
# Windows: https://cli.github.com/
# Mac: brew install gh
# Linux: https://github.com/cli/cli/blob/trunk/docs/install_linux.md

# Autenticar
gh auth login

# Depois execute os scripts normalmente
```

---

## 📊 Status Final

Após tudo configurado, seus repositórios terão:

✅ Código completo de ambos os projetos
✅ Documentação profissional (README, LICENSE, etc.)
✅ 4 branches (main, v1, v2, v3)
✅ Branch main protegida
✅ Histórico Git limpo e organizado

---

## 🆘 Troubleshooting

### Erro: "fatal: repository 'https://github.com/...' not found"
- Verifique se você está autenticado corretamente
- Verifique se os URLs dos repositórios estão corretos

### Erro: "Permission denied"
- Use Personal Access Token em vez de senha
- Ou configure SSH keys

### Erro: "Git não é reconhecido como comando"
- Instale o Git: https://git-scm.com/downloads
- Reinicie o terminal/prompt

### Quer fazer manualmente?
Se preferir fazer passo a passo:
1. Execute `setup_growthmap.bat` (ou .sh) primeiro
2. Depois execute `setup_uberaudit.bat` (ou .sh)

---

## 💡 Próximos Passos Recomendados

Após configurar tudo:

1. **Adicione Topics** aos repositórios:
   - GrowthMap: `python`, `email-automation`, `microsoft-graph`, `tkinter`
   - UberAudit: `python`, `audit`, `uber`, `excel-automation`

2. **Crie uma Release v3.0**:
   - Vá em "Releases" → "Create a new release"
   - Tag: `v3.0`
   - Title: "v3.0 - Initial Release"

3. **Habilite Issues** para feedback da comunidade

---

Pronto! Seus repositórios estarão profissionais e prontos para uso! 🎉

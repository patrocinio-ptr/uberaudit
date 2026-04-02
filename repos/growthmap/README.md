# 📊 GrowthMap Email Sender

Sistema automatizado de envio de emails com projeções de crescimento baseadas em dados do Excel, utilizando Microsoft Graph API.

![Python](https://img.shields.io/badge/python-3.10+-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Tests](https://img.shields.io/badge/tests-32%20passing-brightgreen.svg)

## 🎯 Funcionalidades

- ✅ Interface gráfica intuitiva (Tkinter)
- ✅ Processamento de múltiplos arquivos Excel
- ✅ Templates HTML customizáveis
- ✅ Envio via Microsoft Graph API
- ✅ Modo Teste e Modo Oficial
- ✅ Sistema de retomada de execução interrompida
- ✅ Recall de emails (panic button)
- ✅ Logs detalhados de execução
- ✅ 32 testes automatizados
- ✅ Executável standalone (.exe)

## 📋 Requisitos

- Python 3.10 ou superior
- Microsoft Graph API Token (com permissões de envio de email)
- Windows 10+ (para executável)

## 🚀 Instalação

### Modo Desenvolvimento

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/growthmap.git
cd growthmap

# Instale as dependências
pip install -r requirements.txt

# Execute
python main.py
```

### Executável Standalone

```bash
# Rode os testes
python -m pytest tests/test_growthmap.py -v

# Gere o executável
pyinstaller growthmap.spec --clean --noconfirm
```

O executável ficará em `dist/GrowthMapEmailSender.exe`

## 📖 Como Usar

1. **Configure o programa** (⚙ Configurações):
   - Defina parâmetros gerais (mínimo de employees, assunto, CC)
   - Importe templates HTML personalizados
   - Cole e valide seu Bearer Token do Microsoft Graph

2. **Importe arquivos Excel** (+ Importar Excel)

3. **Envie os emails** (▶ Enviar Emails):
   - Selecione o template
   - Escolha modo Teste ou Oficial
   - Adicione sufixo ao assunto (opcional)
   - Ative retomada se necessário

4. **Use o Recall** (⚠) se precisar remover emails enviados

## 📊 Formato do Excel

O Excel deve ter cabeçalho triplo (3 linhas):

| Linha | Descrição |
|-------|-----------|
| 1 | Categorias agrupadas |
| 2 | Subcategorias |
| 3 | Detalhes das colunas |
| 4+ | Dados |

**Requisitos importantes:**
- Coluna de emails deve conter a palavra "emails" no header
- Múltiplos emails separados por `;`
- Valores numéricos (sem fórmulas)
- Não abra o Excel durante processamento

## 🧪 Testes

```bash
python -m pytest tests/test_growthmap.py -v
```

Os 32 testes cobrem:
- ConfigManager
- ExcelLoader
- EmailBuilder
- ExecutionLogger
- Integração completa

## 🏗️ Arquitetura

```
growthmap/
├── main.py                 # Entry point
├── requirements.txt        # Dependências
├── growthmap.spec          # Config PyInstaller
│
├── core/                   # Lógica de negócio
│   ├── config_manager.py   # Configurações persistentes
│   ├── excel_loader.py     # Processamento Excel
│   ├── email_builder.py    # Construção HTML
│   ├── email_sender.py     # Microsoft Graph API
│   └── execution_logger.py # Sistema de logs
│
├── gui/                    # Interface gráfica
│   ├── main_window.py      # Janela principal
│   ├── config_dialog.py    # Configurações
│   ├── send_dialog.py      # Diálogo de envio
│   └── styles.py           # Tema visual
│
├── templates/              # Templates HTML
│   └── *.html
│
└── tests/                  # Testes automatizados
    └── test_growthmap.py
```

## 🔧 Configuração

As configurações são salvas em `config.json`:

| Campo | Descrição |
|-------|-----------|
| `min_employees` | Mínimo de FTEs para incluir um gerente |
| `email_subject` | Assunto base do email |
| `cc_recipients` | Lista de emails em cópia |
| `token` | Bearer Token do Microsoft Graph |
| `test_emails` | Emails para modo de teste |

## 🔑 Microsoft Graph API

1. Acesse [Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer)
2. Faça login com sua conta
3. Configure permissões de envio de email
4. Copie o token gerado
5. Cole no programa (⚙ Configurações → Token)

**Nota:** Tokens expiram em ~1 hora

## 📝 Templates HTML

Templates devem conter a tag `{{table}}`:

```html
<p>Olá,</p>
<p>Segue a projeção de crescimento:</p>
{{table}}
<p>Atenciosamente,<br>Equipe</p>
```

## ⚠️ Limitações Conhecidas

- Recall não remove emails da caixa do destinatário (limitação da Graph API)
- Token expira em ~1 hora
- Aprovação email-por-email não implementada

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:
- Reportar bugs
- Sugerir novas funcionalidades
- Enviar pull requests

## 👤 Autor

Desenvolvido para automação de processos corporativos.

---

**⚠️ Aviso:** Este projeto utiliza dados sensíveis. Nunca commite arquivos com credenciais, tokens, ou dados pessoais.

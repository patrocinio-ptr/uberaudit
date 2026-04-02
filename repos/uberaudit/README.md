# 🚗 UberAudit

Ferramenta de auditoria automatizada de corridas do Uber for Business, validando contra políticas corporativas de transporte.

![Python](https://img.shields.io/badge/python-3.10+-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## 🎯 Funcionalidades

- ✅ Importação de arquivos CSV do Uber for Business
- ✅ Validação contra múltiplas políticas de transporte
- ✅ Interface gráfica intuitiva
- ✅ Relatório Excel detalhado com códigos de erro
- ✅ Configurações personalizáveis (horários, localizações)
- ✅ Modo de teste com dados mockados
- ✅ Executável standalone (.exe)
- ✅ Identificação automática de endereços corporativos

## 📋 Requisitos

- Python 3.10 ou superior
- Arquivo CSV exportado do Uber for Business
- Windows 10+ (para executável)

## 🚀 Instalação

### Modo Desenvolvimento

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/uberaudit.git
cd uberaudit

# Instale as dependências
pip install -r requirements.txt

# Execute
python main.py
```

### Executável Standalone

```bash
# Gere o executável
python build.bat
```

O executável ficará em `dist/UberAudit.exe`

## 📖 Como Usar

### Interface Gráfica

1. Execute o programa (duplo clique no `.exe` ou `python main.py`)
2. Clique em **📂 Selecionar CSV**
3. Escolha o arquivo exportado do Uber
4. Clique em **▶ Gerar relatório Excel**
5. O Excel será salvo na mesma pasta do CSV

### Modo de Teste

Clique no botão **🧪 Teste** para gerar automaticamente um CSV com 17 cenários de validação e processar imediatamente.

### Linha de Comando

```bash
# Interface gráfica
python main.py

# Modo teste
python main.py --test

# CLI direto
python main.py --cli relatorio_uber.csv
```

## 📊 Como Exportar CSV do Uber

1. Acesse https://riders.uber.com/trips
2. Faça login com conta corporativa
3. Clique em **Relatórios** → **Exportar**
4. Selecione o período desejado
5. Escolha formato **CSV**
6. Baixe o arquivo

## 🔍 Regras de Validação

### Late Shift

| Regra | Tipo | Descrição |
|-------|------|-----------|
| Perna SAP obrigatória | ❌ Erro | Origem ou destino deve ser no endereço corporativo |
| Grupo específico | ❌ Erro | Apenas grupos autorizados podem usar |
| Partida muito cedo | ⚠️ Obs | Antes do horário mínimo configurado |
| Chegada fora do range | ⚠️ Obs | Fora da janela de horário configurada |
| Faixa bloqueada | ❌ Erro | Horário completamente incompatível |
| Ambos endereços corporativos | ⚠️ Obs | Origem e destino no mesmo local |

### SAP Bus

| Regra | Tipo | Descrição |
|-------|------|-----------|
| Perna SAP proibida | ❌ Erro | Não pode ter origem/destino corporativo |
| Chegada tardia | ⚠️ Obs | Depois do horário configurado |
| Faixa bloqueada | ❌ Erro | Horário incompatível |

### CSR

Corridas CSR geram erro com instrução específica de lançamento contábil.

### Localização

- ❌ Cidade não permitida
- ❌ País não permitido

### Tipo de Transação

- ✅ Fare / Payment: normais
- 🔵 Adjustment: sobrescreve erros
- 🟣 Tip: sobrescreve erros
- ❌ Outros: inválidos

### Checagem Negativa (Sugestão de Código)

Detecta possíveis códigos incorretos:
- SAP Bus com perna corporativa → "Verificar se não é Late Shift"
- Late Shift sem perna corporativa → "Verificar se não é SAP Bus"

## ⚙️ Configurações

Acesse **⚙ Config** para personalizar:

### Aba Horários

- Partida mínima do Labs (Late Shift): 20:40
- Chegada mínima no Labs: 10:30
- Chegada máxima no Labs: 14:00
- Chegada máxima (SAP Bus): 09:00

### Aba Localização

- Cidades permitidas (uma por linha)
- Países permitidos (um por linha)

As configurações são salvas em `uberaudit_config.json` e persistem entre execuções.

## 📈 Relatório Excel

O Excel gerado contém:

| Elemento | Descrição |
|----------|-----------|
| **Código de Erro** | Resultado da validação |
| **Observações** | Detalhes sobre horários e sugestões |
| **Cores** | 🟢 Sem erros / 🔴 Erro / 🟡 Observação / 🔵 Ajuste / 🟣 Gorjeta |
| **Filtros** | Cabeçalho com filtro automático |
| **Freeze** | Primeira linha congelada |

### Colunas Visíveis vs Ocultas

- **Visíveis**: dados essenciais (funcionário, endereços, valores, erros)
- **Ocultas**: demais campos do CSV original (podem ser exibidas manualmente)

## 🏠 Identificação de Endereços Corporativos

Um endereço é considerado corporativo se:

1. Está na whitelist de endereços conhecidos
2. Contém "SAP" isolada
3. Contém "Unisinos" com número entre 600-1200
4. Contém "Theodomiro"/"Teodomiro" com número entre 3000-3555

## 🔧 Arquitetura

```
uberaudit/
├── main.py              # Entry point
├── requirements.txt     # Dependências
├── build.bat            # Script de build
│
├── parser.py            # Processamento CSV
├── validators.py        # Regras de validação
├── exporter.py          # Geração Excel
├── models.py            # Estruturas de dados
├── config.py            # Gerenciamento de configurações
├── addresses.py         # Validação de endereços
│
└── tests.py             # Testes com mock data
```

## 🐛 Solução de Problemas

**Windows bloqueia o .exe**
- Clique com botão direito → Propriedades → Desbloquear

**Excel pede recuperação**
- Clique em "Não"

**Excel abre com tela preta**
- Feche e abra novamente

**Cabeçalho não encontrado**
- Verifique se o CSV é válido (não editado manualmente)

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:
- Reportar bugs
- Sugerir novas regras de validação
- Enviar pull requests

## 👤 Autor

Desenvolvido para auditoria e compliance de despesas corporativas.

---

**⚠️ Aviso:** Nunca commite arquivos CSV ou Excel com dados reais. O `.gitignore` está configurado para proteger dados sensíveis.

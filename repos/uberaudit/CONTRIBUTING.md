# Contribuindo para o UberAudit

Obrigado por considerar contribuir com o UberAudit! 🚗

## Como Contribuir

### Reportando Bugs

Se você encontrou um bug, por favor abra uma issue incluindo:

- Descrição clara do problema
- CSV de exemplo (anonimizado!)
- Comportamento esperado vs atual
- Screenshots do Excel gerado
- Versão do Python e sistema operacional

### Sugerindo Novas Regras de Validação

Para propor novas regras:

- Descreva a regra de negócio
- Explique o cenário que deve ser validado
- Forneça exemplos de corridas válidas e inválidas
- Indique se é erro ou observação

### Pull Requests

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/NewValidation`)
3. Faça suas alterações
4. Teste com dados mockados: `python main.py --test`
5. Commit suas mudanças (`git commit -m 'Add validation for X'`)
6. Push para a branch (`git push origin feature/NewValidation`)
7. Abra um Pull Request

### Guia de Código

- Siga PEP 8 para estilo de código Python
- Documente regras de validação claramente
- Adicione casos de teste em `mock_data.py`
- Use type hints
- Mantenha funções pequenas e focadas

### Estrutura de Commits

Use mensagens claras:

```
feat: adiciona validação de corridas noturnas
fix: corrige detecção de endereços com números especiais
docs: atualiza tabela de regras no README
test: adiciona cenário de múltiplos CSR
refactor: simplifica lógica de horários
```

### Adicionando Novas Validações

Para adicionar uma nova regra em `validators.py`:

```python
def validate_new_rule(trip: Trip, config: Config) -> tuple[str, str]:
    """
    Valida [descrição da regra].
    
    Args:
        trip: Objeto Trip com dados da corrida
        config: Configurações do sistema
        
    Returns:
        tuple[erro, observacao]: Par de strings (pode ser vazio)
    """
    # Sua lógica aqui
    pass
```

Depois adicione ao `apply_all_validations()`.

### Testes

Antes de submeter um PR:

```bash
# Teste com mock data
python main.py --test

# Verifique formatação
black .

# Lint
pylint *.py
```

## Dados Sensíveis

⚠️ **NUNCA commite arquivos CSV ou Excel com dados reais!**

- Use apenas dados mockados em PRs
- Anonimize exemplos (substitua nomes/emails)
- Verifique o `.gitignore` antes de commit

## Processo de Review

1. Seu PR será revisado por um mantenedor
2. Validações podem ser testadas com casos reais
3. Após aprovação, o PR será merged

## Código de Conduta

- Seja respeitoso e profissional
- Aceite críticas construtivas
- Foque no que é melhor para o projeto
- Mantenha discussões produtivas

## Dúvidas?

Sinta-se à vontade para abrir uma issue com suas dúvidas!

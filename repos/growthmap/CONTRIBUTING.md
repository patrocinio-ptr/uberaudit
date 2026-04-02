# Contribuindo para o GrowthMap

Obrigado por considerar contribuir com o GrowthMap! 🎉

## Como Contribuir

### Reportando Bugs

Se você encontrou um bug, por favor abra uma issue incluindo:

- Descrição clara do problema
- Passos para reproduzir
- Comportamento esperado vs atual
- Screenshots (se aplicável)
- Versão do Python e sistema operacional

### Sugerindo Melhorias

Sugestões são bem-vindas! Abra uma issue com:

- Descrição detalhada da funcionalidade
- Justificativa e casos de uso
- Exemplos ou mockups (se aplicável)

### Pull Requests

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Faça suas alterações
4. Execute os testes: `pytest tests/test_growthmap.py -v`
5. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
6. Push para a branch (`git push origin feature/AmazingFeature`)
7. Abra um Pull Request

### Guia de Código

- Siga PEP 8 para estilo de código Python
- Documente funções e classes complexas
- Adicione testes para novas funcionalidades
- Mantenha a cobertura de testes alta
- Use type hints quando possível

### Estrutura de Commits

Use mensagens de commit claras e descritivas:

```
feat: adiciona validação de token no config dialog
fix: corrige erro ao processar Excel sem header
docs: atualiza README com exemplos de templates
test: adiciona teste para múltiplos gerentes
refactor: reorganiza lógica de email_builder
```

### Testes

Antes de submeter um PR, garanta que:

```bash
# Todos os testes passam
pytest tests/test_growthmap.py -v

# Código está formatado
black .

# Sem erros de linting
pylint core/ gui/
```

## Processo de Review

1. Seu PR será revisado por um mantenedor
2. Podem ser solicitadas mudanças
3. Após aprovação, o PR será merged

## Código de Conduta

- Seja respeitoso e profissional
- Aceite críticas construtivas
- Foque no que é melhor para o projeto
- Mantenha discussões produtivas

## Dúvidas?

Sinta-se à vontade para abrir uma issue com suas dúvidas!

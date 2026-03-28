# Aula-05.A.ac

Este repositório contém um teste de transações e restrições de integridade do componente em SQL.

## Objetivo
- Construir a estrutura de dados no banco SQL Server Azure e validar regras de integridade.
- Criado script para criação de tabela e constraints.
- Criado script para validar o comportamento de falhas esperadas (CHECK, UNIQUE, FK) automaticamente.

## Arquivos criados
- `Solucoes.sql`: cria tabelas e constraints com proteção de existência.
  - `pessoa` com campos `id`, `nome`, `sobrenome`, `idade` e `endereco`.
  - `CHECK (idade >= 0)`.
  - `UNIQUE(id, nome, sobrenome)`.
  - `idade` como `NOT NULL`.
  - tabela `endereco` com `id`, `rua`.
  - FK `pessoa(endereco) -> endereco(id)`.

- `testes.sql`: conjunto de inserts que valida:
  1. falha em idade negativa (`CHECK`)
  2. inserção válida de registros
  3. falha em duplicata `UNIQUE`
  4. falha em chave estrangeira inválida
  5. verificação final dos dados inseridos

## Como usar
1. Rodar `Solucoes.sql` no banco de dados SQL.
2. Rodar `teste.sql` para confirmar as regras de integridade.

## Conclusão
Após execução, as regras foram aplicadas corretamente e o comportamento encontrado atende aos requisitos originais do problema.

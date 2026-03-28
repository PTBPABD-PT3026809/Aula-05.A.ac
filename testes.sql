-- Teste de constraints dos dados criados em Solucoes.sql

-- 1) CHECK (idade >= 0): deve falhar
PRINT 'Teste 1: INSERT com idade negativa (deve falhar)';
BEGIN TRY
    INSERT INTO dbo.pessoa (id, nome, sobrenome, idade) VALUES (1001, 'Teste', 'Check', -1);
    PRINT 'ERRO: inserção com idade negativa foi permitida!';
END TRY
BEGIN CATCH
    PRINT 'OK: inserção com idade negativa falhou como esperado.';
    PRINT ERROR_MESSAGE();
END CATCH

-- 2) Inserção válida para usar no teste UNIQUE e FK
PRINT 'Teste 2: INSERT válido (base)';
BEGIN TRY
    INSERT INTO dbo.endereco (id, rua) VALUES (1001, 'Rua dos Testes');
    INSERT INTO dbo.pessoa (id, nome, sobrenome, idade, endereco) VALUES (1002, 'Teste', 'OK', 30, 1001);
    PRINT 'OK: inserções válidas concluídas.';
END TRY
BEGIN CATCH
    PRINT 'ERRO: inserção válida falhou.';
    PRINT ERROR_MESSAGE();
END CATCH

-- 3) UNIQUE (id, nome, sobrenome): deve falhar ao repetir id=1002, nome='Teste', sobrenome='OK'
PRINT 'Teste 3: INSERT duplicado UNIQUE (deve falhar)';
BEGIN TRY
    INSERT INTO dbo.pessoa (id, nome, sobrenome, idade, endereco) VALUES (1002, 'Teste', 'OK', 31, 1001);
    PRINT 'ERRO: inserção duplicada UNIQUE foi permitida!';
END TRY
BEGIN CATCH
    PRINT 'OK: violação de UNIQUE detectada.';
    PRINT ERROR_MESSAGE();
END CATCH

-- 4) FK (pessoa.endereco -> endereco.id): deve falhar ao inserir endereco inexistente
PRINT 'Teste 4: INSERT FK inválida (deve falhar)';
BEGIN TRY
    INSERT INTO dbo.pessoa (id, nome, sobrenome, idade, endereco) VALUES (1003, 'FK', 'Fail', 40, 9999);
    PRINT 'ERRO: inserção com FK inválida foi permitida!';
END TRY
BEGIN CATCH
    PRINT 'OK: violação de FK detectada.';
    PRINT ERROR_MESSAGE();
END CATCH

-- 5) Verificação final de dados (apenas SELECT)
PRINT 'Testes concluídos. Exibindo conteudo da tabela pessoa:';
SELECT TOP 10 * FROM dbo.pessoa;
PRINT 'Exibindo conteudo da tabela endereco:';
SELECT TOP 10 * FROM dbo.endereco;

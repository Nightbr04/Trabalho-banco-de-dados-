
-- =====================================================================
-- BANCO DE DADOS: aluguel_equipamentos_medicos
-- ARQUIVO: 02_criar_indices.sql
-- OBJETIVO: Otimização das seis consultas de negócio
-- TOTAL: 8 índices
-- =====================================================================

USE aluguel_equipamentos_medicos;
GO

-- =====================================================================
-- PERGUNTA 01: Ranking dos equipamentos mais alugados
-- Tabela: contratos
-- =====================================================================

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_contratos_equipamento_id'
      AND object_id = OBJECT_ID('dbo.contratos')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_contratos_equipamento_id
    ON dbo.contratos (equipamento_id);
END;
GO

-- =====================================================================
-- PERGUNTA 02: Clientes inadimplentes
-- Tabela: faturas
-- Índice filtrado: somente faturas vencidas
-- =====================================================================

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_faturas_vencidas_contrato'
      AND object_id = OBJECT_ID('dbo.faturas')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_faturas_vencidas_contrato
    ON dbo.faturas (contrato_id)
    WHERE status = 'VENCIDA';
END;
GO

-- =====================================================================
-- PERGUNTA 03: Equipamentos disponíveis sem manutenção
-- Tabela: equipamentos
-- Índice filtrado: somente equipamentos disponíveis
-- =====================================================================

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_equipamentos_disponiveis_nome'
      AND object_id = OBJECT_ID('dbo.equipamentos')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_equipamentos_disponiveis_nome
    ON dbo.equipamentos (nome)
    INCLUDE (numero_serie, registro_anvisa, valor_locacao, status)
    WHERE status = 'DISPONIVEL';
END;
GO

-- Tabela: manutencoes
-- Auxilia a verificação de existência de manutenção
-- para cada equipamento.

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_manutencoes_equipamento_id'
      AND object_id = OBJECT_ID('dbo.manutencoes')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_manutencoes_equipamento_id
    ON dbo.manutencoes (equipamento_id);
END;
GO

-- =====================================================================
-- PERGUNTA 04: Custo das peças por manutenção
-- Tabela: manutencoes
-- Índice filtrado para manutenções concluídas
-- =====================================================================

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_manutencoes_concluidas_data'
      AND object_id = OBJECT_ID('dbo.manutencoes')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_manutencoes_concluidas_data
    ON dbo.manutencoes (data_manutencao DESC, id DESC)
    INCLUDE (equipamento_id, tipo, status)
    WHERE status = 'CONCLUIDA';
END;
GO

-- Tabela: pecas_manutencao
-- Facilita a soma dos custos das peças por manutenção.

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_pecas_manutencao_manutencao_id'
      AND object_id = OBJECT_ID('dbo.pecas_manutencao')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_pecas_manutencao_manutencao_id
    ON dbo.pecas_manutencao (manutencao_id)
    INCLUDE (quantidade, custo);
END;
GO

-- =====================================================================
-- PERGUNTA 05: Agenda de entregas e coletas por funcionário
-- Tabela: logistica
-- =====================================================================

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_logistica_funcionario_data'
      AND object_id = OBJECT_ID('dbo.logistica')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_logistica_funcionario_data
    ON dbo.logistica (funcionario_id, data_agendada)
    INCLUDE (status, tipo, rota, contrato_id);
END;
GO

-- =====================================================================
-- PERGUNTA 06: Quantidade de atendimentos por cliente
-- Tabela: atendimentos_crm
-- =====================================================================

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_atendimentos_crm_cliente_id'
      AND object_id = OBJECT_ID('dbo.atendimentos_crm')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_atendimentos_crm_cliente_id
    ON dbo.atendimentos_crm (cliente_id);
END;
GO

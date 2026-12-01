-- =====================================================================
-- PERGUNTA 01: Ranking dos equipamentos mais alugados
-- Tabela: contratos
-- Tipo: Simples / Nonclustered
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
-- Tipo: Composto / Nonclustered
-- =====================================================================

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_faturas_contrato_status'
      AND object_id = OBJECT_ID('dbo.faturas')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_faturas_contrato_status
    ON dbo.faturas (contrato_id, status);
END;
GO

-- =====================================================================
-- PERGUNTA 03: Equipamentos disponíveis sem manutenção
-- Tabela: equipamentos
-- Tipo: Composto / Nonclustered / Cobertura
-- =====================================================================

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_equipamentos_status_nome'
      AND object_id = OBJECT_ID('dbo.equipamentos')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_equipamentos_status_nome
    ON dbo.equipamentos (status, nome)
    INCLUDE (numero_serie, registro_anvisa, valor_locacao);
END;
GO

-- Tabela: manutencoes
-- Tipo: Simples / Nonclustered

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
-- Tipo: Composto / Nonclustered / Cobertura
-- =====================================================================

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_manutencoes_status_data'
      AND object_id = OBJECT_ID('dbo.manutencoes')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_manutencoes_status_data
    ON dbo.manutencoes (status, data_manutencao DESC, id DESC)
    INCLUDE (equipamento_id, tipo);
END;
GO

-- Tabela: pecas_manutencao
-- Tipo: Simples / Nonclustered / Cobertura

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
-- Tipo: Composto / Nonclustered / Cobertura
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
-- Tipo: Simples / Nonclustered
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
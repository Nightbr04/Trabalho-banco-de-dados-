USE aluguel_equipamentos_medicos;
GO

-- =====================================================================
-- ÍNDICES PARA OTIMIZAÇÃO DA CONSULTA DE NEGÓCIO (PEDRO)
-- =====================================================================
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'ix_manutencoes_equipamento' AND object_id = OBJECT_ID('manutencoes')
)
CREATE NONCLUSTERED INDEX ix_manutencoes_equipamento
    ON manutencoes (equipamento_id)
    INCLUDE (tipo, status);
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'ix_pecas_manutencao_custo' AND object_id = OBJECT_ID('pecas_manutencao')
)
CREATE NONCLUSTERED INDEX ix_pecas_manutencao_custo
    ON pecas_manutencao (manutencao_id)
    INCLUDE (quantidade, custo);
GO

-- =====================================================================
-- PERGUNTA DE NEGÓCIO (PEDRO):
-- Quais equipamentos geraram o maior custo total em peças de manutenção
-- e qual a posição de cada um no ranking?
-- Estruturas utilizadas: CTE, JOIN e Função de Janela (DENSE_RANK)
-- =====================================================================
WITH custos_por_equipamento AS (
    SELECT
        e.id                          AS equipamento_id,
        e.nome                        AS equipamento,
        e.numero_serie,
        c.nome                        AS categoria,
        COUNT(DISTINCT m.id)          AS qtd_manutencoes,
        SUM(pm.quantidade * pm.custo) AS custo_total_pecas
    FROM equipamentos e
    INNER JOIN categorias c
        ON c.id = e.categoria_id
    INNER JOIN manutencoes m
        ON m.equipamento_id = e.id
    INNER JOIN pecas_manutencao pm
        ON pm.manutencao_id = m.id
    GROUP BY
        e.id,
        e.nome,
        e.numero_serie,
        c.nome
)
SELECT
    DENSE_RANK() OVER (ORDER BY custo_total_pecas DESC) AS posicao_ranking,
    equipamento,
    numero_serie,
    categoria,
    qtd_manutencoes,
    custo_total_pecas
FROM custos_por_equipamento
ORDER BY posicao_ranking, equipamento;
GO

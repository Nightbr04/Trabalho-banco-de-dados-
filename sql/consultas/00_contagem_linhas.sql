USE aluguel_equipamentos_medicos;
GO

SELECT 'clientes'         AS tabela, COUNT(*) AS linhas FROM clientes
UNION ALL SELECT 'categorias',       COUNT(*) FROM categorias
UNION ALL SELECT 'funcionarios',     COUNT(*) FROM funcionarios
UNION ALL SELECT 'equipamentos',     COUNT(*) FROM equipamentos
UNION ALL SELECT 'atendimentos_crm', COUNT(*) FROM atendimentos_crm
UNION ALL SELECT 'contratos',        COUNT(*) FROM contratos
UNION ALL SELECT 'faturas',          COUNT(*) FROM faturas
UNION ALL SELECT 'manutencoes',      COUNT(*) FROM manutencoes
UNION ALL SELECT 'logistica',        COUNT(*) FROM logistica
UNION ALL SELECT 'pecas_manutencao', COUNT(*) FROM pecas_manutencao;
GO

# Dicionário de Dados — Aluguel de Equipamentos Médicos

**Banco de Dados:** `aluguel_equipamentos_medicos`  
**SGBD:** Microsoft SQL Server

---

## 1. `clientes`
Cadastro de clientes pessoa física (identificados por CPF).

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único do cliente |
| `nome` | `VARCHAR(150)` | Não | - | - | 0 caracteres | 150 caracteres | Nome completo do cliente pessoa física |
| `cpf` | `VARCHAR(11)` | Não | UK | UNIQUE; CHECK (LEN(cpf)=11 AND apenas dígitos) | 11 dígitos | 11 dígitos | CPF do cliente sem pontuação |
| `whatsapp` | `VARCHAR(20)` | Não | - | - | 0 caracteres | 20 caracteres | Número de contato via WhatsApp |
| `endereco` | `VARCHAR(200)` | Sim | - | - | 0 caracteres | 200 caracteres | Endereço completo do cliente |
| `criado_em` | `DATETIME` | Não | - | DEFAULT GETDATE() | 1753-01-01 00:00:00 | 9999-12-31 23:59:59.997 | Data e hora de cadastro do cliente |

---

## 2. `categorias`
Classificação dos tipos de equipamentos disponíveis para locação.

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único da categoria |
| `nome` | `VARCHAR(80)` | Não | UK | UNIQUE | 0 caracteres | 80 caracteres | Nome da categoria do equipamento |
| `descricao` | `VARCHAR(200)` | Sim | - | - | 0 caracteres | 200 caracteres | Descrição resumida da categoria |

---

## 3. `funcionarios`
Equipe responsável pelas entregas, coletas, atendimento e manutenções.

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único do funcionário |
| `nome` | `VARCHAR(120)` | Não | - | - | 0 caracteres | 120 caracteres | Nome completo do funcionário |
| `cargo` | `VARCHAR(60)` | Sim | - | - | 0 caracteres | 60 caracteres | Função desempenhada na empresa |
| `telefone` | `VARCHAR(20)` | Sim | - | - | 0 caracteres | 20 caracteres | Telefone de contato |

---

## 4. `equipamentos`
Registro individual de cada aparelho médico disponível no inventário.

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único do equipamento |
| `categoria_id` | `INT` | Não | FK | REFERENCES categorias(id) | -2.147.483.648 | 2.147.483.647 | Categoria à qual o equipamento pertence |
| `nome` | `VARCHAR(120)` | Não | - | - | 0 caracteres | 120 caracteres | Nome ou modelo do aparelho médico |
| `numero_serie` | `VARCHAR(60)` | Não | UK | UNIQUE | 0 caracteres | 60 caracteres | Número de série para rastreabilidade |
| `lote` | `VARCHAR(40)` | Sim | - | - | 0 caracteres | 40 caracteres | Lote de fabricação ou aquisição |
| `registro_anvisa` | `VARCHAR(40)` | Não | - | - | 0 caracteres | 40 caracteres | Número de registro do equipamento na ANVISA |
| `valor_locacao` | `DECIMAL(10,2)` | Não | - | CHECK (valor_locacao >= 0) | 0,00 | 99.999.999,99 | Valor base de locação do equipamento |
| `status` | `VARCHAR(20)` | Não | - | DEFAULT 'DISPONIVEL'; CHECK ('DISPONIVEL','LOCADO','MANUTENCAO','BAIXADO') | 0 caracteres | 20 caracteres | Situação operacional atual do aparelho |

---

## 5. `atendimentos_crm`
Histórico de contatos, orçamentos e suporte com os clientes.

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único do atendimento |
| `cliente_id` | `INT` | Não | FK | REFERENCES clientes(id) | -2.147.483.648 | 2.147.483.647 | Cliente relacionado ao contato |
| `canal` | `VARCHAR(30)` | Sim | - | - | 0 caracteres | 30 caracteres | Canal de atendimento (WhatsApp, Telefone, Email, Site) |
| `assunto` | `VARCHAR(120)` | Sim | - | - | 0 caracteres | 120 caracteres | Assunto principal do atendimento |
| `mensagem` | `VARCHAR(MAX)` | Sim | - | - | 0 caracteres | ~2 GB | Relato detalhado da interação com o cliente |
| `criado_em` | `DATETIME` | Não | - | DEFAULT GETDATE() | 1753-01-01 00:00:00 | 9999-12-31 23:59:59.997 | Data e hora do registro do atendimento |

---

## 6. `contratos`
Contratos de locação de equipamentos firmados com os clientes.

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único do contrato |
| `cliente_id` | `INT` | Não | FK | REFERENCES clientes(id) | -2.147.483.648 | 2.147.483.647 | Cliente contratante |
| `equipamento_id` | `INT` | Não | FK | REFERENCES equipamentos(id) | -2.147.483.648 | 2.147.483.647 | Equipamento locado no contrato |
| `tipo_cobranca` | `VARCHAR(20)` | Não | - | DEFAULT 'MENSAL'; CHECK ('DIARIA','MENSAL','MEDICAO') | 0 caracteres | 20 caracteres | Modalidade de cobrança da locação |
| `data_inicio` | `DATETIME` | Não | - | - | 1753-01-01 00:00:00 | 9999-12-31 23:59:59.997 | Data de início da vigência do contrato |
| `data_fim` | `DATETIME` | Sim | - | CHECK (data_fim IS NULL OR data_fim >= data_inicio) | 1753-01-01 00:00:00 | 9999-12-31 23:59:59.997 | Data de término prevista ou efetiva |
| `valor_total` | `DECIMAL(12,2)` | Não | - | DEFAULT 0; CHECK (valor_total >= 0) | 0,00 | 9.999.999.999,99 | Valor total do contrato |
| `status_contrato` | `VARCHAR(20)` | Não | - | DEFAULT 'ATIVO'; CHECK ('ATIVO','ENCERRADO','CANCELADO') | 0 caracteres | 20 caracteres | Situação atual do contrato |

---

## 7. `faturas`
Cobranças financeiras geradas a partir dos contratos de locação.

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único da fatura |
| `contrato_id` | `INT` | Não | FK | REFERENCES contratos(id) | -2.147.483.648 | 2.147.483.647 | Contrato que originou a fatura |
| `valor` | `DECIMAL(12,2)` | Não | - | CHECK (valor > 0) | 0,01 | 9.999.999.999,99 | Valor cobrado na fatura |
| `data_vencimento` | `DATE` | Não | - | - | 0001-01-01 | 9999-12-31 | Data limite para pagamento |
| `forma_pagamento` | `VARCHAR(20)` | Sim | - | - | 0 caracteres | 20 caracteres | Meio de pagamento (PIX, Boleto, Cartão, Transferência, Dinheiro) |
| `nota_fiscal` | `VARCHAR(30)` | Sim | - | - | 0 caracteres | 30 caracteres | Número da nota fiscal emitida |
| `status` | `VARCHAR(20)` | Não | - | DEFAULT 'ABERTA'; CHECK ('ABERTA','PAGA','VENCIDA','CANCELADA') | 0 caracteres | 20 caracteres | Situação financeira da fatura |

---

## 8. `manutencoes`
Histórico de intervenções preventivas e corretivas nos equipamentos.

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único da manutenção |
| `equipamento_id` | `INT` | Não | FK | REFERENCES equipamentos(id) | -2.147.483.648 | 2.147.483.647 | Equipamento submetido à manutenção |
| `funcionario_id` | `INT` | Não | FK | REFERENCES funcionarios(id) | -2.147.483.648 | 2.147.483.647 | Técnico responsável pela manutenção |
| `tipo` | `VARCHAR(20)` | Sim | - | CHECK (tipo IN ('PREVENTIVA','CORRETIVA')) | 0 caracteres | 20 caracteres | Tipo de intervenção técnica |
| `descricao` | `VARCHAR(MAX)` | Sim | - | - | 0 caracteres | ~2 GB | Relato técnico do serviço executado |
| `data_manutencao` | `DATETIME` | Não | - | DEFAULT GETDATE() | 1753-01-01 00:00:00 | 9999-12-31 23:59:59.997 | Data e hora da manutenção |
| `status` | `VARCHAR(20)` | Não | - | DEFAULT 'ABERTA' | 0 caracteres | 20 caracteres | Status atual da ordem de manutenção |

---

## 9. `logistica`
Agendamento e controle de entregas e coletas de equipamentos.

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único do agendamento |
| `contrato_id` | `INT` | Não | FK | REFERENCES contratos(id) | -2.147.483.648 | 2.147.483.647 | Contrato vinculado à entrega ou coleta |
| `funcionario_id` | `INT` | Não | FK | REFERENCES funcionarios(id) | -2.147.483.648 | 2.147.483.647 | Motorista ou responsável pela operação |
| `tipo` | `VARCHAR(20)` | Sim | - | CHECK (tipo IN ('ENTREGA','COLETA')) | 0 caracteres | 20 caracteres | Tipo de movimentação logística |
| `data_agendada` | `DATETIME` | Não | - | - | 1753-01-01 00:00:00 | 9999-12-31 23:59:59.997 | Data e hora agendadas |
| `rota` | `VARCHAR(100)` | Sim | - | - | 0 caracteres | 100 caracteres | Rota ou endereço de atendimento |
| `status` | `VARCHAR(20)` | Não | - | DEFAULT 'AGENDADA' | 0 caracteres | 20 caracteres | Status da entrega ou coleta |

---

## 10. `pecas_manutencao`
Registro das peças substituídas em cada manutenção.

| Coluna | Tipo | Nulo | Chave | Restrições / Default | Min | Max | Descrição |
| :--- | :--- | :---: | :---: | :--- | :--- | :--- | :--- |
| `id` | `INT` | Não | PK | IDENTITY(1,1) | -2.147.483.648 | 2.147.483.647 | Identificador único do item de peça |
| `manutencao_id` | `INT` | Não | FK | REFERENCES manutencoes(id) | -2.147.483.648 | 2.147.483.647 | Manutenção na qual a peça foi utilizada |
| `nome_peca` | `VARCHAR(120)` | Não | - | - | 0 caracteres | 120 caracteres | Descrição da peça substituída |
| `quantidade` | `SMALLINT` | Não | - | DEFAULT 1; CHECK (quantidade > 0) | 1 | 32.767 | Quantidade de peças utilizadas |
| `custo` | `DECIMAL(10,2)` | Não | - | DEFAULT 0; CHECK (custo >= 0) | 0,00 | 99.999.999,99 | Custo unitário da peça substituída |

---

## Índices do Banco de Dados (Clustered e Non-Clustered)

| Tabela | Nome do Índice | Tipo | Colunas Chave | Include | Único | Finalidade |
| :--- | :--- | :---: | :--- | :--- | :---: | :--- |
| `clientes` | `pk_clientes` | CLUSTERED | `id` | - | Sim | Chave primária da tabela clientes |
| `clientes` | `uq_clientes_cpf` | NONCLUSTERED | `cpf` | - | Sim | Garante unicidade do CPF e acelera busca por CPF no CRUD |
| `categorias` | `pk_categorias` | CLUSTERED | `id` | - | Sim | Chave primária da tabela categorias |
| `categorias` | `uq_categorias_nome` | NONCLUSTERED | `nome` | - | Sim | Garante unicidade do nome da categoria |
| `funcionarios` | `pk_funcionarios` | CLUSTERED | `id` | - | Sim | Chave primária da tabela funcionarios |
| `equipamentos` | `pk_equipamentos` | CLUSTERED | `id` | - | Sim | Chave primária da tabela equipamentos |
| `equipamentos` | `uq_equipamentos_numero_serie` | NONCLUSTERED | `numero_serie` | - | Sim | Rastreabilidade única por número de série |
| `atendimentos_crm` | `pk_atendimentos_crm` | CLUSTERED | `id` | - | Sim | Chave primária da tabela atendimentos_crm |
| `contratos` | `pk_contratos` | CLUSTERED | `id` | - | Sim | Chave primária da tabela contratos |
| `faturas` | `pk_faturas` | CLUSTERED | `id` | - | Sim | Chave primária da tabela faturas |
| `manutencoes` | `pk_manutencoes` | CLUSTERED | `id` | - | Sim | Chave primária da tabela manutencoes |
| `manutencoes` | `ix_manutencoes_equipamento` | NONCLUSTERED | `equipamento_id` | tipo, status | Não | Otimiza JOIN de manutenção por equipamento (Pergunta de Negócio — Pedro) |
| `logistica` | `pk_logistica` | CLUSTERED | `id` | - | Sim | Chave primária da tabela logistica |
| `pecas_manutencao` | `pk_pecas_manutencao` | CLUSTERED | `id` | - | Sim | Chave primária da tabela pecas_manutencao |
| `pecas_manutencao` | `ix_pecas_manutencao_custo` | NONCLUSTERED | `manutencao_id` | quantidade, custo | Não | Índice de cobertura para cálculo de custo de peças (Pergunta de Negócio — Pedro) |

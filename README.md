# 🗄️ Curso de Banco de Dados Relacional - DIO

Um repositório educacional focado no aprendizado progressivo de **SQL e Banco de Dados Relacional**, desenvolvido aula por aula com scripts práticos de criação, manipulação e consulta de dados.

## 📚 Conteúdo do Curso

Este repositório segue uma progressão lógica de aprendizado, começando com conceitos fundamentais de DDL (Data Definition Language), passando por DML (Data Manipulation Language) básico, até técnicas avançadas como JOINs, subconsultas e índices.

---

## 🏗️ Estrutura da Base de Dados

A base de dados utilizada ao longo do curso é uma aplicação de **Sistema de Reserva de Viagens**, com as seguintes tabelas:

### Tabela: **USUARIOS**
Armazena informações dos usuários do sistema.

```sql
CREATE TABLE usuarios (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  data_nascimento DATE NOT NULL,
  rua VARCHAR(100),
  numero VARCHAR(10),
  cidade VARCHAR(50),
  estado VARCHAR(50)
);
```

**Descrição dos campos:**
- `id`: Identificador único (chave primária)
- `nome`: Nome completo do usuário
- `email`: Email único para contato
- `data_nascimento`: Data de nascimento para cálculos de idade
- `rua, numero, cidade, estado`: Endereço detalhado do usuário

---

### Tabela: **DESTINOS**
Registra os destinos turísticos disponíveis.

```sql
CREATE TABLE destinos (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(255) NOT NULL UNIQUE,
  descricao VARCHAR(255) NOT NULL
);
```

**Descrição dos campos:**
- `id`: Identificador único (chave primária)
- `nome`: Nome único do destino
- `descricao`: Descrição detalhada do local

---

### Tabela: **RESERVAS**
Relaciona usuários com destinos, mantendo o histórico de reservas.

```sql
CREATE TABLE reservas (
  id SERIAL PRIMARY KEY,
  id_usuario INTEGER,
  id_destino INTEGER,
  data DATE,
  status VARCHAR(255) DEFAULT 'pendente',
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id) ON DELETE SET NULL,
  FOREIGN KEY (id_destino) REFERENCES destinos(id) ON DELETE SET NULL
);
```

**Descrição dos campos:**
- `id`: Identificador único (chave primária)
- `id_usuario`: Referência ao usuário que fez a reserva (chave estrangeira)
- `id_destino`: Referência ao destino reservado (chave estrangeira)
- `data`: Data da reserva
- `status`: Estado atual da reserva (pendente, confirmada, cancelada)

---

## 📖 Progressão do Aprendizado

### **AULA 3.1** - Fundamentals de DDL e DML
📂 Arquivo: `scripts_aula/aula3-1.sql`

Nesta aula, aprendemos os conceitos básicos de criação de tabelas e manipulação de dados:

#### **DDL - Data Definition Language**
Definir a estrutura das tabelas:

```sql
CREATE TABLE usuarios (
  id INT,
  nome VARCHAR(255) NOT NULL COMMENT 'Nome do usuário',
  email VARCHAR(255) NOT NULL UNIQUE COMMENT 'Endereço de e-mail do usuário',
  data_nascimento DATE NOT NULL COMMENT 'Data de nascimento do usuário',
  endereco VARCHAR(50) NOT NULL COMMENT 'Endereço do Cliente'
);
```

#### **DML - Data Manipulation Language**
Inserir dados nas tabelas:

```sql
INSERT INTO usuarios (id, nome, email, data_nascimento, endereco) VALUES 
(1, 'João Silva', 'joao@example.com', '1990-05-15', 'Rua A, 123, Cidade X, Estado Y'),
(2, 'Maria Santos', 'maria@example.com', '1985-08-22', 'Rua B, 456, Cidade Y, Estado Z'),
(3, 'Pedro Souza', 'pedro@example.com', '1998-02-10', 'Avenida C, 789, Cidade X, Estado Y');
```

#### **SELECT - Consultas Básicas**
Recuperar dados com diferentes abordagens:

```sql
-- Trazer todos os registros
SELECT * FROM usuarios;

-- Selecionar colunas específicas
SELECT nome, email FROM usuarios;

-- Filtrar com WHERE
SELECT * FROM usuarios WHERE nome = 'João Silva';

-- Filtrar por data
SELECT * FROM usuarios WHERE data_nascimento < '1990-01-01';
```

#### **LIKE - Busca com Padrões**
Encontrar registros usando caracteres curinga:

```sql
-- Busca contém "Silva"
SELECT * FROM usuarios WHERE nome LIKE '%Silva%';

-- Busca começa com "Jo", caractere qualquer "o"
SELECT * FROM usuarios WHERE nome LIKE 'Jo_o%';
```

#### **UPDATE - Atualizar Dados**
Modificar registros existentes:

```sql
UPDATE usuarios SET endereco = 'Nova Rua, 123' WHERE email = 'joao@example.com';
```

#### **DELETE - Remover Dados**
Apagar registros:

```sql
DELETE FROM reservas WHERE status = 'cancelada';
```

**Conceitos-chave:**
- ✅ Criação de tabelas com tipos de dados
- ✅ Inserção de múltiplos registros
- ✅ Consultas com filtros básicos (WHERE)
- ✅ Operador LIKE para buscas
- ✅ Atualização e exclusão de dados

---

### **AULA 3.2** - Continuação de DML
📂 Arquivo: `scripts_aula/aula3.2.sql`

Revisão e consolidação de conceitos de INSERT, SELECT, UPDATE e DELETE com dados adicionados em aula 3.1.

**Operações práticas:**

```sql
-- Consultar usuários específicos
SELECT * FROM usuarios WHERE nome = 'João Silva';

-- Busca com LIKE em diferentes padrões
SELECT * FROM usuarios WHERE nome LIKE '%Silva%';
SELECT * FROM usuarios WHERE nome LIKE 'Jo_o%';

-- Atualizar endereço
UPDATE usuarios SET endereco = 'Nova Rua, 123' WHERE email = 'joao@example.com';

-- Deletar registros cancelados
DELETE FROM reservas WHERE status = 'cancelada';
```

**Conceitos reforçados:**
- ✅ Consolidação de SELECT
- ✅ Filtros com WHERE
- ✅ Padrões LIKE
- ✅ UPDATE com condições
- ✅ DELETE com condições

---

### **AULA 3.3** - Modificação de Tabelas (ALTER TABLE)
📂 Arquivo: `scripts_aula/aula3.3.sql`

Aprender a modificar a estrutura de tabelas já criadas:

#### **Opção 1: Recriação da Tabela**
Quando a modificação é significativa:

```sql
-- Criar nova tabela com alterações
CREATE TABLE usuarios_nova (
  id INT,
  nome VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  data_nascimento DATE NOT NULL,
  endereco VARCHAR(100) NOT NULL  -- Aumentando tamanho
);

-- Copiar dados
INSERT INTO usuarios_nova SELECT * FROM usuarios;

-- Dropar tabela antiga
DROP TABLE usuarios;

-- Renomear
ALTER TABLE usuarios_nova RENAME usuarios;
```

#### **Opção 2: ALTER TABLE Direto**
Quando é uma simples mudança:

```sql
-- Modificar tamanho da coluna
ALTER TABLE usuarios MODIFY COLUMN endereco VARCHAR(100);
```

**Conceitos-chave:**
- ✅ Criação de tabelas temporárias
- ✅ Migração de dados
- ✅ DROP TABLE
- ✅ RENAME TABLE
- ✅ MODIFY COLUMN
- ✅ Planejamento de alterações em produção

---

### **AULA 3.4** - Chaves Primárias e Estrangeiras
📂 Arquivo: `scripts_aula/aula3.4.sql`

Implementar relacionamentos entre tabelas através de constraints:

#### **Primary Key (Chave Primária)**
Garantir unicidade e identificação dos registros:

```sql
-- Adicionar AUTO_INCREMENT e PRIMARY KEY
ALTER TABLE usuarios
MODIFY COLUMN id INT AUTO_INCREMENT,
ADD PRIMARY KEY (id);

ALTER TABLE destinos
MODIFY COLUMN id INT AUTO_INCREMENT,
ADD PRIMARY KEY (id);

ALTER TABLE reservas
MODIFY COLUMN id INT AUTO_INCREMENT,
ADD PRIMARY KEY (id);
```

**Benefício:** Agora podemos inserir sem especificar o ID:

```sql
INSERT INTO usuarios (nome, email, data_nascimento, endereco)
VALUES ('João Maria', 'joaomaria@example.com', '1990-01-01', 'Rua A, 123');
-- ID gerado automaticamente
```

#### **Foreign Key (Chave Estrangeira)**
Manter integridade referencial:

```sql
-- Adicionar chave estrangeira para usuários
ALTER TABLE reservas
ADD CONSTRAINT fk_reservas_usuarios
FOREIGN KEY (id_usuario) REFERENCES usuarios(id);

-- Adicionar chave estrangeira para destinos
ALTER TABLE reservas
ADD CONSTRAINT fk_reservas_destinos
FOREIGN KEY (id_destino) REFERENCES destinos(id);

-- Modificar comportamento em exclusão (CASCADE)
ALTER TABLE reservas
DROP FOREIGN KEY fk_reservas_usuarios;

ALTER TABLE reservas
ADD CONSTRAINT fk_reservas_usuarios
FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
ON DELETE CASCADE;
```

**Opções de ação:**
- `ON DELETE CASCADE`: Deleta reservas quando usuário é deletado
- `ON DELETE SET NULL`: Define como NULL (usado na aula inicial)
- `ON DELETE RESTRICT`: Impede deleção se há referências

**Conceitos-chave:**
- ✅ AUTO_INCREMENT para IDs
- ✅ PRIMARY KEY constraints
- ✅ FOREIGN KEY e integridade referencial
- ✅ Ações de deleção em cascata
- ✅ Naming conventions para constraints

---

### **AULA 3.5** - Reorganização de Colunas
📂 Arquivo: `scripts_aula/aula3.5.sql`

Normalizar dados através de desmembramento de colunas:

#### **Situação: Endereço em uma coluna**
Dados desnormalizados:

```
'Rua A, 123, Cidade X, Estado Y'
```

#### **Objetivo: Separar em colunas**
Normalizar estrutura:

```sql
-- Adicionar novas colunas
ALTER TABLE Usuarios
ADD rua VARCHAR(100),
ADD numero VARCHAR(10),
ADD cidade VARCHAR(50),
ADD estado VARCHAR(50);

-- Extrair dados usando SUBSTRING_INDEX
UPDATE usuarios
SET rua = SUBSTRING_INDEX(SUBSTRING_INDEX(endereco, ',', 1), ',', -1),
    numero = SUBSTRING_INDEX(SUBSTRING_INDEX(endereco, ',', 2), ',', -1),
    cidade = SUBSTRING_INDEX(SUBSTRING_INDEX(endereco, ',', 3), ',', -1),
    estado = SUBSTRING_INDEX(endereco, ',', -1);

-- Remover coluna antiga
ALTER TABLE usuarios
DROP COLUMN endereco;
```

**Resultado:**
```
rua: 'Rua A'
numero: '123'
cidade: 'Cidade X'
estado: 'Estado Y'
```

**Conceitos-chave:**
- ✅ Normalização de dados
- ✅ ADD COLUMN
- ✅ DROP COLUMN
- ✅ Funções de string (SUBSTRING_INDEX)
- ✅ Migração de dados estruturados

---

### **AULA 4.1** - JOINs e Subconsultas
📂 Arquivo: `scripts_aula/aula4-1.sql`

Conectar dados de múltiplas tabelas e criar consultas complexas:

#### **Inserção de Dados para Testes**
```sql
INSERT INTO usuarios (nome, email, data_nascimento, rua) 
VALUES ('Usuario sem reservas', 'semreservar@teste.com', '1990-10-10', 'Rua');

INSERT INTO destinos (nome, descricao) 
VALUES ('Destino sem reserva', 'Uma bela praia com areias brancas e mar cristalino');
```

#### **INNER JOIN - Apenas registros correspondentes**
Trazer apenas usuários que fizeram reservas:

```sql
SELECT * FROM usuarios us
INNER JOIN reservas rs ON us.id = rs.id_usuario;
```

Resultado: Apenas usuários com reservas aparecem.

#### **LEFT JOIN - Todos da tabela esquerda**
Trazer todos os usuários E suas reservas se tiverem:

```sql
SELECT * FROM usuarios us
LEFT JOIN reservas rs ON us.id = rs.id_usuario;
```

Resultado: Usuários sem reservas aparecem com valores NULL nas colunas de reservas.

#### **RIGHT JOIN - Todos da tabela direita**
Trazer todos os destinos E suas reservas se tiverem:

```sql
SELECT * FROM reservas rs
RIGHT JOIN destinos des ON des.id = rs.id_destino;
```

#### **LEFT JOIN equivalente**
```sql
SELECT * FROM destinos des
LEFT JOIN reservas rs ON des.id = rs.id_destino;
```

Resultado: Destinos sem reservas com valores NULL em colunas de reservas.

#### **Subconsultas - Consultas dentro de Consultas**

**Usuários que NÃO fizeram reserva:**
```sql
SELECT nome FROM usuarios
WHERE id NOT IN (SELECT id_usuario FROM reservas);
```

**Destinos menos populares (sem reservas):**
```sql
SELECT nome FROM destinos
WHERE id NOT IN (SELECT id_destino FROM reservas)
ORDER BY id;
```

**Contagem de reservas por usuário:**
```sql
SELECT nome, 
       (SELECT COUNT(*) FROM reservas WHERE id_usuario = usuarios.id) AS total_reservas
FROM usuarios;
```

**Conceitos-chave:**
- ✅ INNER JOIN para correspondências
- ✅ LEFT JOIN e RIGHT JOIN para inclusão de valores nulos
- ✅ ON clause para condições de junção
- ✅ Subconsultas escalares
- ✅ Subconsultas em WHERE com IN/NOT IN
- ✅ Alias de tabelas (us, rs, des)

---

### **AULA 5.1** - Funções de Agregação e GROUP BY
📂 Arquivo: `scripts_aula/aula5-1.sql`

Calcular resumos e agrupar dados:

#### **COUNT - Contar Registros**
```sql
SELECT COUNT(*) FROM usuarios;
```

#### **AVG - Média (Idade Média)**
```sql
SELECT AVG(TIMESTAMPDIFF(YEAR, data_nascimento, CURRENT_DATE())) AS idade_media
FROM usuarios;
```

#### **SUM - Soma (Soma das Idades)**
```sql
SELECT SUM(TIMESTAMPDIFF(YEAR, data_nascimento, CURRENT_DATE())) AS soma_idade
FROM usuarios;
```

#### **MIN - Menor Valor (Idade Mínima)**
```sql
SELECT MIN(TIMESTAMPDIFF(YEAR, data_nascimento, CURRENT_DATE())) AS menor_idade
FROM usuarios;
```

#### **MAX - Maior Valor (Idade Máxima)**
```sql
SELECT MAX(TIMESTAMPDIFF(YEAR, data_nascimento, CURRENT_DATE())) AS maior_idade
FROM usuarios;
```

#### **GROUP BY - Agrupar Resultados**
Quantidade de reservas por destino:

```sql
SELECT id_destino, COUNT(*) AS total_reservas 
FROM reservas 
GROUP BY id_destino;
```

#### **LIMIT - Limitar Resultados**
Primeiros 5 registros:

```sql
SELECT * FROM reservas LIMIT 5;
```

Com OFFSET (paginação):
```sql
SELECT * FROM reservas LIMIT 5 OFFSET 10;
-- Retorna registros 11-15
```

#### **ORDER BY - Ordenação**
Ordenar alfabeticamente:

```sql
SELECT nome FROM usuarios ORDER BY nome;
```

Ordenar por múltiplas colunas:
```sql
SELECT nome, data_nascimento FROM usuarios
ORDER BY data_nascimento, nome;
```

Ordem descendente:
```sql
SELECT nome, data_nascimento FROM usuarios
ORDER BY data_nascimento ASC, nome DESC;
```

**Conceitos-chave:**
- ✅ Funções de agregação (COUNT, AVG, SUM, MIN, MAX)
- ✅ GROUP BY para agrupamentos
- ✅ ORDER BY para ordenação
- ✅ LIMIT e OFFSET para paginação
- ✅ TIMESTAMPDIFF para cálculos de data
- ✅ Kombinação de agregações

---

### **AULA 5.2** - Inserção em Massa e Índices
📂 Arquivo: `scripts_aula/aula5-2.sql`

Carregar grandes volumes de dados e otimizar consultas:

#### **Inserção em Massa**
Adicionar múltiplos usuários em uma única declaração:

```sql
INSERT INTO usuarios (nome, email, data_nascimento, rua) VALUES
('João Silva', 'joao.silva@example.com', '1990-01-01', 'Rua A'),
('Maria Santos', 'maria.santos@example.com', '1992-03-15', 'Rua B'),
('Pedro Almeida', 'pedro.almeida@example.com', '1985-07-10', 'Rua C'),
-- ... mais 27 usuários
('Pedro Lima', 'pedro.lima@example.com', '1996-09-27', 'Av. D');
```

Total de 30 registros inseridos em uma única operação.

#### **EXPLAIN - Análise de Execução**
Entender como a query é executada:

```sql
EXPLAIN SELECT * FROM usuarios WHERE nome = "Maria";
```

**Sem índice:** Scan sequencial (inefficient)

#### **Criar Índice**
Otimizar buscas por nome:

```sql
CREATE INDEX idx_nome ON usuarios (nome);
```

#### **EXPLAIN após Índice**
```sql
EXPLAIN SELECT * FROM usuarios WHERE nome = "Maria";
```

**Com índice:** Uso de índice (efficient)

#### **EXPLAIN em JOINs**
Analisar performance de consultas complexas:

```sql
EXPLAIN SELECT * FROM usuarios us
INNER JOIN reservas rs ON us.id = rs.id_usuario
WHERE nome = "Maria";
```

**Conceitos-chave:**
- ✅ INSERT com múltiplos VALUES
- ✅ EXPLAIN para análise de performance
- ✅ Índices para otimização
- ✅ CREATE INDEX syntax
- ✅ Query plans e execution strategy

---

### **SCRIPT INICIAL** - Criação Completa da Base
📂 Arquivo: `db_scripts/001_create_tables.sql`

Script PostgreSQL que cria a estrutura completa:

```sql
-- Banco: viagens

CREATE TABLE destinos (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(255) NOT NULL UNIQUE,
  descricao VARCHAR(255) NOT NULL
);

CREATE TABLE usuarios (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL,
  data_nascimento DATE NOT NULL,
  endereco VARCHAR(150) DEFAULT NULL
);

CREATE TABLE reservas (
  id SERIAL PRIMARY KEY,
  id_usuario INTEGER DEFAULT NULL,
  id_destino INTEGER DEFAULT NULL,
  data DATE DEFAULT NULL,
  status VARCHAR(255) DEFAULT 'pendente'
);

-- Índices
CREATE UNIQUE INDEX idx_destinos_nome ON destinos(nome);
CREATE INDEX idx_reservas_usuarios ON reservas(id_usuario);
CREATE INDEX idx_reservas_destinos ON reservas(id_destino);

-- Foreign Keys
ALTER TABLE reservas
  ADD CONSTRAINT fk_reservas_usuarios FOREIGN KEY (id_usuario) REFERENCES usuarios(id) ON DELETE SET NULL,
  ADD CONSTRAINT fk_reservas_destinos FOREIGN KEY (id_destino) REFERENCES destinos(id) ON DELETE SET NULL;
```

---

## 🛠️ Como Utilizar

### 1️⃣ **Criar a Base de Dados**
Execute o script inicial para criar tabelas e estruturas:

```bash
psql -U usuario -d database -f db_scripts/001_create_tables.sql
```

### 2️⃣ **Executar Aulas na Sequência**
Acompanhe as aulas na ordem:

```bash
psql -U usuario -d database -f scripts_aula/aula3-1.sql
psql -U usuario -d database -f scripts_aula/aula3.2.sql
psql -U usuario -d database -f scripts_aula/aula3.3.sql
# ... e assim por diante
```

### 3️⃣ **Executar Manualmente**
Abra um cliente SQL (psql, pgAdmin, DBeaver) e execute os comandos.

---

## 📊 Modelo ER (Entidade-Relacionamento)

```
┌─────────────────┐        ┌──────────────────┐        ┌─────────────────┐
│    USUARIOS     │        │     RESERVAS     │        │    DESTINOS     │
├─────────────────┤        ├──────────────────┤        ├─────────────────┤
│ id (PK)         │◄───────│ id_usuario (FK)  │        │ id (PK)         │
│ nome            │        │ id_destino (FK)──┼────────│ nome (UNIQUE)   │
│ email (UNIQUE)  │        │ data             │        │ descricao       │
│ data_nascimento │        │ status           │        └─────────────────┘
│ rua             │        └──────────────────┘
│ numero          │
│ cidade          │
│ estado          │
└─────────────────┘

Relacionamento: Muitos-para-Muitos (N:N)
- Um USUARIO pode fazer múltiplas RESERVAS
- Um DESTINO pode ter múltiplas RESERVAS
- RESERVAS funciona como tabela de junção
```

---

## 🎯 Tópicos Cobertos

| Aula | Tópico | Arquivo | Nível |
|------|--------|---------|-------|
| 3.1 | DDL & DML Básico | aula3-1.sql | Iniciante |
| 3.2 | Consolidação DML | aula3.2.sql | Iniciante |
| 3.3 | ALTER TABLE | aula3.3.sql | Iniciante |
| 3.4 | Primary & Foreign Keys | aula3.4.sql | Intermediário |
| 3.5 | Normalização de Dados | aula3.5.sql | Intermediário |
| 4.1 | JOINs & Subconsultas | aula4-1.sql | Intermediário |
| 5.1 | Agregações & Agrupamento | aula5-1.sql | Intermediário |
| 5.2 | Índices & Performance | aula5-2.sql | Avançado |

---

## 💡 Exemplos Práticos

### Exemplo 1: Encontrar usuários que não fizeram reservas
```sql
SELECT nome FROM usuarios
WHERE id NOT IN (SELECT id_usuario FROM reservas);
```

### Exemplo 2: Listar destinos com contagem de reservas
```sql
SELECT d.nome, COUNT(r.id) AS total_reservas
FROM destinos d
LEFT JOIN reservas r ON d.id = r.id_destino
GROUP BY d.id, d.nome
ORDER BY total_reservas DESC;
```

### Exemplo 3: Relatório de idade média por reserva
```sql
SELECT 
  u.nome,
  AVG(TIMESTAMPDIFF(YEAR, u.data_nascimento, CURRENT_DATE())) AS idade,
  COUNT(r.id) AS total_reservas
FROM usuarios u
LEFT JOIN reservas r ON u.id = r.id_usuario
GROUP BY u.id, u.nome
ORDER BY u.nome;
```

---

## 📝 Notas Importantes

- 🔴 **Compatibilidade:** Scripts originais em MySQL/MariaDB; versão PostgreSQL disponível em `001_create_tables.sql`
- ⚠️ **Dados de Teste:** Use sementes em `db_scripts/seeds/` para popular dados
- 🔒 **Integridade:** Chaves estrangeiras garantem consistência dos relacionamentos
- ⚡ **Performance:** Índices devem ser criados em colunas frequentemente filtradas

---

## 🚀 Próximos Passos

Após completar todas as aulas, experimente:

1. **Criar stored procedures** para operações comuns
2. **Implementar views** para consultas complexas
3. **Adicionar triggers** para validações automáticas
4. **Otimizar queries** usando EXPLAIN e índices compostos
5. **Backup e recovery** - implementar rotinas de segurança

---

## 📚 Referências

- [PostgreSQL Official Docs](https://www.postgresql.org/docs/)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [W3Schools SQL Tutorial](https://www.w3schools.com/sql/)

---

**Desenvolvido como parte do curso DIO de Banco de Dados Relacional** 📚🎓
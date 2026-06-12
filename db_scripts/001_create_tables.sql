-- PostgreSQL SQL Script
-- Convertido de MariaDB/MySQL para PostgreSQL
-- Data: 11-Jun-2026

BEGIN;
SET CLIENT_ENCODING = 'UTF8';

-- Banco de dados: viagens

-- --------------------------------------------------------
-- Tabela: destinos
-- --------------------------------------------------------

CREATE TABLE destinos (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(255) NOT NULL UNIQUE,
  descricao VARCHAR(255) NOT NULL
);

-- --------------------------------------------------------
-- Tabela: reservas
-- --------------------------------------------------------

CREATE TABLE reservas (
  id SERIAL PRIMARY KEY,
  id_usuario INTEGER DEFAULT NULL,
  id_destino INTEGER DEFAULT NULL,
  data DATE DEFAULT NULL,
  status VARCHAR(255) DEFAULT 'pendente'
);

-- --------------------------------------------------------
-- Tabela: usuarios
-- --------------------------------------------------------

CREATE TABLE usuarios (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL,
  data_nascimento DATE NOT NULL,
  endereco VARCHAR(150) DEFAULT NULL
);

-- --------------------------------------------------------
-- Índices e Constraints
-- --------------------------------------------------------

-- Índices para tabela destinos
CREATE UNIQUE INDEX idx_destinos_nome ON destinos(nome);

-- Índices para tabela reservas
CREATE INDEX idx_reservas_usuarios ON reservas(id_usuario);
CREATE INDEX idx_reservas_destinos ON reservas(id_destino);

-- --------------------------------------------------------
-- Chaves Estrangeiras
-- --------------------------------------------------------

ALTER TABLE reservas
  ADD CONSTRAINT fk_reservas_usuarios FOREIGN KEY (id_usuario) REFERENCES usuarios(id) ON DELETE SET NULL,
  ADD CONSTRAINT fk_reservas_destinos FOREIGN KEY (id_destino) REFERENCES destinos(id) ON DELETE SET NULL;

COMMIT;

-- PostgreSQL SQL Script
-- Carregar mais dados fictícios no banco de viagens
-- Data: 11-Jun-2026

BEGIN;
SET CLIENT_ENCODING = 'UTF8';

-- ========================================
-- LIMPEZA DE DADOS EXISTENTES (opcional)
-- ========================================
-- Descomente as linhas abaixo se quiser limpar os dados antes de recarregar
-- DELETE FROM reservas;
-- DELETE FROM destinos;
-- DELETE FROM usuarios;
-- ALTER SEQUENCE usuarios_id_seq RESTART WITH 1;
-- ALTER SEQUENCE destinos_id_seq RESTART WITH 1;
-- ALTER SEQUENCE reservas_id_seq RESTART WITH 1;

-- ========================================
-- DADOS DA TABELA: usuarios
-- ========================================

INSERT INTO usuarios (nome, email, data_nascimento, endereco) VALUES
('Danilo Vieira', 'danilo@email.com', '1983-05-18', 'Rua da Pomba S/N - Camaçari/Ba'),
('Pedro Varzea', 'pedro@email.com', '1987-02-18', 'Rua da Calça 100 - Ribeira/Ba'),
('Maria Nadegas', 'maria@email.com', '1992-04-01', 'Rua da Pedra 09 - Malhadas/Ba'),
('Mirian Marqueza', 'marquez@email.com', '1972-09-11', 'Rua do Pau - Vera Cruz/Ba'),
('Anderson Silva', 'anderson.silva@email.com', '1990-03-22', 'Av. Paulista 1000 - São Paulo/SP'),
('Carla Mendes', 'carla.mendes@email.com', '1988-07-14', 'Rua das Flores 250 - Salvador/Ba'),
('Ricardo Costa', 'ricardo.costa@email.com', '1995-11-30', 'Praia do Farol 500 - Barra/Ba'),
('Juliana Rocha', 'juliana.rocha@email.com', '1986-01-05', 'Av. Beira Mar 1200 - Recife/Pe'),
('Bruno Martins', 'bruno.martins@email.com', '1993-06-17', 'Rua Libertadores 456 - Fortaleza/Ce'),
('Fernanda Gomes', 'fernanda.gomes@email.com', '1991-09-28', 'Praia dos Milagres 789 - Maceió/Al'),
('Roberto Alves', 'roberto.alves@email.com', '1980-12-03', 'Av. Atlântica 2000 - Manaus/Am'),
('Sophia Lima', 'sophia.lima@email.com', '1994-04-19', 'Rua Ipanema 350 - Rio de Janeiro/Rj');

-- Redefinir a sequência para o valor máximo de id
SELECT setval('usuarios_id_seq', (SELECT MAX(id) FROM usuarios));

-- ========================================
-- DADOS DA TABELA: destinos
-- ========================================

INSERT INTO destinos (nome, descricao) VALUES
('Praia do Rosa', 'Linda Praia com águas azuis cristalinas'),
('Ilha da Vera', 'Ilha de Verão com muita tranquilidade'),
('Praia do Saco', 'Praia famosa em Aracajú'),
('Lençóis Maranhenses', 'Paisagem única com lagoas cristalinas entre dunas'),
('Jericoacoara', 'Praia selvagem com falésias coloridas'),
('Maragogi', 'Paraíso de corais e água transparente'),
('Baía da Traição', 'Praia paradisíaca com águas calmas'),
('Praia da Pipa', 'Praia com ondas perfeitas para surfe'),
('Fernando de Noronha', 'Arquipélago preservado com biodiversidade única');

-- Redefinir a sequência para o valor máximo de id
SELECT setval('destinos_id_seq', (SELECT MAX(id) FROM destinos));

-- ========================================
-- DADOS DA TABELA: reservas
-- ========================================

INSERT INTO reservas (id_usuario, id_destino, data, status) VALUES
(1, 1, '2026-06-15', 'CONFIRMADA'),
(2, 3, '2026-07-01', 'PENDENTE'),
(3, 2, '2026-06-20', 'CONFIRMADA'),
(4, 1, '2026-08-10', 'CONFIRMADA'),
(5, 4, '2026-07-15', 'CONFIRMADA'),
(6, 5, '2026-06-25', 'PENDENTE'),
(7, 6, '2026-08-01', 'CONFIRMADA'),
(8, 2, '2026-07-10', 'CONFIRMADA'),
(9, 7, '2026-09-05', 'PENDENTE'),
(10, 3, '2026-08-20', 'CONFIRMADA'),
(11, 4, '2026-07-22', 'CONFIRMADA'),
(12, 5, '2026-09-15', 'CONFIRMADA'),
(1, 6, '2026-08-30', 'PENDENTE'),
(3, 7, '2026-09-01', 'CONFIRMADA'),
(5, 8, '2026-10-01', 'CONFIRMADA'),
(2, 9, '2026-10-15', 'CONFIRMADA'),
(4, 4, '2026-11-01', 'PENDENTE'),
(6, 1, '2026-10-10', 'CONFIRMADA'),
(8, 3, '2026-11-05', 'CONFIRMADA'),
(10, 2, '2026-11-20', 'PENDENTE');

-- Redefinir a sequência para o valor máximo de id
SELECT setval('reservas_id_seq', (SELECT MAX(id) FROM reservas));

-- ========================================
-- FIM DA CARGA DE DADOS
-- ========================================

COMMIT;

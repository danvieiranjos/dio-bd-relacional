-- PostgreSQL SQL Script
-- Carregar destinos no banco de viagens
-- Total: 30 destinos
-- Data: 11-Jun-2026

BEGIN;
SET CLIENT_ENCODING = 'UTF8';

-- ========================================
-- INSERIR DADOS - DESTINOS (30 registros)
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
('Fernando de Noronha', 'Arquipélago preservado com biodiversidade única'),
('Copacabana', 'Icônica praia do Rio com vida noturna animada'),
('Ipanema', 'Praia famosa por beleza e elegância'),
('Leme', 'Pequena praia com vista para a baía'),
('Barra da Tijuca', 'Grande praia moderna com areia branca'),
('Praia do Flamengo', 'Praia urbana com vista para o Pão de Açúcar'),
('Guarujá', 'Balneário paulista com praias variadas'),
('Santos', 'Praia tradicional com calçadão famoso'),
('Ubatuba', 'Litoral com 20 praias e muita natureza'),
('Paraty', 'Histórico porto colonial com praias virgens'),
('Ilhabela', 'Arquipélago com praias paradisíacas'),
('Maresias', 'Praia brava com ondas para praticantes de esportes'),
('Camboinhas', 'Pequena enseada com repouso e tranquilidade'),
('Galheta', 'Praia selvagem com acesso difícil e natureza intocada'),
('Brava', 'Praia brava com piscinas naturais'),
('Mole', 'Praia movimentada com muita juventude'),
('Lagoinha', 'Praia pequena e calma em Bombinhas'),
('Bombas', 'Praia tranquila perfeita para famílias'),
('Arvoredo', 'Praia selvagem com trilhas para caminhar'),
('Moreia', 'Pequenininha enseada entre rochas'),
('Sepultura', 'Praia semi-selvagem com pouca movimentação'),
('Tainha', 'Praia ampla e bonita em Bombinhas');

-- Redefinir a sequência para o valor máximo de id
SELECT setval('destinos_id_seq', (SELECT MAX(id) FROM destinos));

COMMIT;

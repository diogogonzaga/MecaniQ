-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 28-Dez-2026 às 16:13
-- Versão do servidor: 10.4.32-MariaDB
-- versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `mecaniq`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `oficinas`
--

CREATE TABLE `oficinas` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `address` varchar(100) NOT NULL,
  `mail` varchar(50) NOT NULL,
  `telefone` int(9) NOT NULL,
  `dias_disponiveis` varchar(50) NOT NULL,
  `hora_abertura` time NOT NULL DEFAULT '09:00:00',
  `hora_fecho` time NOT NULL DEFAULT '18:00:00',
  `pass` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `oficinas`
--

INSERT INTO `oficinas` (`id`, `name`, `address`, `mail`, `telefone`, `dias_disponiveis`, `hora_abertura`, `hora_fecho`, `pass`) VALUES
(1, 'Auto Mecânica Central', 'Rua de Santa Catarina 450, Porto', 'central@mecaniq.pt', 220111001, 'Seg a Sex', '08:30:00', '18:30:00', 'demo_pass_01'),
(2, 'Oficina do Norte', 'Av. da Boavista 1200, Porto', 'norte@mecaniq.pt', 220111002, 'Seg a Sáb', '09:00:00', '19:00:00', 'demo_pass_02'),
(3, 'Gaia Auto Service', 'Rua Soares dos Reis 310, Vila Nova de Gaia', 'gaia@mecaniq.pt', 220111003, 'Seg a Sex', '08:00:00', '18:00:00', 'demo_pass_03'),
(4, 'Maia Auto Diagnóstico', 'Rua Padre António 88, Maia', 'maia@mecaniq.pt', 220111004, 'Seg a Sex', '08:30:00', '18:30:00', 'demo_pass_04'),
(5, 'Matosinhos Auto Hub', 'Rua Brito Capelo 540, Matosinhos', 'matosinhos@mecaniq.pt', 220111005, 'Seg a Sáb', '09:00:00', '18:00:00', 'demo_pass_05'),
(6, 'Braga Motor Center', 'Av. Liberdade 215, Braga', 'braga@mecaniq.pt', 253111006, 'Seg a Sex', '08:30:00', '18:30:00', 'demo_pass_06'),
(7, 'Minho Reparações', 'Rua do Carmo 74, Braga', 'minho@mecaniq.pt', 253111007, 'Seg a Sex', '09:00:00', '18:30:00', 'demo_pass_07'),
(8, 'Guimarães Auto Club', 'Alameda São Dâmaso 19, Guimarães', 'guimaraes@mecaniq.pt', 253111008, 'Seg a Sáb', '08:30:00', '18:00:00', 'demo_pass_08'),
(9, 'Viana Auto Oficina', 'Av. dos Combatentes 102, Viana do Castelo', 'viana@mecaniq.pt', 258111009, 'Seg a Sex', '08:30:00', '18:00:00', 'demo_pass_09'),
(10, 'Lisboa Auto Repara', 'Av. de Roma 145, Lisboa', 'lisboa@mecaniq.pt', 210111010, 'Seg a Sex', '08:30:00', '19:00:00', 'demo_pass_10'),
(11, 'Tejo Mecânica Geral', 'Rua da Prata 260, Lisboa', 'tejo@mecaniq.pt', 210111011, 'Seg a Sáb', '09:00:00', '19:00:00', 'demo_pass_11'),
(12, 'Sintra Auto Técnico', 'Av. Heliodoro Salgado 55, Sintra', 'sintra@mecaniq.pt', 210111012, 'Seg a Sex', '08:30:00', '18:30:00', 'demo_pass_12'),
(13, 'Cascais Motor Lab', 'Rua Visconde da Luz 91, Cascais', 'cascais@mecaniq.pt', 210111013, 'Seg a Sex', '09:00:00', '18:30:00', 'demo_pass_13'),
(14, 'Coimbra Auto Centro', 'Av. Fernão de Magalhães 320, Coimbra', 'coimbra@mecaniq.pt', 239111014, 'Seg a Sex', '08:30:00', '18:30:00', 'demo_pass_14'),
(15, 'Mondego Mecânica', 'Rua Ferreira Borges 128, Coimbra', 'mondego@mecaniq.pt', 239111015, 'Seg a Sáb', '09:00:00', '18:00:00', 'demo_pass_15'),
(16, 'Aveiro Auto Works', 'Rua Direita 204, Aveiro', 'aveiro@mecaniq.pt', 234111016, 'Seg a Sex', '08:30:00', '18:30:00', 'demo_pass_16'),
(17, 'Ria Auto Reparações', 'Av. Dr. Lourenço Peixinho 77, Aveiro', 'ria@mecaniq.pt', 234111017, 'Seg a Sex', '09:00:00', '18:30:00', 'demo_pass_17'),
(18, 'Leiria Mecânica Sul', 'Rua de Tomar 163, Leiria', 'leiria@mecaniq.pt', 244111018, 'Seg a Sex', '08:30:00', '18:00:00', 'demo_pass_18'),
(19, 'Viseu Motor Service', 'Av. Alberto Sampaio 84, Viseu', 'viseu@mecaniq.pt', 232111019, 'Seg a Sáb', '08:30:00', '18:30:00', 'demo_pass_19'),
(20, 'Setúbal Auto Técnica', 'Av. Luísa Todi 410, Setúbal', 'setubal@mecaniq.pt', 265111020, 'Seg a Sex', '08:30:00', '18:30:00', 'demo_pass_20'),
(21, 'Almada Motor Center', 'Rua Capitão Leitão 118, Almada', 'almada@mecaniq.pt', 210111021, 'Seg a Sex', '09:00:00', '18:30:00', 'demo_pass_21'),
(22, 'Évora Mecânica Real', 'Rua da República 65, Évora', 'evora@mecaniq.pt', 266111022, 'Seg a Sex', '08:30:00', '18:00:00', 'demo_pass_22'),
(23, 'Faro Auto Serviço', 'Rua de Santo António 230, Faro', 'faro@mecaniq.pt', 289111023, 'Seg a Sex', '08:30:00', '18:30:00', 'demo_pass_23'),
(24, 'Algarve Motor Point', 'Av. 5 de Outubro 95, Faro', 'algarve@mecaniq.pt', 289111024, 'Seg a Sáb', '09:00:00', '18:30:00', 'demo_pass_24'),
(25, 'Portimão Auto Tech', 'Rua do Comércio 142, Portimão', 'portimao@mecaniq.pt', 282111025, 'Seg a Sex', '08:30:00', '18:00:00', 'demo_pass_25'),
(26, 'José das Coibes', 'rua do nao sei', 'teste@gmail.com', 916739874, 'seg,ter,qua,qui,sex,sab', '09:00:00', '18:00:00', '$2y$10$85ux/XeTRoirpsGpdpWPOe0ejNMoACqarVzHUJPxRU7fPhI1m6HX.'),
(27, 'Machado', 'Canelas', 'aem@aem.pt', 917451738, 'seg,ter,qua,qui,sex,sab', '09:00:00', '18:00:00', '$2y$10$hXmYoAKPgviQgNWytBE57O.YbbznD98ct2BPSmoAV.9YiPCjZsA.C'),
(28, 'testeeeeeee', 'rua do nao sei', 'teste@gmail.com', 917451738, 'seg,ter,qua,qui,sex', '09:00:00', '18:00:00', '$2y$10$TuLGU/T7jEpNjrk7uGZDD.tEv1uh9BsL8yxIhU4daw.DQ0rVQ5duS'),
(29, 'Diogogongas teste teste 1 2', 'Rua do Coteiro', 'dg@gmail.com', 912345678, 'seg', '10:00:00', '10:01:00', '$2y$10$F5bNuioUK.jJxjvYM8Wu2uTtEhUy//bMEYZfnorjrTS/jnVof9XMe');

-- --------------------------------------------------------

--
-- Estrutura da tabela `servicos`
--

CREATE TABLE `servicos` (
  `id` int(11) NOT NULL,
  `oficina_id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `preco` decimal(8,2) NOT NULL,
  `duracao_min` int(11) DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `servicos`
--

INSERT INTO `servicos` (`id`, `oficina_id`, `nome`, `descricao`, `preco`, `duracao_min`, `ativo`) VALUES
(1, 1, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 132.72, 120, 1),
(2, 1, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 53.36, 45, 1),
(3, 1, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 88.60, 60, 1),
(4, 1, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 32.96, 30, 1),
(5, 2, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 116.36, 120, 1),
(6, 2, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 83.81, 45, 1),
(7, 2, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 116.46, 60, 1),
(8, 2, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 39.19, 30, 1),
(9, 3, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 97.19, 120, 1),
(10, 3, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 79.14, 45, 1),
(11, 3, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 74.56, 60, 1),
(12, 3, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 27.71, 30, 1),
(13, 4, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 96.45, 120, 1),
(14, 4, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 52.13, 45, 1),
(15, 4, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 110.58, 60, 1),
(16, 4, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 35.23, 30, 1),
(17, 5, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 134.16, 120, 1),
(18, 5, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 83.79, 45, 1),
(19, 5, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 74.39, 60, 1),
(20, 5, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 43.61, 30, 1),
(21, 6, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 109.73, 120, 1),
(22, 6, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 53.74, 45, 1),
(23, 6, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 90.34, 60, 1),
(24, 6, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 36.22, 30, 1),
(25, 7, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 155.27, 120, 1),
(26, 7, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 59.36, 45, 1),
(27, 7, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 76.65, 60, 1),
(28, 7, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 44.55, 30, 1),
(29, 8, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 114.18, 120, 1),
(30, 8, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 61.98, 45, 1),
(31, 8, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 81.51, 60, 1),
(32, 8, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 25.68, 30, 1),
(33, 9, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 111.52, 120, 1),
(34, 9, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 64.94, 45, 1),
(35, 9, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 108.11, 60, 1),
(36, 9, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 30.60, 30, 1),
(37, 10, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 148.84, 120, 1),
(38, 10, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 67.93, 45, 1),
(39, 10, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 95.76, 60, 1),
(40, 10, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 21.90, 30, 1),
(41, 11, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 144.18, 120, 1),
(42, 11, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 56.38, 45, 1),
(43, 11, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 82.33, 60, 1),
(44, 11, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 38.04, 30, 1),
(45, 12, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 141.41, 120, 1),
(46, 12, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 51.00, 45, 1),
(47, 12, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 106.84, 60, 1),
(48, 12, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 28.84, 30, 1),
(49, 13, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 129.08, 120, 1),
(50, 13, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 59.91, 45, 1),
(51, 13, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 87.15, 60, 1),
(52, 13, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 42.40, 30, 1),
(53, 14, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 113.98, 120, 1),
(54, 14, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 71.73, 45, 1),
(55, 14, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 94.01, 60, 1),
(56, 14, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 35.81, 30, 1),
(57, 15, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 135.62, 120, 1),
(58, 15, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 45.16, 45, 1),
(59, 15, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 80.38, 60, 1),
(60, 15, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 29.64, 30, 1),
(61, 16, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 101.28, 120, 1),
(62, 16, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 56.67, 45, 1),
(63, 16, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 75.40, 60, 1),
(64, 16, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 21.75, 30, 1),
(65, 17, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 149.86, 120, 1),
(66, 17, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 73.32, 45, 1),
(67, 17, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 75.39, 60, 1),
(68, 17, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 40.52, 30, 1),
(69, 18, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 132.63, 120, 1),
(70, 18, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 54.01, 45, 1),
(71, 18, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 93.24, 60, 1),
(72, 18, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 42.29, 30, 1),
(73, 19, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 159.27, 120, 1),
(74, 19, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 81.63, 45, 1),
(75, 19, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 110.31, 60, 1),
(76, 19, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 29.30, 30, 1),
(77, 20, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 122.21, 120, 1),
(78, 20, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 78.11, 45, 1),
(79, 20, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 118.47, 60, 1),
(80, 20, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 29.44, 30, 1),
(81, 21, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 163.03, 120, 1),
(82, 21, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 74.06, 45, 1),
(83, 21, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 104.44, 60, 1),
(84, 21, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 30.15, 30, 1),
(85, 22, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 156.47, 120, 1),
(86, 22, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 51.93, 45, 1),
(87, 22, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 77.74, 60, 1),
(88, 22, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 35.96, 30, 1),
(89, 23, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 129.83, 120, 1),
(90, 23, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 67.90, 45, 1),
(91, 23, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 85.31, 60, 1),
(92, 23, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 23.23, 30, 1),
(93, 24, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 132.70, 120, 1),
(94, 24, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 57.20, 45, 1),
(95, 24, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 115.00, 60, 1),
(96, 24, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 35.76, 30, 1),
(97, 25, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 124.71, 120, 1),
(98, 25, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 54.26, 45, 1),
(99, 25, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 113.63, 60, 1),
(100, 25, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 38.15, 30, 1),
(101, 26, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 163.48, 120, 1),
(102, 26, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 73.52, 45, 1),
(103, 26, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 99.69, 60, 1),
(104, 26, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 20.35, 30, 1),
(105, 27, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 107.41, 120, 1),
(106, 27, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 78.80, 45, 1),
(107, 27, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 103.10, 60, 1),
(108, 27, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 43.23, 30, 1),
(109, 28, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 134.74, 120, 1),
(110, 28, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 47.04, 45, 1),
(111, 28, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 95.34, 60, 1),
(112, 28, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 35.14, 30, 1),
(113, 29, 'Revisão Completa', 'Troca de óleo, filtros e verificação geral de segurança.', 121.10, 120, 1),
(114, 29, 'Mudança de Óleo e Filtro', 'Substituição de óleo sintético (até 5L) e filtro de óleo.', 46.89, 45, 1),
(115, 29, 'Substituição de Pastilhas de Travão', 'Troca de pastilhas dianteiras com verificação de discos.', 71.51, 60, 1),
(116, 29, 'Diagnóstico Eletrónico', 'Leitura e limpeza de erros via OBD2.', 31.24, 30, 1);

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `oficinas`
--
ALTER TABLE `oficinas`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `servicos`
--
ALTER TABLE `servicos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_servicos_oficina` (`oficina_id`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `oficinas`
--
ALTER TABLE `oficinas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de tabela `servicos`
--
ALTER TABLE `servicos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `servicos`
--
ALTER TABLE `servicos`
  ADD CONSTRAINT `fk_servicos_oficina` FOREIGN KEY (`oficina_id`) REFERENCES `oficinas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

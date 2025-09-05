-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05/09/2025 às 16:52
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `associacao_sabrina_e_yasmin`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `associados`
--

CREATE TABLE `associados` (
  `id_associado` int(11) NOT NULL,
  `nome_completo` varchar(255) NOT NULL,
  `email` varchar(11) NOT NULL,
  `cpf` varchar(255) NOT NULL,
  `cidade` varchar(255) NOT NULL,
  `comunidade` varchar(255) NOT NULL,
  `cep` varchar(8) NOT NULL,
  `data_associado` date NOT NULL,
  `telefone` varchar(15) NOT NULL,
  `profissão` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `associados`
--

INSERT INTO `associados` (`id_associado`, `nome_completo`, `email`, `cpf`, `cidade`, `comunidade`, `cep`, `data_associado`, `telefone`, `profissão`) VALUES
(1, 'sabrina almeida', 'almeidasabr', '128.234.498-32', 'belo horizonte', 'campos gerais', '32.365.0', '2023-03-12', '999562410', 'pisicologa'),
(2, 'lara queiroz', 'lara2342@gm', '233.557.987-43', 'luislandia', 'campos verdes', '23.300-0', '2024-04-10', '999674503', 'advogada'),
(3, 'maya hawks', 'maya4431@gm', '123-456-789-00', 'montesclaros', 'alterosa', '34.300-9', '0000-00-00', '987564322', 'professora'),
(4, 'joaquim fernandes', 'fernandes32', '234.128.342-89', 'salvador', 'olhos dagua', '43.300-6', '0000-00-00', '997345622', 'advogado'),
(5, 'darlene de jesus', 'darlene3281', '565.888.678-77', 'sao francisco', 'quatis', '39.300-0', '0000-00-00', '995764322', 'medica');

-- --------------------------------------------------------

--
-- Estrutura para tabela `contribuicao`
--

CREATE TABLE `contribuicao` (
  `id_contribuicao` int(11) NOT NULL,
  `data_vencimento` date NOT NULL,
  `valor_pago` float NOT NULL,
  `mes_referencia` varchar(50) NOT NULL,
  `pedencia` varchar(255) NOT NULL,
  `data_pagamento` date NOT NULL,
  `status` varchar(255) NOT NULL,
  `id_associado` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `contribuicao`
--

INSERT INTO `contribuicao` (`id_contribuicao`, `data_vencimento`, `valor_pago`, `mes_referencia`, `pedencia`, `data_pagamento`, `status`, `id_associado`) VALUES
(1, '2025-09-01', 100, 'Janeiro 2025', 'Nao ha', '2025-09-02', 'Pago', 1),
(2, '2025-09-01', 100, 'Janeiro 2025', 'Nao ha', '2025-09-02', 'Pago', 2),
(3, '2025-09-01', 100, 'Janeiro 2025', 'Nao ha', '2025-09-02', 'Pago', 3),
(4, '2025-09-01', 100, 'Janeiro 2025', 'Nao ha', '2025-09-02', 'Pago', 4),
(5, '2025-09-01', 100, 'Janeiro 2025', 'Nao ha', '2025-09-02', 'Pago', 5);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `associados`
--
ALTER TABLE `associados`
  ADD PRIMARY KEY (`id_associado`);

--
-- Índices de tabela `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD PRIMARY KEY (`id_contribuicao`),
  ADD KEY `id_associado` (`id_associado`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD CONSTRAINT `contribuicao_ibfk_1` FOREIGN KEY (`id_associado`) REFERENCES `associados` (`id_associado`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

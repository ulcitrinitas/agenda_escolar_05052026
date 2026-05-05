-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05-Maio-2026 às 13:29
-- Versão do servidor: 10.3.16-MariaDB
-- versão do PHP: 7.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `bdescolar`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `aluno`
--

CREATE TABLE `aluno` (
  `rm` int(11) NOT NULL,
  `nomeAluno` varchar(128) DEFAULT NULL,
  `telAluno` varchar(32) DEFAULT NULL,
  `emailAluno` varchar(128) DEFAULT NULL,
  `nascAluno` varchar(32) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Extraindo dados da tabela `aluno`
--

INSERT INTO `aluno` (`rm`, `nomeAluno`, `telAluno`, `emailAluno`, `nascAluno`, `created_at`) VALUES
(1, 'Rovilson', '912121212', 'rovs@rovs.com', '20-04-2005', '2026-04-28 09:14:47'),
(2, 'Maria', '(21) 99876-5432', 'marias@maria.com', '24-05-2007', '2026-04-28 09:14:47'),
(3, 'João Silva', '(11) 91234-5678', 'joao@email.com', '08-08-2004', '2026-04-28 09:14:47');

-- --------------------------------------------------------

--
-- Estrutura da tabela `disciplina`
--

CREATE TABLE `disciplina` (
  `idDisc` int(11) NOT NULL,
  `nomeDisciplina` varchar(128) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Extraindo dados da tabela `disciplina`
--

INSERT INTO `disciplina` (`idDisc`, `nomeDisciplina`, `created_at`) VALUES
(1, 'Dispositivos Móveis', '2026-04-28 09:18:57'),
(2, 'Banco de dados', '2026-04-28 09:18:57'),
(3, 'Engenharia de Software', '2026-04-28 09:18:57'),
(4, 'Cálculo', '2026-04-28 09:18:57'),
(5, 'Estruturas de dados', '2026-04-28 09:18:57'),
(6, 'Algoritimos e Estruturas de dados', '2026-04-28 09:18:57'),
(7, 'Gestão de Projetos', '2026-04-28 09:18:57');

-- --------------------------------------------------------

--
-- Estrutura da tabela `discprof`
--

CREATE TABLE `discprof` (
  `id` int(11) NOT NULL,
  `idProf` int(11) DEFAULT NULL,
  `idDisc` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Extraindo dados da tabela `discprof`
--

INSERT INTO `discprof` (`id`, `idProf`, `idDisc`, `created_at`) VALUES
(1, 1, 2, '2026-04-28 09:31:59'),
(2, 2, 3, '2026-04-28 09:31:59'),
(3, 3, 7, '2026-04-28 09:31:59'),
(4, 4, 4, '2026-04-28 09:31:59'),
(5, 5, 5, '2026-04-28 09:31:59'),
(6, 6, 6, '2026-04-28 09:31:59'),
(7, 7, 1, '2026-04-28 09:31:59'),
(8, 4, 5, '2026-04-28 09:31:59'),
(9, 7, 1, '2026-04-28 09:31:59'),
(10, 5, 5, '2026-04-28 10:18:38'),
(11, 5, 6, '2026-04-28 10:18:38');

-- --------------------------------------------------------

--
-- Estrutura da tabela `professor`
--

CREATE TABLE `professor` (
  `idProf` int(11) NOT NULL,
  `nomeProf` varchar(128) DEFAULT NULL,
  `telProf` varchar(32) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Extraindo dados da tabela `professor`
--

INSERT INTO `professor` (`idProf`, `nomeProf`, `telProf`, `created_at`) VALUES
(1, 'Carioca', '(61) 2729-7588', '2026-04-28 09:25:43'),
(2, 'Fabricio', '(28) 2680-3687', '2026-04-28 09:25:43'),
(3, 'Aline', '(83) 2414-2261', '2026-04-28 09:25:43'),
(4, 'Neiva', '(83) 2826-5261', '2026-04-28 09:25:43'),
(5, 'Jacinto Soldado', '(19) 3711-3226', '2026-04-28 09:25:43'),
(6, 'Maia', '(95) 2733-6031', '2026-04-28 09:25:43'),
(7, 'Rovilson', '(87) 2556-6268', '2026-04-28 09:29:12');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `aluno`
--
ALTER TABLE `aluno`
  ADD PRIMARY KEY (`rm`);

--
-- Índices para tabela `disciplina`
--
ALTER TABLE `disciplina`
  ADD PRIMARY KEY (`idDisc`);

--
-- Índices para tabela `discprof`
--
ALTER TABLE `discprof`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fkDisc` (`idDisc`),
  ADD KEY `fkProf` (`idProf`);

--
-- Índices para tabela `professor`
--
ALTER TABLE `professor`
  ADD PRIMARY KEY (`idProf`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `aluno`
--
ALTER TABLE `aluno`
  MODIFY `rm` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `disciplina`
--
ALTER TABLE `disciplina`
  MODIFY `idDisc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `discprof`
--
ALTER TABLE `discprof`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de tabela `professor`
--
ALTER TABLE `professor`
  MODIFY `idProf` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `discprof`
--
ALTER TABLE `discprof`
  ADD CONSTRAINT `fkDisc` FOREIGN KEY (`idDisc`) REFERENCES `disciplina` (`idDisc`),
  ADD CONSTRAINT `fkProf` FOREIGN KEY (`idProf`) REFERENCES `professor` (`idProf`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

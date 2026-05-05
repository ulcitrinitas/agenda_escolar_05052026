-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05-Maio-2026 às 14:23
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
-- Estrutura da tabela `alunos`
--

CREATE TABLE `alunos` (
  `rm` int(11) NOT NULL,
  `nome_aluno` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tel_aluno` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_aluno` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `end_aluno` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bairro_aluno` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cidade_aluno` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_aluno` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `alunos`
--

INSERT INTO `alunos` (`rm`, `nome_aluno`, `tel_aluno`, `email_aluno`, `end_aluno`, `bairro_aluno`, `cidade_aluno`, `estado_aluno`, `created_at`) VALUES
(1, 'Ana Lima', '(11) 91111-2222', 'ana@email.com', 'Rua das Flores, 10', 'Centro', 'São Paulo', 'SP', '2026-05-05 08:36:53'),
(2, 'Bruno Costa', '(11) 93333-4444', 'bruno@email.com', 'Av. Brasil, 200', 'Jardins', 'São Paulo', 'SP', '2026-05-05 08:36:53'),
(3, 'Ulisses Cardoso', '11 2365-7896', 'ulisses.silva@uscsonline.com', 'Rua CC-22', 'Senador Hélio Campos', 'Boa Vista', 'SP', '2026-05-05 09:10:56'),
(4, 'Vicente Heitor da Costa', '(68) 2983-6260', 'vincente@email.com', 'Rua Major Salinas 843', 'José Augusto', 'Rio Branco', 'AC', '2026-05-05 09:19:03');

-- --------------------------------------------------------

--
-- Estrutura da tabela `professores`
--

CREATE TABLE `professores` (
  `id` int(11) NOT NULL,
  `nome_professor` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tel_professor` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `professores`
--

INSERT INTO `professores` (`id`, `nome_professor`, `tel_professor`, `created_at`) VALUES
(1, 'Prof. Carlos Souza', '(11) 95555-6666', '2026-05-05 08:36:53'),
(2, 'Prof. Diana Ramos', '(11) 97777-8888', '2026-05-05 08:36:53'),
(3, 'Rovilson de Freitas', '(27) 2715-8474', '2026-05-05 09:13:22'),
(4, 'Alice Fabiana', '(69) 99379-3541', '2026-05-05 09:20:04');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `alunos`
--
ALTER TABLE `alunos`
  ADD PRIMARY KEY (`rm`);

--
-- Índices para tabela `professores`
--
ALTER TABLE `professores`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `alunos`
--
ALTER TABLE `alunos`
  MODIFY `rm` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `professores`
--
ALTER TABLE `professores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

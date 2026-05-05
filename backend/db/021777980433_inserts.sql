-- Dados de exemplo – alunos
INSERT INTO alunos(
    nome_aluno,
    tel_aluno,
    email_aluno,
    end_aluno,
    bairro_aluno,
    cidade_aluno,
    estado_aluno
)
VALUES(
    'Ana Lima',
    '(11) 91111-2222',
    'ana@email.com',
    'Rua das Flores, 10',
    'Centro',
    'São Paulo',
    'SP'
),(
    'Bruno Costa',
    '(11) 93333-4444',
    'bruno@email.com',
    'Av. Brasil, 200',
    'Jardins',
    'São Paulo',
    'SP'
);
-- Dados de exemplo – professores
INSERT INTO professores(nome_professor, tel_professor)
VALUES(
    'Prof. Carlos Souza',
    '(11) 95555-6666'
),(
    'Prof. Diana Ramos',
    '(11) 97777-8888'
);
/*24. Escolha um tema: academia, cinema, campeonato de futebol ou lanchonete. Você decide quais tabelas e
colunas o banco precisa. Ele tem que ter 3 tabelas, ligadas entre si, com 5 registros em cada uma. Depois, faça 3
consultas que juntem tabelas, 1 consulta que mostre também quem não tem par na outra tabela e 1 view.
Escreva em comentário a pergunta que cada consulta responde.*/


/* 24. Escolha um tema: academia, cinema, campeonato de futebol ou lanchonete. Você decide quais tabelas e colunas o banco precisa. Ele tem que ter 3 tabelas, ligadas entre si, com 5 registros em cada uma. Depois, faça 3 consultas que juntem tabelas, 1 consulta que mostre também quem não tem par na outra tabela e 1 view. Escreva em comentário a pergunta que cada consulta responde. */

CREATE DATABASE academia;

CREATE TABLE alunos (
    id_aluno SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE professores (
    id_professor SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    funcao VARCHAR(100)
);

CREATE TABLE treinos (
    id_treino SERIAL PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_professor INT NOT NULL,
    objetivo VARCHAR(100) NOT NULL,
    data_inicio DATE NOT NULL DEFAULT CURRENT_DATE,
    FOREIGN KEY (id_aluno) REFERENCES alunos(id_aluno),
    FOREIGN KEY (id_professor) REFERENCES professores(id_professor)
);

INSERT INTO alunos (nome, telefone) VALUES
    ('Lucas Almeida', '(47) 99111-1111'),
    ('Mariana Costa', '(47) 99222-2222'),
    ('Rafael Souza', '(47) 99333-3333'),
    ('Camila Rocha', '(47) 99444-4444'),
    ('Bruno Mendes', '(47) 99555-5555');

INSERT INTO professores (nome, funcao) VALUES
    ('Carlos Silva', 'Musculação'),
    ('Fernanda Lima', 'Crossfit'),
    ('Gustavo Pereira', 'Funcional'),
    ('Patricia Santos', 'Pilates'),
    ('Rodrigo Dias', 'Spinning');

INSERT INTO treinos (id_aluno, id_professor, objetivo, data_inicio) VALUES
    (1, 1, 'Hipertrofia', '2026-10-01'),
    (2, 2, 'Emagrecimento', '2026-10-05'),
    (3, 1, 'Força', '2026-10-10'),
    (4, 3, 'Condicionamento', '2026-11-01'),
    (1, 4, 'Flexibilidade', '2026-11-12');

/* Select 1: Qual é o nome do aluno, o nome do instrutor e o objetivo de cada treino cadastrado */
SELECT 
    a.nome AS aluno,
    i.nome AS professor,
    t.objetivo
FROM treinos t
JOIN alunos a ON a.id_aluno = t.id_aluno
JOIN professores p ON p.id_professor = t.id_professor;

/* Select 2: Quais alunos treinam com o Carlos e quais são seus objetivos */
SELECT 
    a.nome AS aluno,
    t.objetivo,
    t.data_inicio
FROM treinos t
JOIN alunos a ON a.id_aluno = t.id_aluno
JOIN professores p ON p.id_professor = t.id_professor
WHERE p.nome = 'Carlos Silva';

/* Select 3: Quais treinos começaram no mês de novembro, mostrando o aluno, a especialidade do instrutor e a data de início? */
SELECT 
    a.nome AS aluno,
    p.funcao,
    t.data_inicio
FROM treinos t
JOIN alunos a ON a.id_aluno = t.id_aluno
JOIN professores p ON p.id_professor = t.id_professor
WHERE EXTRACT(MONTH FROM t.data_inicio) = 11;

/* Select 4 mostrei todos os alunos e seus objetivos no treino e tamém até mesmo quem não tem */
SELECT 
    a.nome AS aluno,
    t.objetivo
FROM alunos a
LEFT JOIN treinos t ON t.id_aluno = a.id_aluno;

/* View: Criei uma view com uma visão geral com todos os dados completos e juntos das 3 tabelas*/
CREATE VIEW vw_fichas_treino AS
SELECT 
    a.nome AS aluno,
    a.telefone,
    i.nome AS professor,
    p.funcao,
    t.objetivo,
    t.data_inicio
FROM treinos t
JOIN alunos a ON a.id_aluno = t.id_aluno
JOIN professores p ON p.id_professor = t.id_professor;

SELECT * FROM vw_fichas_treino;
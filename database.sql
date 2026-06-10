-- =====================================
-- TABELA DE TURMAS
-- =====================================

CREATE TABLE turmas (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome TEXT NOT NULL
);

-- =====================================
-- TABELA DE ALUNOS
-- =====================================

CREATE TABLE alunos (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome TEXT NOT NULL,
    turma_id BIGINT,

    CONSTRAINT fk_turma
        FOREIGN KEY (turma_id)
        REFERENCES turmas(id)
);

-- =====================================
-- TABELA DE PROFESSORES
-- =====================================

CREATE TABLE professores (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome TEXT NOT NULL,
    disciplina TEXT NOT NULL,
    turma_id BIGINT,

    CONSTRAINT fk_professor_turma
        FOREIGN KEY (turma_id)
        REFERENCES turmas(id)
);

-- =====================================
-- INSERINDO TURMAS
-- =====================================

INSERT INTO turmas (nome)
VALUES
('DS1'),
('DS2'),
('DS3');

-- =====================================
-- INSERINDO ALUNOS
-- =====================================

INSERT INTO alunos (nome, turma_id)
VALUES

-- DS1
('João', 1),
('Maria', 1),
('Carlos', 1),
('Lucas', 1),
('Pedro', 1),
('Gabriel', 1),
('Felipe', 1),
('Bruno', 1),
('Rafael', 1),
('Henrique', 1),

-- DS2
('Ana', 2),
('Julia', 2),
('Mariana', 2),
('Larissa', 2),
('Camila', 2),
('Beatriz', 2),
('Amanda', 2),
('Vitória', 2),
('Fernanda', 2),
('Isabela', 2),

-- DS3
('Matheus', 3),
('Gustavo', 3),
('Thiago', 3),
('Leonardo', 3),
('Eduardo', 3),
('Vinicius', 3),
('Diego', 3),
('Caio', 3),
('André', 3),
('Daniel', 3);

-- =====================================
-- INSERINDO PROFESSORES
-- =====================================

INSERT INTO professores (nome, disciplina, turma_id)
VALUES
('Lucas Pawlak', 'Banco de Dados', 1),
('Marcos Silva', 'Programação Web', 2),
('Juliana Costa', 'Desenvolvimento Mobile', 3);

-- =====================================
-- CONSULTA ALUNOS + TURMAS
-- =====================================

SELECT
    alunos.id,
    alunos.nome,
    turmas.nome AS turma
FROM alunos
JOIN turmas
    ON alunos.turma_id = turmas.id;

-- =====================================
-- CONSULTA PROFESSORES + TURMAS
-- =====================================

SELECT
    professores.id,
    professores.nome,
    professores.disciplina,
    turmas.nome AS turma
FROM professores
JOIN turmas
    ON professores.turma_id = turmas.id;
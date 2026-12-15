PRAGMA foreign_keys = ON;

CREATE TABLE alunos(
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL
);

CREATE TABLE aulas(
    id INTEGER PRIMARY KEY, 
    duracao_minutos INTEGER NOT NULL CHECK (duracao_minutos > 0)
);

CREATE TABLE matriculas(
    id INTEGER PRIMARY KEY,
    aluno_id INTEGER NOT NULL,
    aula_id INTEGER NOT NULL, 
    FOREIGN KEY (aluno_id) REFERENCES alunos (id), 
    FOREIGN KEY (aula_id) REFERENCES aulas(id),
    UNIQUE (aluno_id, aula_id) 
);

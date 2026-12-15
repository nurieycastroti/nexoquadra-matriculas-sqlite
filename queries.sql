-- 1. Todas as matrículas
SELECT aluno_id, aula_id
FROM matriculas;

-- 2. Matrículas da aula 10
SELECT aluno_id, aula_id
FROM matriculas
WHERE aula_id = 10;

-- 3. Matrículas da aula 10, com o maior ID de aluno primeiro
SELECT aluno_id, aula_id
FROM matriculas
WHERE aula_id = 10
ORDER BY aluno_id DESC;

-- 4. Nome do aluno e ID da aula em cada matrícula
SELECT alunos.nome, matriculas.aula_id
FROM matriculas
INNER JOIN alunos ON alunos.id = matriculas.aluno_id;

-- 5. Quantidade de matrículas por aluno
SELECT aluno_id, COUNT(*)
FROM matriculas
GROUP BY aluno_id;

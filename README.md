# NexoQuadra — Matrículas em SQLite

**Recorte 1 do portfólio**

Este recorte faz parte do NexoQuadra, um projeto de gestão e controle de acesso a quadras esportivas. A demonstração usa dados fictícios para mostrar como o banco registra matrículas e gera consultas sobre alunos e aulas.

A tabela `matriculas` liga `alunos` e `aulas` em uma relação muitos para muitos. As chaves estrangeiras exigem que aluno e aula existam. A restrição `UNIQUE (aluno_id, aula_id)` evita matrículas duplicadas, e `CHECK` exige duração positiva.

## Como executar

Na pasta do repositório, abra um banco temporário:

```sh
sqlite3 :memory:
```

No prompt do SQLite, execute:

```text
.read schema.sql
.read seed.sql
.read queries.sql
```

As consultas mostram todas as matrículas, filtram pela aula 10, ordenam o resultado filtrado, exibem os nomes dos alunos com `JOIN` e contam as matrículas por aluno. Ao todo, são 12 linhas. A última consulta retorna `1|2` e `2|1`.

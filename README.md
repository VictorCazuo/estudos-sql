# Estudos de SQL

Repositório dedicado ao aprofundamento dos meus conhecimentos em bancos de dados relacionais e linguagem SQL, reunindo scripts práticos e desafios desenvolvidos ao longo do meu curso.

## Tecnologias e Ambiente

- **SGBD:** MySQL 8.0
- **Ferramenta:** MySQL Workbench

## Estrutura do Repositório

Os arquivos estão organizados por módulos temáticos. Cada arquivo .sql contém os enunciados dos desafios comentados e suas consultas.

- **`01-select-where-orderby/`** — Seleção de banco, projeção de colunas, filtros lógicos e ordenação com múltiplos critérios (`USE`, `SELECT`, `FROM`, `WHERE`, `AND`, `IN`, `BETWEEN`, `LIKE`, `IS NOT NULL`, `ORDER BY`).
- **`02-limit-paginacao/`** — Restrição de resultados, construção de rankings (Top N) e paginação de registros (`LIMIT`, `OFFSET`).
- **`03-regexp/`** — Filtragem avançada por expressões regulares (`REGEXP`, `NOT REGEXP`, âncoras `^` e `$`, alternância `|`, conjuntos `[]`, quantificadores e fronteiras de palavra `\\b`).

## Como Executar

1. Ter o **MySQL** e o banco de dados **Sakila** instalados no seu ambiente.
2. Abra o arquivo `.sql` desejado no **MySQL Workbench** ou outra IDE.
3. Execute as consultas individualmente ou rode o script completo.
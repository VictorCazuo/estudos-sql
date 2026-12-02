USE sakila;

-- Exercício 1: Listar title, rating, rental_rate e length da tabela film,
-- ordenando por rating crescente, maior rental_rate, maior length e title em ordem alfabética.
SELECT
    title,
    rating,
    rental_rate,
    length
FROM film
ORDER BY rating ASC, rental_rate DESC, length DESC, title ASC;

-- Exercício 2: Listar title, rental_rate e length dos filmes com valor de aluguel igual a 0.99
-- e duração maior ou igual a 180 minutos, ordenados pelo title em ordem alfabética.
SELECT title, rental_rate, length
FROM film
WHERE rental_rate = 0.99 AND length >= 180
ORDER BY title;

-- Exercício 3: Listar title, rating e replacement_cost dos filmes com classificação 'PG' ou 'PG-13'
-- e custo de reposição entre 20.00 e 25.00, ordenados do maior replacement_cost para o menor.
SELECT title, rating, replacement_cost
FROM film
WHERE rating IN ('PG', 'PG-13') AND replacement_cost BETWEEN 20.00 AND 25.00
ORDER BY replacement_cost DESC;

-- Exercício 4: Listar first_name e last_name dos atores cujo primeiro nome seja 'PENELOPE' ou 'NICK'
-- e cujo sobrenome termine com a letra 'S'.
SELECT first_name, last_name
FROM actor
WHERE first_name IN ('PENELOPE', 'NICK') AND last_name LIKE '%S';

-- Exercício 5: Listar address, address2 e postal_code dos registros onde address2 esteja preenchido (não nulo)
-- e postal_code seja diferente de texto vazio ('').
SELECT address, address2, postal_code
FROM address
WHERE address2 IS NOT NULL AND postal_code <> '';
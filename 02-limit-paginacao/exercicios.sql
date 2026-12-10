USE sakila;

-- Exercício 1: Listar title, rating e replacement_cost dos 10 filmes com maior custo de reposição,
-- desempatando pelo title em ordem alfabética.
SELECT title, rating, replacement_cost
FROM film
ORDER BY replacement_cost DESC, title ASC
LIMIT 10;

-- Exercício 2: Listar payment_id, customer_id, amount e payment_date dos 5 maiores pagamentos,
-- usando payment_id ASC como critério de desempate.
SELECT payment_id, customer_id, amount, payment_date
FROM payment
ORDER BY amount DESC, payment_id ASC
LIMIT 5;

-- Exercício 3: Listar title, rating, rental_rate e length dos 3 filmes mais curtos
-- com classificação 'PG-13' e valor de aluguel igual a 0.99.
SELECT title, rating, rental_rate, length
FROM film
WHERE rating = 'PG-13' AND rental_rate = 0.99
ORDER BY length
LIMIT 3;

-- Exercício 4: Listar actor_id, first_name e last_name ordenados por first_name ASC e actor_id ASC,
-- exibindo a 4ª página de uma listagem com 15 atores por página.
SELECT actor_id, first_name, last_name
FROM actor
ORDER BY first_name, actor_id
LIMIT 45, 15;
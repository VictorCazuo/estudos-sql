USE sakila;

-- Exercício 1: Listar title e rating dos filmes cujo título comece com 'A' ou 'Z' e termine com 'MAN' ou 'ER',
-- ordenados pelo title em ordem alfabética.
SELECT title, rating
FROM film
WHERE title REGEXP '^(A|Z).*(MAN|ER)$'
ORDER BY title ASC;

-- Exercício 2: Listar address e postal_code dos registros em que o address comece com exatamente 3 dígitos numéricos
-- seguidos de espaço e o postal_code contenha exatamente 5 dígitos do início ao fim.
SELECT address, postal_code
FROM address
WHERE address REGEXP '^\\d{3}\\s' AND postal_code REGEXP '^\\d{5}$';

-- Exercício 3: Listar title e description dos filmes cuja description contenha a palavra exata 'Dog' ou 'Cat'
-- (usando fronteira de palavra), ordenados por title.
SELECT title, description
FROM film
WHERE description REGEXP '\\b(Dog|Cat)\\b'
ORDER BY title ASC;

-- Exercício 4: Listar first_name e last_name dos atores cujo first_name tenha exatamente 4 letras
-- e cujo last_name comece com 'B', 'C' ou 'D' e não termine com vogal, ordenados por first_name e last_name.
SELECT first_name, last_name
FROM actor
WHERE first_name REGEXP '^[a-z]{4}$' AND last_name REGEXP '^(B|C|D).*[^AEIOU]$'
ORDER BY first_name, last_name;

-- Exercício 5: Listar first_name, last_name e email dos clientes ativos (active = 1) cujo first_name
-- não contenha nenhuma das letras 'E', 'I', 'O' ou 'U', ordenados pelo first_name em ordem alfabética.
SELECT first_name, last_name, email
FROM customer
WHERE active = 1
    AND first_name NOT REGEXP '[EIOU]'
ORDER BY first_name ASC;

-- Exercício 6: Listar title e description dos filmes cuja description contenha a palavra exata 'Drama' ou 'Dramas'
-- e cujo title seja composto por pelo menos duas palavras separadas por espaço, ordenados por title (limite de 15).
SELECT title, description
FROM film
WHERE description REGEXP '\\bDRAMAS?\\b'
    AND title REGEXP '^[A-Z]+ [A-Z]+'
ORDER BY title ASC
LIMIT 15;

-- Exercício 7: Listar address, district e phone dos registros em que phone seja formado exclusivamente por
-- 10 a 12 dígitos numéricos e district comece com 'A', 'B' ou 'C', ordenados por district e phone.
SELECT address, district, phone
FROM address
WHERE phone REGEXP '^[0-9]{10,12}$'
    AND district REGEXP '^[A-C]'
ORDER BY district ASC, phone ASC;

-- Exercício 8: Listar customer_id, first_name, last_name e email dos clientes cujo last_name comece com
-- duas consoantes seguidas e cujo first_name tenha entre 6 e 8 letras, ordenados por last_name.
SELECT customer_id, first_name, last_name, email
FROM customer
WHERE last_name REGEXP '^[^AEIOU]{2}'
    AND first_name REGEXP '^[a-z]{6,8}$'
ORDER BY last_name ASC;

-- Exercício 9: Listar city_id e city das cidades cujo nome comece com vogal, termine com 'a' ou 'o'
-- e possua no mínimo 8 caracteres no total, ordenados por city DESC (limite de 10).
SELECT city_id, city
FROM city
WHERE city REGEXP '^[AEIOU].{6,}[AO]$'
ORDER BY city DESC
LIMIT 10;
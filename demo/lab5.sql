
-- 1. Количество клиентов
-- expect: rows 1
SELECT COUNT(*) FROM clients;


-- 2. Размер таблицы
-- expect: rows 1
SELECT pg_size_pretty(pg_total_relation_size('clients'));


-- 3. Размер индексов
-- expect: rows 1
SELECT pg_size_pretty(pg_indexes_size('clients'));


-- 4. Запрос 1 ДО индекса: поиск по фамилии
-- Удаляем все индексы, которые могут помочь
-- expect: plan seq
BEGIN;

DROP INDEX clients_surname_idx;

EXPLAIN ANALYZE
SELECT *
FROM clients
WHERE surname = 'Фамилия50000';

ROLLBACK;


-- 5. Запрос 1 ПОСЛЕ индекса
-- expect: plan index
EXPLAIN ANALYZE
SELECT *
FROM clients
WHERE surname = 'Фамилия50000';


-- 6. Запрос 2 ДО индекса: поиск по полу и дате рождения
-- expect: plan seq
BEGIN;

DROP INDEX clients_sex_birthday_idx;
DROP INDEX clients_birthday_idx;

EXPLAIN ANALYZE
SELECT *
FROM clients
WHERE sex = 'мужской'
  AND birthday = DATE '1980-01-01' + 5000;

ROLLBACK;


-- 7. Запрос 2 ПОСЛЕ индекса
-- expect: plan index
EXPLAIN ANALYZE
SELECT *
FROM clients
WHERE sex = 'мужской'
  AND birthday = DATE '1980-01-01' + 5000;


-- 8. Запрос 3 ДО индекса: поиск по дате рождения
-- expect: plan seq
BEGIN;

DROP INDEX clients_birthday_idx;
DROP INDEX clients_sex_birthday_idx;

EXPLAIN ANALYZE
SELECT *
FROM clients
WHERE birthday = DATE '1980-01-01' + 5000;

ROLLBACK;


-- 9. Запрос 3 ПОСЛЕ индекса
-- expect: plan index
EXPLAIN ANALYZE
SELECT *
FROM clients
WHERE birthday = DATE '1980-01-01' + 5000;


-- 10. Индекс не помогает: поиск по середине строки
-- expect: plan seq
EXPLAIN ANALYZE
SELECT *
FROM clients
WHERE surname LIKE '%50000%';


INSERT INTO clients (
    name,
    surname,
    lastname,
    birthday,
    sex,
    phone_number,
    email
)
SELECT
    'Имя' || i,
    'Фамилия' || i,
    'Отчество' || i,
    DATE '1980-01-01' + (i % 10000),
    CASE
        WHEN i % 2 = 0 THEN 'мужской'
        ELSE 'женский'
    END,
    '+7' || LPAD((9200000000 + i)::text, 10, '0'),
    'bigdata.client' || i || '@example.com'
FROM generate_series(1, 100000) AS s(i);

ANALYZE clients;

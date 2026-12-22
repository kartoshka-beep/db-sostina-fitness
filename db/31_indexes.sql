
-- Индекс для поиска клиента по фамилии
CREATE INDEX IF NOT EXISTS clients_surname_idx
ON clients (surname);

-- Составной индекс для поиска клиентов по полу и дате рождения
CREATE INDEX IF NOT EXISTS clients_sex_birthday_idx
ON clients (sex, birthday);

-- Индекс для поиска клиентов по дате рождения
CREATE INDEX IF NOT EXISTS clients_birthday_idx
ON clients (birthday);

-- Индексы на внешние ключи
CREATE INDEX IF NOT EXISTS memberships_client_id_idx
ON memberships (client_id);

CREATE INDEX IF NOT EXISTS classes_trainer_id_idx
ON classes (trainer_id);

CREATE INDEX IF NOT EXISTS registrations_client_id_idx
ON registrations (client_id);

CREATE INDEX IF NOT EXISTS registrations_class_id_idx
ON registrations (class_id);

-- Обновляем статистику
ANALYZE;

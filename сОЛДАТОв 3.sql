
-- 1. Левостороннее соединение (LEFT JOIN):
-- Выводит все факультеты и их группы; если к факультету не относится ни одной группы,
-- поля группы заполняются значениями NULL.
SELECT *
FROM faculties AS f
LEFT JOIN groups AS g ON f.faculty_id = g.faculty_id;

-- 2. Правостороннее соединение (RIGHT JOIN):
-- Выводит все группы и их факультеты; если группа относится к факультету,
-- не зарегистрированному в базе данных, поля факультета заполняются значениями NULL.
SELECT *
FROM faculties AS f
RIGHT JOIN groups AS g ON f.faculty_id = g.faculty_id;

-- 3. Выявление записей, нарушающих ссылочную целостность данных:
SELECT g.*
FROM faculties AS f
RIGHT JOIN groups AS g ON f.faculty_id = g.faculty_id
WHERE f.faculty_id IS NULL;

-- Практическая работа №3: Межтабличные связи
-- Вариант 9: Клиенты (clients) и Заказы (orders)
-- База данных: Lab1
-- В pgAdmin Query Tool выделяйте нужный блок и нажимайте F5.

-- =========================================================
-- ШАГ 1. Нарушение ссылочной целостности данных
-- 1) Удаляем внешний ключ (если ещё не удалён через ERD)
-- =========================================================
ALTER TABLE orders
DROP CONSTRAINT IF EXISTS orders_client_id_fkey;

-- 2) Добавляем клиентов, у которых нет ни одного заказа
-- (для проверки условия 1 варианта 9 в LEFT JOIN)
INSERT INTO clients (last_name, first_name, middle_name, birth_date, is_company_rep, address, phone) VALUES
('Козлов',   'Андрей', 'Сергеевич',  '1991-03-15', false, 'г. Москва, ул. Тверская, 14', '+7 900 123-45-67'),
('Соколова', 'Марина', 'Викторовна', '1994-11-22', true,  'г. Москва, ул. Арбат, 8',     '+7 900 765-43-21');

-- 3) Добавляем заказы от незарегистрированных клиентов
-- (client_id = 99 и 100 отсутствуют в таблице clients — для RIGHT JOIN)
INSERT INTO orders (client_id, order_date, assembly_deadline, extra_info, delivery_address) VALUES
(99,  '2026-10-20', '2026-10-24', 'Незарегистрированный клиент', 'г. Москва, ул. Профсоюзная, 10'),
(100, '2026-10-21', '2026-10-25', 'Незарегистрированный клиент', 'г. Подольск, ул. Кирова, 5');


-- =========================================================
-- ШАГ 2. Запрос с левосторонним соединением (LEFT JOIN)
-- Условие 1 варианта 9: вывести всех клиентов и их заказы;
-- если клиент не сделал ни одного заказа, оставить пустое поле ([null]).
-- =========================================================
SELECT
    c.client_id,
    c.last_name,
    c.first_name,
    c.phone,
    o.order_id,
    o.order_date,
    o.assembly_deadline,
    o.delivery_address
FROM clients c
LEFT JOIN orders o
    ON c.client_id = o.client_id
ORDER BY c.client_id, o.order_id;


-- =========================================================
-- ШАГ 3. Запрос с правосторонним соединением (RIGHT JOIN)
-- Условие 2 варианта 9: если заказ сделан клиентом,
-- незарегистрированным в БД, оставить пустое поле ([null]).
-- =========================================================
SELECT
    c.client_id,
    c.last_name,
    c.first_name,
    c.phone,
    o.order_id,
    o.client_id AS order_client_id,
    o.order_date,
    o.assembly_deadline,
    o.delivery_address
FROM clients c
RIGHT JOIN orders o
    ON c.client_id = o.client_id
ORDER BY o.order_id;


-- =========================================================
-- ШАГ 4. Запрос, выявляющий нарушение ссылочной целостности
-- Показывает заказы в orders, у которых отсутствует клиент в clients.
-- =========================================================
SELECT
    o.order_id,
    o.client_id AS invalid_client_id,
    o.order_date,
    o.delivery_address
FROM clients c
RIGHT JOIN orders o
    ON c.client_id = o.client_id
WHERE c.client_id IS NULL
ORDER BY o.order_id;


-- =========================================================
-- ШАГ 5. Восстановление ссылочной целостности данных
-- ВНИМАНИЕ: выполнять ТОЛЬКО ПОСЛЕ снятия скриншотов Шага 2 и Шага 3!
-- =========================================================
-- DELETE FROM orders
-- WHERE client_id NOT IN (SELECT client_id FROM clients);
--
-- ALTER TABLE orders
-- ADD CONSTRAINT orders_client_id_fkey
-- FOREIGN KEY (client_id) REFERENCES clients(client_id)
-- ON UPDATE CASCADE ON DELETE CASCADE;

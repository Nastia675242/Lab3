-- Пример LEFT JOIN с условием по дате заказа (2026 год)
SELECT
    c.client_id,
    c.last_name,
    c.first_name,
    o.order_id,
    o.order_date,
    (o.assembly_deadline - o.order_date) AS assembly_days
FROM clients c
LEFT JOIN orders o
    ON c.client_id = o.client_id
   AND o.order_date >= DATE '2026-01-01'
   AND o.order_date < DATE '2027-01-01'
ORDER BY c.client_id;

-- Пример RIGHT JOIN с расчётом длительности сборки
SELECT
    o.order_id,
    o.order_date,
    o.assembly_deadline,
    (o.assembly_deadline - o.order_date) AS days_to_assemble,
    c.last_name,
    c.phone
FROM clients c
RIGHT JOIN orders o
    ON c.client_id = o.client_id
ORDER BY o.order_id;
-- Прецедент: Онлайн жазылу (бос уақытты тексеру)
-- Таңдалған қызмет пен күн бойынша бос уақыттар
SELECT t.id AS slot_id, e.full_name AS employee, t.start_time, t.end_time
FROM time_slots t
JOIN employees e          ON e.id = t.employee_id
JOIN employee_services es ON es.employee_id = e.id
LEFT JOIN bookings b      ON b.slot_id = t.id AND b.status <> 'cancelled'
WHERE es.service_id = 1
  AND t.slot_date = '2026-12-10'
  AND b.id IS NULL
ORDER BY t.start_time;

-- Прецедент: Қызметтерді іздеу
-- Санат бойынша компаниялар мен қызметтер тізімі
SELECT c.name AS company, s.name AS service, s.price, s.duration_min
FROM services s
JOIN companies c  ON c.id = s.company_id
JOIN categories k ON k.id = c.category_id
WHERE k.name = 'Сұлулық салоны'
ORDER BY s.price;

-- Прецедент: Жазылу тарихын көру
-- Клиенттің барлық жазылулары
SELECT b.id, c.name AS company, s.name AS service,
       t.slot_date, t.start_time, b.status
FROM bookings b
JOIN services s    ON s.id = b.service_id
JOIN companies c   ON c.id = s.company_id
JOIN time_slots t  ON t.id = b.slot_id
WHERE b.client_id = 1
ORDER BY t.slot_date DESC, t.start_time DESC;

-- Прецедент: Жазылуды бас тарту
UPDATE bookings SET status = 'cancelled' WHERE id = 1 AND client_id = 1;

-- Прецедент: Жазбаларды көру (әкімші)
-- Компания бойынша жазылу саны мен кірісі (GROUP BY)
SELECT c.name AS company,
       COUNT(b.id)  AS bookings_count,
       SUM(s.price) AS total_income
FROM bookings b
JOIN services s  ON s.id = b.service_id
JOIN companies c ON c.id = s.company_id
WHERE b.status = 'confirmed'
GROUP BY c.id, c.name
ORDER BY bookings_count DESC;

-- Прецедент: Жазбаларды көру (әкімші, нақты күн)
SELECT t.start_time, u.full_name AS client, u.phone, s.name AS service
FROM bookings b
JOIN users u      ON u.id = b.client_id
JOIN services s   ON s.id = b.service_id
JOIN time_slots t ON t.id = b.slot_id
WHERE s.company_id = 1 AND t.slot_date = '2026-12-10' AND b.status = 'confirmed'
ORDER BY t.start_time;

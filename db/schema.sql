-- Онлайн жазылу қосымшасы. СУБД: SQLite
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS time_slots;
DROP TABLE IF EXISTS employee_services;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS services;
DROP TABLE IF EXISTS company_admins;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id            INTEGER PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    phone         VARCHAR(20)  NOT NULL UNIQUE,
    email         VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role          VARCHAR(10)  NOT NULL CHECK (role IN ('client','admin')),
    created_at    DATE NOT NULL
);

CREATE TABLE categories (
    id   INTEGER PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE companies (
    id          INTEGER PRIMARY KEY,
    category_id INTEGER NOT NULL,
    name        VARCHAR(100) NOT NULL,
    address     VARCHAR(200) NOT NULL,
    phone       VARCHAR(20)  NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Әкімші мен компания байланысы (M:N аралық кесте)
CREATE TABLE company_admins (
    company_id INTEGER NOT NULL,
    user_id    INTEGER NOT NULL,
    PRIMARY KEY (company_id, user_id),
    FOREIGN KEY (company_id) REFERENCES companies(id),
    FOREIGN KEY (user_id)    REFERENCES users(id)
);

CREATE TABLE services (
    id           INTEGER PRIMARY KEY,
    company_id   INTEGER NOT NULL,
    name         VARCHAR(100) NOT NULL,
    price        DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    duration_min INTEGER NOT NULL CHECK (duration_min > 0),
    FOREIGN KEY (company_id) REFERENCES companies(id)
);

CREATE TABLE employees (
    id         INTEGER PRIMARY KEY,
    company_id INTEGER NOT NULL,
    full_name  VARCHAR(100) NOT NULL,
    position   VARCHAR(50)  NOT NULL,
    FOREIGN KEY (company_id) REFERENCES companies(id)
);

-- Қызметкер қандай қызмет көрсетеді (M:N аралық кесте)
CREATE TABLE employee_services (
    employee_id INTEGER NOT NULL,
    service_id  INTEGER NOT NULL,
    PRIMARY KEY (employee_id, service_id),
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (service_id)  REFERENCES services(id)
);

CREATE TABLE time_slots (
    id          INTEGER PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    slot_date   DATE NOT NULL,
    start_time  TIME NOT NULL,
    end_time    TIME NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

CREATE TABLE bookings (
    id         INTEGER PRIMARY KEY,
    client_id  INTEGER NOT NULL,
    service_id INTEGER NOT NULL,
    slot_id    INTEGER NOT NULL,
    status     VARCHAR(15) NOT NULL DEFAULT 'confirmed'
               CHECK (status IN ('confirmed','cancelled','done')),
    created_at DATE NOT NULL,
    FOREIGN KEY (client_id)  REFERENCES users(id),
    FOREIGN KEY (service_id) REFERENCES services(id),
    FOREIGN KEY (slot_id)    REFERENCES time_slots(id)
);
-- Бір уақытқа тек бір белсенді жазылу (қайталанған жазбаның алдын алу)
CREATE UNIQUE INDEX ux_bookings_active_slot
    ON bookings(slot_id) WHERE status <> 'cancelled';

CREATE TABLE notifications (
    id         INTEGER PRIMARY KEY,
    booking_id INTEGER NOT NULL,
    user_id    INTEGER NOT NULL,
    message    VARCHAR(255) NOT NULL,
    sent_at    DATE NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(id),
    FOREIGN KEY (user_id)    REFERENCES users(id)
);

-- ===== Тест деректер =====
INSERT INTO users VALUES
 (1,'Айдос Серіков','+77011112201','aidos@mail.kz','h1','client','2026-10-01'),
 (2,'Мадина Омарова','+77011112202','madina@mail.kz','h2','client','2026-10-02'),
 (3,'Ерлан Қасымов','+77011112203','erlan@mail.kz','h3','client','2026-10-03'),
 (4,'Дана Нұрланқызы','+77011112204','dana@mail.kz','h4','client','2026-10-04'),
 (5,'Арман Төлеуов','+77011112205','arman@mail.kz','h5','client','2026-10-05'),
 (6,'Гүлнар Ахметова','+77011112206','gulnar@mail.kz','h6','admin','2026-09-20'),
 (7,'Нұрлан Беков','+77011112207','nurlan@mail.kz','h7','admin','2026-09-21'),
 (8,'Сауле Жанова','+77011112208','saule@mail.kz','h8','admin','2026-09-22');

INSERT INTO categories VALUES
 (1,'Сұлулық салоны'),(2,'Автосервис'),(3,'Клиника'),(4,'Барбершоп'),(5,'Тазалау қызметі');

INSERT INTO companies VALUES
 (1,1,'Aruna Beauty','Алматы, Абай 10','+77271000001'),
 (2,2,'AutoPro','Алматы, Сейфуллин 45','+77271000002'),
 (3,3,'Densaulyq Clinic','Алматы, Төле би 20','+77271000003'),
 (4,4,'Barber House','Алматы, Қабанбай батыр 7','+77271000004'),
 (5,5,'CleanTime','Алматы, Жандосов 33','+77271000005');

INSERT INTO company_admins VALUES (1,6),(2,7),(3,8),(4,6),(5,7);

INSERT INTO services VALUES
 (1,1,'Шаш қию',4000,60),
 (2,1,'Маникюр',5000,90),
 (3,2,'Май ауыстыру',8000,45),
 (4,2,'Диагностика',6000,60),
 (5,3,'Терапевт қабылдауы',7000,30),
 (6,4,'Ер адам шашын қию',3500,45),
 (7,5,'Пәтер тазалау',15000,180);

INSERT INTO employees VALUES
 (1,1,'Алия Сағатова','Стилист'),
 (2,1,'Жанар Мұратова','Мастер'),
 (3,2,'Бауыржан Әлиев','Механик'),
 (4,3,'Д-р Асель Кәрімова','Терапевт'),
 (5,4,'Тимур Оспанов','Барбер');

INSERT INTO employee_services VALUES
 (1,1),(2,2),(1,2),(3,3),(3,4),(4,5),(5,6);

INSERT INTO time_slots VALUES
 (1,1,'2026-12-10','10:00','11:00'),
 (2,1,'2026-12-10','11:00','12:00'),
 (3,2,'2026-12-10','10:00','11:30'),
 (4,3,'2026-12-10','09:00','09:45'),
 (5,3,'2026-12-10','10:00','11:00'),
 (6,4,'2026-12-11','09:00','09:30'),
 (7,5,'2026-12-11','12:00','12:45');

INSERT INTO bookings VALUES
 (1,1,1,1,'confirmed','2026-12-01'),
 (2,2,2,3,'confirmed','2026-12-01'),
 (3,3,3,4,'confirmed','2026-12-02'),
 (4,4,5,6,'cancelled','2026-12-02'),
 (5,5,6,7,'confirmed','2026-12-02');

INSERT INTO notifications VALUES
 (1,1,1,'Жазылуыңыз расталды: Шаш қию, 10.12 10:00','2026-12-01'),
 (2,1,6,'Жаңа жазылу: Шаш қию, 10.12 10:00','2026-12-01'),
 (3,2,2,'Жазылуыңыз расталды: Маникюр, 10.12 10:00','2026-12-01'),
 (4,3,3,'Жазылуыңыз расталды: Май ауыстыру, 10.12 09:00','2026-12-02'),
 (5,4,4,'Жазылу бас тартылды: Терапевт қабылдауы','2026-12-02');

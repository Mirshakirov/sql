CREATE TABLE departments
(
    id       SERIAL PRIMARY KEY,
    name     VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);

CREATE TABLE employees
(
    id            SERIAL PRIMARY KEY,
    name          VARCHAR(50) NOT NULL,
    position      VARCHAR(50),
    salary        NUMERIC(10, 2),
    department_id INTEGER     REFERENCES departments (id) ON DELETE SET NULL,
    manager_id    INTEGER     REFERENCES employees (id) ON DELETE SET NULL
);

CREATE TABLE customers
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50)
);

CREATE TABLE orders
(
    id          SERIAL PRIMARY KEY,
    order_date  DATE    NOT NULL,
    amount      NUMERIC(10, 2),
    employee_id INTEGER REFERENCES employees (id) ON DELETE SET NULL,
    customer_id INTEGER REFERENCES customers (id) ON DELETE SET NULL
);

CREATE TABLE products
(
    id    SERIAL PRIMARY KEY,
    name  VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2)
);

CREATE TABLE order_items
(
    id         SERIAL PRIMARY KEY,
    order_id   INTEGER REFERENCES orders (id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products (id) ON DELETE SET NULL,
    quantity   INTEGER NOT NULL
);

-- Departments
INSERT INTO departments (name, location)
VALUES ('Marketing', 'Miami'),
       ('Engineering', 'Seattle'),
       ('Support', 'Austin'),
       ('Accounting', 'Denver');

-- Employees
INSERT INTO employees (name, position, salary, department_id, manager_id)
VALUES ('Olivia Carter', 'Marketing Director', 9500.00, 1, NULL),
       ('Ethan Scott', 'Marketing Specialist', 5200.00, 1, 1),
       ('Noah White', 'Lead Engineer', 10000.00, 2, NULL),
       ('Emma Lewis', 'Backend Developer', 6400.00, 2, 3),
       ('Sophia Green', 'Frontend Developer', 6200.00, 2, 3),
       ('Liam Turner', 'Support Manager', 7200.00, 3, NULL),
       ('Mia Brooks', 'Support Agent', 4200.00, 3, 6),
       ('James Hall', 'Chief Accountant', 8300.00, 4, NULL);

-- Customers
INSERT INTO customers (name, city)
VALUES ('NextGen Tech', 'Seattle'),
       ('Urban Foods', 'Austin'),
       ('Bright Systems', 'Denver'),
       ('EcoWear', 'Miami'),
       ('Prime Logistics', 'Phoenix');

-- Products
INSERT INTO products (name, price)
VALUES ('Tablet', 650.00),
       ('Wireless Keyboard', 90.00),
       ('Gaming Mouse', 70.00),
       ('Office Desk', 220.00),
       ('Smartwatch', 300.00),
       ('Projector', 850.00);

-- Orders
INSERT INTO orders (order_date, amount, employee_id, customer_id)
VALUES ('2025-09-15', 970.00, 2, 1),
       ('2025-09-18', 1350.00, 4, 2),
       ('2025-09-20', 1780.00, 5, 3),
       ('2025-09-25', 600.00, 7, 4),
       ('2025-09-28', 2400.00, 8, 5);

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity)
VALUES (1, 2, 3),
       (1, 3, 4),
       (2, 1, 2),
       (2, 5, 1),
       (3, 6, 2),
       (3, 4, 1),
       (4, 3, 2),
       (5, 1, 1),
       (5, 2, 2),
       (5, 5, 3);


SELECT *
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

SELECT *
FROM products
WHERE price > (SELECT AVG(price) FROM products);

SELECT DISTINCT *
FROM departments d
JOIN employees e ON e.department_id = d.id
WHERE e.salary > 10000;

SELECT p.name, SUM(oi.quantity) AS total
FROM order_items oi
JOIN products p ON p.id = oi.product_id
GROUP BY p.name
ORDER BY total DESC;

SELECT c.name, COUNT(o.id) AS total
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.name;

SELECT d.name, AVG(e.salary) AS avg_salary
FROM departments d
JOIN employees e ON e.department_id = d.id
GROUP BY d.name
ORDER BY avg_salary DESC
LIMIT 3;

SELECT c.*
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
WHERE o.id IS NULL;

SELECT *
FROM employees e
WHERE salary > ALL (SELECT salary FROM employees e WHERE position LIKE '%manager%');

SELECT d.name
FROM departments d
JOIN employees e ON e.department_id = d.id
GROUP BY d.name
HAVING MIN(e.salary) > 5000;

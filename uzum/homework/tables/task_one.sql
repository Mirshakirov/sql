CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name TEXT,
    email TEXT
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    total_amount NUMERIC(10,2),
    order_date DATE,
    customer_id INT REFERENCES customers(id)
);
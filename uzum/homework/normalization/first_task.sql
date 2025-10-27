CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id) ,
    product_id INT REFERENCES products(id)
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT,
    PRIMARY KEY(order_id, product_id)
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name TEXT,
    price INT
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name TEXT,
    city TEXT,
    region TEXT
);

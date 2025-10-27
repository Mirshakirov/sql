CREATE TABLE categories
(
    id   SERIAL PRIMARY KEY,
    name TEXT
);

CREATE TABLE products
(
    id          SERIAL PRIMARY KEY,
    name        TEXT,
    price       NUMERIC(10, 2),
    category_id INT REFERENCES categories(id)
);
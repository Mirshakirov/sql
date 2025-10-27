CREATE TABLE departments  (
    id SERIAL PRIMARY KEY,
    name TEXT
);

CREATE TABLE employees  (
    id SERIAL PRIMARY KEY,
    name TEXT,
    position TEXT,
    department_id INT REFERENCES departments(id)
);

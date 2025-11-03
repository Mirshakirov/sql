CREATE TABLE students
(
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    birth_date DATE        NOT NULL,
    email      VARCHAR(100) UNIQUE,
    group_id   INT         NOT NULL
);

INSERT INTO students (first_name, last_name, birth_date, email, group_id)
VALUES ('Ali', 'Karimov', '2002-03-10', 'ali1@mail.com', 1),
       ('Ali', 'Tarimov', '2008-03-10', 'ali2@mail.com', 1),
       ('Laylo', 'Rustamova', '2001-05-15', 'laylo@mail.com', 2),
       ('Bekzod', 'Tursunov', '2000-11-21', 'bekzod@mail.com', 2),
       ('Ali', 'Karimov', '2002-03-10', 'ali3@mail.com', 1);

SELECT first_name, last_name, COUNT(*)
FROM students
GROUP BY first_name, last_name
HAVING COUNT(*) > 1;

DELETE
FROM students
WHERE student_id NOT IN (SELECT MIN(student_id)
                         FROM students
                         GROUP BY first_name, last_name);

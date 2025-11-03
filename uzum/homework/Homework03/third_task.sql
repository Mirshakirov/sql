CREATE TABLE students
(
    student_id INT PRIMARY KEY,
    full_name  VARCHAR(100),
    age        INT,
    group_id   INT
);

CREATE TABLE groups
(
    group_id   INT PRIMARY KEY,
    group_name VARCHAR(50)
);

CREATE TABLE subjects
(
    subject_id   INT PRIMARY KEY,
    subject_name VARCHAR(50)
);

CREATE TABLE grades
(
    grade_id   INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    grade      INT,
    FOREIGN KEY (student_id) REFERENCES students (student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects (subject_id)
);

-- Заполнение таблиц
INSERT INTO groups VALUES
                       (1, 'Java Developers'),
                       (2, 'Web Designers'),
                       (3, 'Data Analysts');

INSERT INTO students VALUES
                         (1, 'Ali Karimov', 21, 1),
                         (2, 'Sara Rustamova', 22, 1),
                         (3, 'John Doe', 20, 2),
                         (4, 'Lisa Smith', 23, 3),
                         (5, 'Bekzod Tursunov', 21, 3);

INSERT INTO subjects VALUES
                         (1, 'Math'),
                         (2, 'Java'),
                         (3, 'Web Design');

INSERT INTO grades VALUES
                       (1, 1, 1, 9),
                       (2, 1, 2, 10),
                       (3, 2, 1, 8),
                       (4, 2, 2, 9),
                       (5, 3, 3, 7),
                       (6, 4, 1, 10),
                       (7, 4, 2, 9),
                       (8, 5, 1, 8),
                       (9, 5, 3, 9);



SELECT COUNT(*) AS total_students FROM students;

SELECT AVG(age) AS avg_age FROM students;

SELECT MIN(age) AS min_age, MAX(age) AS max_age FROM students;

SELECT COUNT(*) AS total_grades FROM grades;


SELECT g.group_name, COUNT(s.student_id) AS student_count
FROM groups g
         LEFT JOIN students s ON g.group_id = s.group_id
GROUP BY g.group_name;


SELECT g.group_name, AVG(s.age) AS avg_age
FROM groups g
         JOIN students s ON g.group_id = s.group_id
GROUP BY g.group_name;


SELECT sub.subject_name, AVG(gr.grade) AS avg_grade
FROM subjects sub
         JOIN grades gr ON sub.subject_id = gr.subject_id
GROUP BY sub.subject_name;


SELECT COUNT(DISTINCT student_id) AS students_with_all_grades
FROM grades
GROUP BY student_id
HAVING COUNT(DISTINCT subject_id) = (SELECT COUNT(*) FROM subjects);


SELECT g.group_name, COUNT(s.student_id) AS student_count
FROM groups g
         JOIN students s ON g.group_id = s.group_id
GROUP BY g.group_name
HAVING COUNT(s.student_id) > 1;


SELECT sub.subject_name, AVG(gr.grade) AS avg_grade
FROM subjects sub
         JOIN grades gr ON sub.subject_id = gr.subject_id
GROUP BY sub.subject_name
HAVING AVG(gr.grade) > 8;


SELECT s.full_name, AVG(g.grade) AS avg_grade
FROM students s
         JOIN grades g ON s.student_id = g.student_id
GROUP BY s.full_name
HAVING AVG(g.grade) > 8.5;


CREATE DATABASE students;
USE students;

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL
);


CREATE TABLE registered_courses (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);


CREATE TABLE grades (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    grade DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);

-- for testing
INSERT INTO student (student_id, name, age) VALUES
(1, 'Ali', 20),
(2, 'Sara', 21),
(3, 'Omar', 19);

INSERT INTO registered_courses (student_id, course_id) VALUES
(1, 101),
(1, 102),
(2, 101),
(2, 103),
(3, 102);

INSERT INTO grades (student_id, course_id, grade) VALUES
(1, 101, 88.5),
(1, 102, 94.0),
(2, 101, 76.0),
(2, 103, 89.5),
(3, 102, 91.0);


SELECT g.student_id, g.course_id, g.grade
FROM grades g
JOIN (
    SELECT student_id, MAX(grade) AS max_grade
    FROM grades
    GROUP BY student_id
) m
ON g.student_id = m.student_id AND g.grade = m.max_grade;


SELECT student_id, AVG(grade) AS average_grade
FROM grades
GROUP BY student_id;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL
);

INSERT INTO Students (student_id, student_name) VALUES
    (1, 'AnToNI'),
    (2, 'borys'),
    (3, 'CEZARY'),
    (4, 'Dariusz'),
    (5, 'eLiF'),
    (6, 'FATMA'),
    (7, 'gizem');

SELECT
    student_id,
    UPPER(SUBSTRING(student_name FROM 1 FOR 1)) ||
    LOWER(SUBSTRING(student_name FROM 2)) AS student_name
FROM Students
ORDER BY student_id;

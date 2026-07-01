DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL
);

CREATE TABLE Enrollments (
    competition_id INT NOT NULL,
    student_id INT NOT NULL REFERENCES Students(student_id),
    PRIMARY KEY (competition_id, student_id)
);

INSERT INTO Students (student_id, student_name) VALUES
    (1, 'Alice'),
    (2, 'Bob'),
    (3, 'Alex'),
    (4, 'Daria'),
    (5, 'Elif');

INSERT INTO Enrollments (competition_id, student_id) VALUES
    (107, 2),
    (107, 4),
    (108, 1),
    (108, 2),
    (108, 3),
    (108, 4),
    (108, 5),
    (109, 1),
    (109, 2),
    (109, 3),
    (109, 5),
    (110, 1),
    (110, 2),
    (110, 3),
    (110, 4),
    (115, 1),
    (115, 3),
    (115, 5),
    (120, 2),
    (120, 3),
    (120, 4);

SELECT
    e.competition_id,
    ROUND(COUNT(e.student_id) * 100.0 / (SELECT COUNT(*) FROM Students), 2) AS percentage
FROM Enrollments AS e
GROUP BY e.competition_id
ORDER BY percentage DESC, e.competition_id;

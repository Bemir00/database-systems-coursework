DROP TABLE IF EXISTS Users;

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    contact VARCHAR(100) NOT NULL
);

INSERT INTO Users (user_id, name, contact) VALUES
    (1, 'Anna', 'anna@pwr.edu.pl'),
    (2, 'Bogdan', 'bogdan'),
    (3, 'Cezary', 'cezary@uj.edu.pl'),
    (4, 'Dariusz', 'dariusz@ps.pl'),
    (5, 'Edward', 'edward@psz.edu.pl'),
    (6, 'Fryderyk', 'fryderyk@gmail.com'),
    (7, 'Grzegorz', 'grzegorz@pk.edu.pl'),
    (8, 'Henryk', 'henryk_pk.edu.pl'),
    (9, 'Ignacy', 'uj.edu.pl'),
    (10, 'Jan', 'edu.pl'),
    (11, 'Krzysztof', 'krzysztof@'),
    (12, 'Leslaw', '@');

SELECT
    user_id,
    name,
    contact
FROM Users
WHERE contact ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.edu\.pl$'
ORDER BY user_id;

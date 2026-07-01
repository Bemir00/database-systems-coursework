DROP TABLE IF EXISTS Players;
DROP TABLE IF EXISTS Clubs;

CREATE TABLE Clubs (
    id INT PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    league VARCHAR(80) NOT NULL
);

CREATE TABLE Players (
    id INT PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    goals INT NOT NULL,
    clubId INT NOT NULL REFERENCES Clubs(id)
);

INSERT INTO Clubs (id, name, league) VALUES
    (1, 'FC Barcelona', 'Spanish La Liga'),
    (2, 'Real Madrid', 'Spanish La Liga'),
    (3, 'Manchester City', 'English Premier League'),
    (4, 'Liverpool', 'English Premier League'),
    (5, 'Bayern Munich', 'German Bundesliga'),
    (6, 'Borussia Dortmund', 'German Bundesliga');

INSERT INTO Players (id, name, goals, clubId) VALUES
    (1, 'Robert Lewandowski', 18, 1),
    (2, 'Lamine Yamal', 14, 1),
    (3, 'Ferran Torres', 12, 1),
    (4, 'Raphinha', 12, 1),
    (5, 'Pedri', 6, 1),
    (6, 'Kylian Mbappe', 23, 2),
    (7, 'Vinicius Junior', 16, 2),
    (8, 'Jude Bellingham', 13, 2),
    (9, 'Rodrygo', 13, 2),
    (10, 'Federico Valverde', 5, 2),
    (11, 'Erling Haaland', 27, 3),
    (12, 'Phil Foden', 15, 3),
    (13, 'Julian Alvarez', 11, 3),
    (14, 'Kevin De Bruyne', 8, 3),
    (15, 'Bernardo Silva', 8, 3),
    (16, 'Mohamed Salah', 22, 4),
    (17, 'Darwin Nunez', 15, 4),
    (18, 'Diogo Jota', 12, 4),
    (19, 'Luis Diaz', 12, 4),
    (20, 'Cody Gakpo', 9, 4),
    (21, 'Harry Kane', 30, 5),
    (22, 'Jamal Musiala', 14, 5),
    (23, 'Leroy Sane', 10, 5),
    (24, 'Thomas Muller', 7, 5),
    (25, 'Kingsley Coman', 7, 5),
    (26, 'Serhou Guirassy', 21, 6),
    (27, 'Julian Brandt', 12, 6),
    (28, 'Karim Adeyemi', 9, 6),
    (29, 'Donyell Malen', 9, 6),
    (30, 'Marco Reus', 6, 6);

WITH ranked_players AS (
    SELECT
        c.name AS club,
        p.name AS player,
        p.goals,
        DENSE_RANK() OVER (
            PARTITION BY p.clubId
            ORDER BY p.goals DESC
        ) AS goal_rank
    FROM Players AS p
    JOIN Clubs AS c
      ON c.id = p.clubId
)
SELECT
    club,
    player,
    goals
FROM ranked_players
WHERE goal_rank <= 3
ORDER BY club, goals DESC, player;

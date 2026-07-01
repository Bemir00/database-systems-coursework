DROP TABLE IF EXISTS Players;

CREATE TABLE Players (
	player_id INT PRIMARY KEY,
	name VARCHAR(50) NOT NULL,
	coach_id INT,
	points INT NOT NULL
);

INSERT INTO Players (player_id, name, coach_id, points) VALUES
	(12, 'Jan', 24, 213),
	(18, 'Janusz', NULL, 32),
	(19, 'Mariusz', 48, 281),
	(21, 'Dariusz', NULL, 67),
	(24, 'Marek', 52, 5100),
	(32, 'Cezary', NULL, 9200),
	(41, 'Darek', 16, 314);

SELECT
	p.player_id,
	p.name,
	p.coach_id,
	p.points
FROM Players AS p
WHERE p.points < 400
  AND p.coach_id IS NOT NULL
  AND NOT EXISTS (
		SELECT 1
		FROM Players AS coach
		WHERE coach.player_id = p.coach_id
  );
  
-- Creating a simple friends table to work with
-- Just starting with an id, a name, and a birthday
CREATE TABLE friends (
  id INTEGER,
  name TEXT,
  birthday DATE
);

-- Adding the first friend: Ororo Munroe
-- Using her original name before she becomes Storm
INSERT INTO friends (id, name, birthday)
VALUES (1, 'Ororo Munroe', '1940-05-30');

-- Quick check to make sure the first insert worked
SELECT * FROM friends;

-- Adding two more friends so the table has more data to work with
INSERT INTO friends (id, name, birthday)
VALUES
  (2, 'Bryan', '1997-10-12'),
  (3, 'Alex', '1998-03-25');

-- Updating Ororo's name after her "Storm" transformation
UPDATE friends
SET name = 'Storm'
WHERE name = 'Ororo Munroe';

-- Adding an email column since it's pretty standard info to have
ALTER TABLE friends
ADD COLUMN email TEXT;

-- Adding Storm's email
UPDATE friends
SET email = 'storm@codecademy.com'
WHERE name = 'Storm';

-- Adding emails for the other two friends
UPDATE friends
SET email = 'bryan@example.com'
WHERE name = 'Bryan';

UPDATE friends
SET email = 'alex@example.com'
WHERE name = 'Alex';

-- Removing Storm from the table since she's not a real person
DELETE FROM friends
WHERE name = 'Storm' OR name = 'Ororo Munroe';

-- Final look at the data to confirm everything is correct
SELECT * FROM friends;

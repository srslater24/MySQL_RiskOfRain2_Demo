-- Table (created)
USE ror2_survivors;

-- Add new data
INSERT INTO `survivor` VALUES
(1, "Commando", "The Commando is a jack-of-all-trades character is reliable in all situations of the game."),
(2, "Unnamed", "Stubbed survivor to be deleted."); 

INSERT INTO `ability` VALUES
(1, "Double Tap", "Rapidly shoot an enemy for 100% damage.", 1, 1.0, null, 1),
(2, "Phase Round", "Fire a piercing bullet for 300% damage. Deals 40% more damage each time it passes through an enemy.",
	2, 1.0, 2.0, 1),
(3, "Tactical Dive", "Roll a short distance.", 3, null, 4.0, 1),
(4, "Suppressive Fire", "Stunning. Fire repeatedly for 100% damage per bullet. The number of shots increases with attack speed.", 
	4, 1.0, 9.0, 1);

-- Select current ability data
SELECT ability_name, ability_cooldown
FROM ability;

-- Update data
UPDATE ability
SET ability_cooldown = 3.0
WHERE ability_id = 2;

-- Select updated ability data and survivor data via join
SELECT survivor_name, ability_name, ability_cooldown
FROM ability a
RIGHT JOIN survivor s
ON a.survivor_id = s.survivor_id;

-- Delete unnamed survivor
DELETE FROM survivor
WHERE survivor_id = 2;

-- Select all survivors
SELECT survivor_id, survivor_name, survivor_desc
FROM survivor;
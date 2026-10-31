UPDATE i
SET 
    bonus_strength = CASE WHEN i.bonus_strength > c.character_level THEN c.character_level ELSE i.bonus_strength END,
    bonus_armor = CASE WHEN i.bonus_armor > c.character_level THEN c.character_level ELSE i.bonus_armor END,
    bonus_health = CASE WHEN i.bonus_health > c.character_level THEN c.character_level ELSE i.bonus_health END
FROM inventory i
JOIN characters c ON i.character_id = c.character_id
WHERE i.bonus_strength > c.character_level 
   OR i.bonus_armor > c.character_level 
   OR i.bonus_health > c.character_level;
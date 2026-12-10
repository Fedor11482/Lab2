SELECT DISTINCT c.*
FROM characters c
JOIN inventory i ON c.character_id = i.character_id
WHERE c.character_level > 10
  AND ((i.bonus_strength + i.bonus_armor + i.bonus_health) / 3.0) BETWEEN 1.5 AND 3.5;
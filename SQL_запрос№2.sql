SELECT c.*
FROM characters c
LEFT JOIN inventory i ON c.character_id = i.character_id
WHERE i.inventory_id IS NULL;
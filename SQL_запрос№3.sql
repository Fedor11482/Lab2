SELECT c.*, i.item_id, i.purchase_date, i.bonus_strength, i.bonus_armor, i.bonus_health
INTO task1_result
FROM characters c
JOIN inventory i ON c.character_id = i.character_id
WHERE c.character_level > 10
AND c.character_id IN (
    SELECT character_id
    FROM inventory
    GROUP BY character_id
    HAVING AVG(CAST((bonus_strength + bonus_armor + bonus_health) AS FLOAT) / 3.0) BETWEEN 1.5 AND 3.5
);
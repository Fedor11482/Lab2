SELECT c.user_id,
       c.character_id,
       c.character_name,
       COUNT(i.inventory_id) AS active_items_count
FROM characters c
LEFT JOIN inventory i
       ON c.character_id = i.character_id
      AND i.is_active = TRUE
GROUP BY c.user_id, c.character_id, c.character_name
ORDER BY c.user_id, c.character_id;
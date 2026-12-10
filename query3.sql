SELECT c.character_id,
       c.user_id,
       c.character_name,
       c.character_story,
       c.character_level,
       c.special_skills,
       i.inventory_id,
       i.item_id,
       i.purchase_date,
       i.is_active,
       i.bonus_strength,
       i.bonus_armor,
       i.bonus_health
INTO top_characters_inventory
FROM characters c
JOIN inventory i ON c.character_id = i.character_id
WHERE c.character_level > 10
  AND ((i.bonus_strength + i.bonus_armor + i.bonus_health) / 3.0) BETWEEN 1.5 AND 3.5;
DELETE FROM top_characters_inventory
WHERE character_id NOT IN (
    SELECT DISTINCT character_id
    FROM inventory
    WHERE EXTRACT(YEAR FROM purchase_date) = EXTRACT(YEAR FROM CURRENT_DATE)
);
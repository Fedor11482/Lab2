INSERT INTO task1_result (
    character_id, user_id, character_name, character_story, character_level, special_skills,
    item_id, purchase_date, bonus_strength, bonus_armor, bonus_health
)
SELECT 
    c.character_id, c.user_id, c.character_name, c.character_story, c.character_level, c.special_skills,
    0, GETDATE(), 0, 0, 0 -- Вместо NULL передаем текущую дату
FROM characters c
WHERE (
    LEN(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
         LOWER(c.character_name), 'а', ''), 'е', ''), 'и', ''), 'о', ''), 'у', ''), ' ', '')) < 5
    OR LEN(LOWER(c.character_name)) < 5
);
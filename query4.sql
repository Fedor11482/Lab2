INSERT INTO top_characters_inventory (
    character_id,
    user_id,
    character_name,
    character_story,
    character_level,
    special_skills
)
SELECT c.character_id,
       c.user_id,
       c.character_name,
       c.character_story,
       c.character_level,
       c.special_skills
FROM characters c
WHERE (
    SELECT COUNT(DISTINCT ch)
    FROM REGEXP_SPLIT_TO_TABLE(LOWER(c.character_name), '') AS ch
    WHERE ch ~ '[a-zа-яё]'
) < 5;
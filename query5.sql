UPDATE top_characters_inventory
SET bonus_strength = LEAST(bonus_strength, character_level),
    bonus_armor    = LEAST(bonus_armor, character_level),
    bonus_health   = LEAST(bonus_health, character_level)
WHERE bonus_strength > character_level
   OR bonus_armor > character_level
   OR bonus_health > character_level;
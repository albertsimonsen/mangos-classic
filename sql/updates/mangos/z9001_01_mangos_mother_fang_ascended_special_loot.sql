-- Mother Fang Ascended special loot.
-- Creates blue versions of Mother Fang's two special drops and assigns them
-- directly to LootId 90001 at roughly 10% each.

DELETE FROM item_template WHERE entry IN (90010, 90011);

CREATE TEMPORARY TABLE tmp_mother_fang_ascended_item LIKE item_template;

INSERT INTO tmp_mother_fang_ascended_item
SELECT * FROM item_template WHERE entry = 6148;

UPDATE tmp_mother_fang_ascended_item
SET
    entry = 90010,
    name = 'Ascended Web-covered Boots',
    Quality = 3,
    BuyPrice = 900,
    SellPrice = 180,
    stat_type1 = 5,
    stat_value1 = 3,
    stat_type2 = 6,
    stat_value2 = 2,
    stat_type3 = 0,
    stat_value3 = 0,
    armor = 17,
    MaxDurability = 30,
    DisenchantID = 1;

INSERT INTO item_template
SELECT * FROM tmp_mother_fang_ascended_item;

TRUNCATE TABLE tmp_mother_fang_ascended_item;

INSERT INTO tmp_mother_fang_ascended_item
SELECT * FROM item_template WHERE entry = 3000;

UPDATE tmp_mother_fang_ascended_item
SET
    entry = 90011,
    name = 'Ascended Brood Mother Carapace',
    Quality = 3,
    BuyPrice = 1200,
    SellPrice = 240,
    stat_type1 = 3,
    stat_value1 = 3,
    stat_type2 = 4,
    stat_value2 = 2,
    stat_type3 = 0,
    stat_value3 = 0,
    armor = 68,
    MaxDurability = 65,
    DisenchantID = 1;

INSERT INTO item_template
SELECT * FROM tmp_mother_fang_ascended_item;

DROP TEMPORARY TABLE tmp_mother_fang_ascended_item;

-- Keep the inherited normal Mother Fang special loot reference for the
-- ascended version and add the blue ascended drops alongside it. Other common
-- loot on LootId 90001 remains unchanged.
DELETE FROM creature_loot_template
WHERE entry = 90001
  AND item IN (65005, 90010, 90011);

INSERT INTO creature_loot_template
    (entry, item, ChanceOrQuestChance, groupid, mincountOrRef, maxcount, condition_id, comments)
VALUES
    (90001, 65005, 100, 0, -65005, 1, 0, 'NPC LOOT (Rare NPC Loot) - Mother Fang - Special Items'),
    (90001, 90010, 10, 0, 1, 1, 0, 'NPC LOOT (Rare NPC Loot) - Mother Fang Ascended - Ascended Web-covered Boots'),
    (90001, 90011, 10, 0, 1, 1, 0, 'NPC LOOT (Rare NPC Loot) - Mother Fang Ascended - Ascended Brood Mother Carapace');

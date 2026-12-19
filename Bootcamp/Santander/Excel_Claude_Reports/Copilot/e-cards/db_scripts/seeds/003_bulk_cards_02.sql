-- ==========================================
-- POKEMON TCG - 30 ADDITIONAL CARDS
-- COLLECTION: BASE SET (1999)
-- ==========================================

BEGIN;

WITH SeedCards (
    CardNumber,
    CardName,
    CardHp,
    TypeName,
    StageName
) AS (
    VALUES
        -- ==================================
        -- UNCOMMON POKEMON
        -- ==================================

        (40, 'Raticate',    60, 'Colorless', 'Stage 1'),
        (41, 'Seel',        60, 'Water',     'Basic'),

        -- ==================================
        -- COMMON POKEMON
        -- ==================================

        (45, 'Caterpie',    40, 'Grass',     'Basic'),
        (47, 'Diglett',     30, 'Fighting',  'Basic'),
        (48, 'Doduo',       50, 'Colorless', 'Basic'),
        (49, 'Drowzee',     50, 'Psychic',   'Basic'),
        (50, 'Gastly',      30, 'Psychic',   'Basic'),
        (51, 'Koffing',     50, 'Grass',     'Basic'),
        (52, 'Machop',      50, 'Fighting',  'Basic'),
        (53, 'Magnemite',   40, 'Lightning', 'Basic'),
        (54, 'Metapod',     70, 'Grass',     'Stage 1'),
        (55, 'Nidoran M',   40, 'Grass',     'Basic'),
        (56, 'Onix',        90, 'Fighting',  'Basic'),
        (57, 'Pidgey',      40, 'Colorless', 'Basic'),

        (59, 'Poliwag',     40, 'Water',     'Basic'),
        (60, 'Ponyta',      40, 'Fire',      'Basic'),
        (61, 'Rattata',     30, 'Colorless', 'Basic'),
        (62, 'Sandshrew',   40, 'Fighting',  'Basic'),

        (64, 'Starmie',     60, 'Water',     'Stage 1'),
        (65, 'Staryu',      40, 'Water',     'Basic'),
        (66, 'Tangela',     50, 'Grass',     'Basic'),
        (67, 'Voltorb',     40, 'Lightning', 'Basic'),
        (68, 'Vulpix',      50, 'Fire',      'Basic'),
        (69, 'Weedle',      40, 'Grass',     'Basic'),

        -- ==================================
        -- TRAINER CARDS
        -- ==================================

        (70, 'Clefairy Doll',          NULL, NULL, NULL),
        (71, 'Computer Search',        NULL, NULL, NULL),
        (72, 'Devolution Spray',       NULL, NULL, NULL),
        (73, 'Impostor Professor Oak', NULL, NULL, NULL),
        (74, 'Item Finder',            NULL, NULL, NULL),
        (75, 'Lass',                   NULL, NULL, NULL)
)

-- ==========================================
-- INSERT INTO CARDS
-- ==========================================

INSERT INTO Cards (
    Hp,
    Name,
    Info,
    Attack,
    Damage,
    Weak,
    Resis,
    Retreat,
    CardNumberInCollection,
    CollectionId,
    TypeId,
    StageId
)

SELECT
    sc.CardHp,
    sc.CardName,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    sc.CardNumber::VARCHAR(20),
    col.Id,
    t.Id,
    s.Id

FROM SeedCards sc

INNER JOIN Collections col
    ON col.Id = (
        SELECT MIN(Id)
        FROM Collections
        WHERE CollectionSetName = 'Base Set'
    )

LEFT JOIN Types t
    ON t.Name = sc.TypeName

LEFT JOIN Stages s
    ON s.Name = sc.StageName

ON CONFLICT (
    CollectionId,
    CardNumberInCollection
)
DO NOTHING;

COMMIT;


-- ==========================================
-- VALIDATE INSERTED CARDS
-- ==========================================

SELECT
    c.Id,
    c.Name,
    c.Hp,
    t.Name AS Type,
    s.Name AS Stage,
    c.CardNumberInCollection,
    col.CollectionSetName

FROM Cards c

INNER JOIN Collections col
    ON c.CollectionId = col.Id

LEFT JOIN Types t
    ON c.TypeId = t.Id

LEFT JOIN Stages s
    ON c.StageId = s.Id

WHERE col.CollectionSetName = 'Base Set'

ORDER BY
    c.CardNumberInCollection::INTEGER;


-- ==========================================
-- COUNT CARDS BY COLLECTION
-- ==========================================

SELECT
    col.CollectionSetName,
    col.TotalCardsInCollection,
    COUNT(c.Id) AS RegisteredCards,
    col.TotalCardsInCollection - COUNT(c.Id) AS MissingCards

FROM Collections col

LEFT JOIN Cards c
    ON c.CollectionId = col.Id

GROUP BY
    col.Id,
    col.CollectionSetName,
    col.TotalCardsInCollection;

-- ==========================================
-- POKEMON TCG - 30 ADDITIONAL CARDS
-- BASE SET: 27 CARDS
-- JUNGLE: 3 CARDS
-- ==========================================

BEGIN;

-- ==========================================
-- 1. CREATE JUNGLE COLLECTION
-- ==========================================

INSERT INTO Collections (
    CollectionSetName,
    ReleaseDate,
    TotalCardsInCollection
)
SELECT
    'Jungle',
    DATE '1999-06-16',
    64
WHERE NOT EXISTS (
    SELECT 1
    FROM Collections
    WHERE CollectionSetName = 'Jungle'
);


-- ==========================================
-- 2. SEED 30 CARDS
-- ==========================================

WITH SeedCards (
    CollectionName,
    CardNumber,
    CardName,
    CardHp,
    TypeName,
    StageName,
    CardInfo,
    CardAttack,
    CardDamage
) AS (
    VALUES

    -- ======================================
    -- BASE SET - TRAINER CARDS
    -- ======================================

    ('Base Set', 76, 'Pokemon Breeder',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 77, 'Pokemon Trader',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 78, 'Scoop Up',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 79, 'Super Energy Removal',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 80, 'Defender',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 81, 'Energy Retrieval',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 82, 'Full Heal',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 83, 'Maintenance',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 84, 'PlusPower',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 85, 'Pokemon Center',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 86, 'Pokemon Flute',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 87, 'Pokedex',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 88, 'Professor Oak',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 89, 'Revive',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 90, 'Super Potion',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 91, 'Bill',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 92, 'Energy Removal',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 93, 'Gust of Wind',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 94, 'Potion',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 95, 'Switch',
     NULL, NULL, NULL, NULL, NULL, NULL),

    -- ======================================
    -- BASE SET - ENERGY CARDS
    -- ======================================

    ('Base Set', 96, 'Double Colorless Energy',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 97, 'Fighting Energy',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 98, 'Fire Energy',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 99, 'Grass Energy',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 100, 'Lightning Energy',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 101, 'Psychic Energy',
     NULL, NULL, NULL, NULL, NULL, NULL),

    ('Base Set', 102, 'Water Energy',
     NULL, NULL, NULL, NULL, NULL, NULL),

    -- ======================================
    -- JUNGLE - POKEMON CARDS
    -- ======================================

    ('Jungle', 1, 'Clefable',
     70, 'Colorless', 'Stage 1',
     NULL,
     'Metronome; Minimize',
     NULL),

    ('Jungle', 2, 'Electrode',
     90, 'Lightning', 'Stage 1',
     NULL,
     'Tackle; Chain Lightning',
     '20; 20'),

    ('Jungle', 3, 'Flareon',
     70, 'Fire', 'Stage 1',
     NULL,
     'Quick Attack; Flamethrower',
     '10+; 60')
)

-- ==========================================
-- 3. INSERT INTO CARDS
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
    sc.CardInfo,
    sc.CardAttack,
    sc.CardDamage,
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
        SELECT MIN(c2.Id)
        FROM Collections c2
        WHERE c2.CollectionSetName = sc.CollectionName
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
-- 4. VALIDATE CARDS BY COLLECTION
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
    col.TotalCardsInCollection

ORDER BY
    col.CollectionSetName;


-- ==========================================
-- 5. VIEW ALL REGISTERED CARDS
-- ==========================================

SELECT
    c.Id,
    c.Name,
    c.Hp,
    t.Name AS Type,
    s.Name AS Stage,
    c.Attack,
    c.Damage,
    c.CardNumberInCollection,
    col.CollectionSetName

FROM Cards c

INNER JOIN Collections col
    ON c.CollectionId = col.Id

LEFT JOIN Types t
    ON c.TypeId = t.Id

LEFT JOIN Stages s
    ON c.StageId = s.Id

ORDER BY
    col.CollectionSetName,
    c.CardNumberInCollection::INTEGER;

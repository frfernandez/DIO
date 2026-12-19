-- ==========================================
-- POKEMON TCG DATABASE
-- INITIAL SEED DATA
-- POSTGRESQL
-- ==========================================

BEGIN;

-- ==========================================
-- 1. TYPES
-- ==========================================

INSERT INTO Types (Name)
VALUES
    ('Grass'),
    ('Fire'),
    ('Water'),
    ('Lightning'),
    ('Psychic'),
    ('Fighting'),
    ('Darkness'),
    ('Metal'),
    ('Dragon'),
    ('Fairy'),
    ('Colorless')
ON CONFLICT (Name) DO NOTHING;


-- ==========================================
-- 2. STAGES
-- ==========================================

INSERT INTO Stages (Name)
VALUES
    ('Basic'),
    ('Stage 1'),
    ('Stage 2'),
    ('Baby'),
    ('BREAK'),
    ('VMAX'),
    ('VSTAR')
ON CONFLICT (Name) DO NOTHING;


-- ==========================================
-- 3. COLLECTIONS
-- ==========================================

INSERT INTO Collections (
    CollectionSetName,
    ReleaseDate,
    TotalCardsInCollection
)
SELECT
    'Base Set',
    DATE '1999-01-09',
    102
WHERE NOT EXISTS (
    SELECT 1
    FROM Collections
    WHERE CollectionSetName = 'Base Set'
);


-- ==========================================
-- 4. CARDS
-- BASE SET (1999)
-- ==========================================

WITH SeedCards (
    CardNumber,
    CardName,
    CardHp,
    TypeName,
    StageName,
    CardInfo,
    CardAttack,
    CardDamage,
    CardWeak,
    CardResis,
    CardRetreat
) AS (
    VALUES

    -- Rare holographic cards

    (1, 'Alakazam', 80,
     'Psychic', 'Stage 2',
     'Pokemon Power: Damage Swap',
     'Confuse Ray', '30',
     'Psychic', NULL, '3'),

    (2, 'Blastoise', 100,
     'Water', 'Stage 2',
     'Pokemon Power: Rain Dance',
     'Hydro Pump', '40+',
     'Lightning', NULL, '3'),

    (3, 'Chansey', 120,
     'Colorless', 'Basic',
     NULL,
     'Scrunch; Double-edge', '0; 80',
     'Fighting', 'Psychic', '1'),

    (4, 'Charizard', 120,
     'Fire', 'Stage 2',
     'Pokemon Power: Energy Burn',
     'Fire Spin', '100',
     'Water', 'Fighting', '3'),

    (5, 'Clefairy', 40,
     'Colorless', 'Basic',
     NULL,
     'Sing; Metronome', NULL,
     'Fighting', 'Psychic', '1'),

    (6, 'Gyarados', 100,
     'Water', 'Stage 1',
     NULL,
     'Dragon Rage; Bubblebeam', '50; 40',
     'Grass', 'Fighting', '3'),

    (7, 'Hitmonchan', 70,
     'Fighting', 'Basic',
     NULL,
     'Jab', '20',
     NULL, NULL, NULL),

    (8, 'Machamp', 100,
     'Fighting', 'Stage 2',
     NULL,
     NULL, NULL,
     NULL, NULL, NULL),

    (10, 'Mewtwo', 60,
     'Psychic', 'Basic',
     NULL,
     NULL, NULL,
     NULL, NULL, NULL),

    (14, 'Raichu', 80,
     'Lightning', 'Stage 1',
     NULL,
     'Agility; Thunder', '20; 60',
     'Fighting', NULL, '1'),

    (15, 'Venusaur', 100,
     'Grass', 'Stage 2',
     'Pokemon Power: Energy Trans',
     'Solarbeam', '60',
     'Fire', NULL, '2'),

    (16, 'Zapdos', 90,
     'Lightning', 'Basic',
     NULL,
     'Thunder; Thunderbolt', '60; 100',
     NULL, 'Fighting', '3'),

    -- Rare cards

    (17, 'Beedrill', 80,
     'Grass', 'Stage 2',
     NULL,
     'Twineedle; Poison Sting', '30x; 40',
     'Fire', 'Fighting', NULL),

    (18, 'Dragonair', 80,
     'Colorless', 'Stage 1',
     NULL,
     'Slam; Hyper Beam', '30x; 20',
     NULL, 'Psychic', '2'),

    (20, 'Electabuzz', 70,
     'Lightning', 'Basic',
     NULL,
     NULL, NULL,
     NULL, NULL, NULL),

    -- Uncommon cards

    (24, 'Charmeleon', 80,
     'Fire', 'Stage 1',
     NULL,
     'Slash; Flamethrower', '30; 50',
     'Water', NULL, '1'),

    (26, 'Dratini', 40,
     'Colorless', 'Basic',
     NULL,
     'Pound', '10',
     NULL, 'Psychic', '1'),

    (28, 'Growlithe', 60,
     'Fire', 'Basic',
     NULL,
     'Flare', '20',
     'Water', NULL, '1'),

    (30, 'Ivysaur', 60,
     'Grass', 'Stage 1',
     NULL,
     'Vine Whip; Poisonpowder', '30; 20',
     'Fire', NULL, '1'),

    (42, 'Wartortle', 70,
     'Water', 'Stage 1',
     NULL,
     'Withdraw; Bite', '0; 40',
     'Lightning', NULL, NULL),

    -- Common cards

    (43, 'Abra', 30,
     'Psychic', 'Basic',
     NULL,
     'Psyshock', '10',
     'Psychic', NULL, NULL),

    (44, 'Bulbasaur', 40,
     'Grass', 'Basic',
     NULL,
     'Leech Seed', '20',
     'Fire', NULL, '1'),

    (46, 'Charmander', 50,
     'Fire', 'Basic',
     NULL,
     'Scratch; Ember', '10; 30',
     'Water', NULL, '1'),

    (58, 'Pikachu', 40,
     'Lightning', 'Basic',
     NULL,
     'Gnaw; Thunder Jolt', '10; 30',
     'Fighting', NULL, '1'),

    (63, 'Squirtle', 40,
     'Water', 'Basic',
     NULL,
     'Bubble; Withdraw', '10; 0',
     'Lightning', NULL, '1')
)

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
    sc.CardWeak,
    sc.CardResis,
    sc.CardRetreat,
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

INNER JOIN Types t
    ON t.Name = sc.TypeName

INNER JOIN Stages s
    ON s.Name = sc.StageName

ON CONFLICT (
    CollectionId,
    CardNumberInCollection
)
DO NOTHING;


COMMIT;


-- ==========================================
-- 5. VALIDATE SEED DATA
-- ==========================================

SELECT
    'Collections' AS TableName,
    COUNT(*) AS TotalRecords
FROM Collections

UNION ALL

SELECT
    'Types',
    COUNT(*)
FROM Types

UNION ALL

SELECT
    'Stages',
    COUNT(*)
FROM Stages

UNION ALL

SELECT
    'Cards',
    COUNT(*)
FROM Cards;


-- ==========================================
-- 6. VIEW CARDS WITH RELATIONSHIPS
-- ==========================================

SELECT
    c.Id,
    c.Name,
    c.Hp,
    t.Name AS Type,
    s.Name AS Stage,
    c.Info,
    c.Attack,
    c.Damage,
    c.Weak,
    c.Resis,
    c.Retreat,
    c.CardNumberInCollection,
    col.CollectionSetName,
    col.ReleaseDate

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

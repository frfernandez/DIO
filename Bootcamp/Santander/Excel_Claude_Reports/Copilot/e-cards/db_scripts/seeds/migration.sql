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
GO
-- ==========================================
-- POKEMON TCG - 20 ADDITIONAL CARDS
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
        (9,  'Magneton',    60,  'Lightning', 'Stage 1'),
        (11, 'Nidoking',    90,  'Grass',     'Stage 2'),
        (12, 'Ninetales',   80,  'Fire',      'Stage 1'),
        (13, 'Poliwrath',   90,  'Water',     'Stage 2'),
        (19, 'Dugtrio',     70,  'Fighting',  'Stage 1'),
        (21, 'Electrode',   80,  'Lightning', 'Stage 1'),
        (22, 'Pidgeotto',   60,  'Colorless', 'Stage 1'),
        (23, 'Arcanine',   100,  'Fire',      'Stage 1'),
        (25, 'Dewgong',     80,  'Water',     'Stage 1'),
        (27, 'Farfetch''d', 50,  'Colorless', 'Basic'),
        (29, 'Haunter',     60,  'Psychic',   'Stage 1'),
        (31, 'Jynx',        70,  'Psychic',   'Basic'),
        (32, 'Kadabra',     60,  'Psychic',   'Stage 1'),
        (33, 'Kakuna',      80,  'Grass',     'Stage 1'),
        (34, 'Machoke',     80,  'Fighting',  'Stage 1'),
        (35, 'Magikarp',    30,  'Water',     'Basic'),
        (36, 'Magmar',      50,  'Fire',      'Basic'),
        (37, 'Nidorino',    60,  'Grass',     'Stage 1'),
        (38, 'Poliwhirl',   60,  'Water',     'Stage 1'),
        (39, 'Porygon',     30,  'Colorless', 'Basic')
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
    ON col.CollectionSetName = 'Base Set'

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
GO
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
GO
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
GO

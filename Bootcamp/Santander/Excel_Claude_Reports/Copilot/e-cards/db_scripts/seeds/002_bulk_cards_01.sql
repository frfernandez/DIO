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

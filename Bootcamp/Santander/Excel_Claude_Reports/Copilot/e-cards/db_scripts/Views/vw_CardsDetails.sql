CREATE OR REPLACE VIEW vw_CardsDetails AS
SELECT
    c.Id,
    c.Hp,
    c.Name,
    c.Info,
    c.Attack,
    c.Damage,
    c.Weak,
    c.Resis,
    c.Retreat,
    c.CardNumberInCollection,
    col.CollectionSetName AS CollectionName,
    t.Name AS TypeName,
    s.Name AS StageName

FROM Cards c

INNER JOIN Collections col
    ON c.CollectionId = col.Id

LEFT JOIN Types t
    ON c.TypeId = t.Id

LEFT JOIN Stages s
    ON c.StageId = s.Id;

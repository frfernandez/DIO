-- ==========================================
-- POKEMON TCG DATABASE
-- POSTGRESQL
-- ==========================================

-- ==========================================
-- TABLE: Collections
-- ==========================================

CREATE TABLE Collections (
    Id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    CollectionSetName VARCHAR(100) NOT NULL,
    ReleaseDate DATE,
    TotalCardsInCollection SMALLINT NOT NULL DEFAULT 0,

    CONSTRAINT CK_Collections_TotalCards
        CHECK (TotalCardsInCollection >= 0)
);

-- ==========================================
-- TABLE: Types
-- ==========================================

CREATE TABLE Types (
    Id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Name VARCHAR(30) NOT NULL UNIQUE
);

-- ==========================================
-- TABLE: Stages
-- ==========================================

CREATE TABLE Stages (
    Id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Name VARCHAR(30) NOT NULL UNIQUE
);

-- ==========================================
-- TABLE: Cards
-- ==========================================

CREATE TABLE Cards (
    Id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Hp SMALLINT,
    Name VARCHAR(100) NOT NULL,
    Info TEXT,
    Attack TEXT,
    Damage VARCHAR(20),
    Weak VARCHAR(30),
    Resis VARCHAR(30),
    Retreat VARCHAR(30),
    CardNumberInCollection VARCHAR(20) NOT NULL,

    CollectionId INTEGER NOT NULL,
    TypeId INTEGER,
    StageId INTEGER,

    -- Foreign Keys

    CONSTRAINT FK_Cards_Collections
        FOREIGN KEY (CollectionId)
        REFERENCES Collections(Id)
        ON DELETE CASCADE,

    CONSTRAINT FK_Cards_Types
        FOREIGN KEY (TypeId)
        REFERENCES Types(Id)
        ON DELETE RESTRICT,

    CONSTRAINT FK_Cards_Stages
        FOREIGN KEY (StageId)
        REFERENCES Stages(Id)
        ON DELETE RESTRICT,

    -- Unique Constraints

    CONSTRAINT UQ_Cards_Collection_Number
        UNIQUE (CollectionId, CardNumberInCollection),

    -- Check Constraints

    CONSTRAINT CK_Cards_Hp
        CHECK (Hp >= 0)
);

-- ==========================================
-- INDEXES
-- ==========================================

CREATE INDEX IDX_Cards_CollectionId
ON Cards(CollectionId);

CREATE INDEX IDX_Cards_TypeId
ON Cards(TypeId);

CREATE INDEX IDX_Cards_StageId
ON Cards(StageId);

CREATE INDEX IDX_Cards_Name
ON Cards(Name);

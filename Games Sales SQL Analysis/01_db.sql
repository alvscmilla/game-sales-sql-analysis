CREATE database games;

USE games;

CREATE TABLE Jogos (
	IdJogo INT PRIMARY KEY,
    NomeJogo VARCHAR(150) NOT NULL,
    Genero VARCHAR(50) NOT NULL,
    Score DECIMAL (4,1),
    DataLancamento DATE
);

INSERT INTO Jogos (IdJogo, NomeJogo, Genero, Score, DataLancamento) 
VALUES
(1, 'The Legend of Zelda: Tears of the Kingdom - Nintendo Switch 2 Edition', 'Aventura', 94.5, '2025-06-05'),
(2,'Hades II', 'RPG', 94.5, '2025-09-25'),
(3, 'Split Fiction', 'Aventura', 91.0, '2025-03-06'),
(4, 'Clair Obscur: Expedition 33', 'RPG', 91.5, '2025-04-24'),
(5, 'Hollow Knight: Silksong', 'Metroidvania', 90.5, '2025-09-04'),
(6, 'F1 25', 'Corrida', 80.0, '2025-05-30'),
(7, 'Death Stranding 2: On The Beach', 'Aventura', 90.5, '2025-06-26'),
(8, 'Kingdom Come: Deliverance II', 'RPG', 89.0, '2025-02-04'),
(9, 'ARC Raiders', 'Shooter', 89.5, '2025-10-30'),
(10, 'Ghost of Yotei', 'Ação', 89.0, '2025-10-02'),
(11, 'Dispatch', 'Narrativo', 84.0, '2025-10-22'),
(12, 'Silent Hill f', 'Horror', 85.5, '2025-09-25'),
(13, 'Donkey Kong Bananza', 'Plataforma', 91.0, '2025-07-17'),
(14, 'Doom: The Dark Ages', 'FPS', 87.0, '2025-05-15'),
(15, 'Elden Ring Nightreign', 'RPG', 77.0, '2025-05-30'),
(16, 'Metal Gear Solid Delta: Snake Eater', 'Stealth', 85.5, '2025-08-28'),
(17, 'Monster Hunter Wilds', 'RPG', 88.5, '2025-02-28'),
(18, 'Mario Kart World', 'Corrida', 86.0, '2025-06-05'),
(19, 'Sektori', 'Roguelike', 90.0, '2025-11-18'),
(20, 'Like a Dragon: Pirate Yakuza in Hawaii', 'Ação', 80.0, '2025-02-21');
-- SELECT * FROM Jogos;

CREATE TABLE Plataforma (
	IdPlataforma INT PRIMARY KEY,
    NomePlataforma VARCHAR(50)
);

INSERT INTO Plataforma (IdPlataforma, NomePlataforma)
VALUES
(1 , 'PC'),
(2, 'PlayStation 5'),
(3, 'Xbox Series X/S'),
(4, 'Nintendo Switch 2' );

CREATE TABLE JogoPlataforma (
    IdJogo INT,
    IdPlataforma INT,

    PRIMARY KEY (IdJogo, IdPlataforma),

    FOREIGN KEY (IdJogo)
        REFERENCES Jogos(IdJogo),

    FOREIGN KEY (IdPlataforma)
        REFERENCES Plataforma(IdPlataforma)
);

CREATE TABLE JogoPlataforma (
    IdJogo INT,
    IdPlataforma INT,

    PRIMARY KEY (IdJogo, IdPlataforma),

    FOREIGN KEY (IdJogo) REFERENCES Jogos(IdJogo),
    FOREIGN KEY (IdPlataforma) REFERENCES Plataforma(IdPlataforma)
);

INSERT INTO JogoPlataforma (IdJogo, IdPlataforma)
VALUES
(1, 4),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(3, 1),
(3, 2),
(3, 3),
(4, 1),
(4, 2),
(4, 3),
(5, 1),
(5, 2),
(5, 3),
(5, 4),
(6, 1),
(6, 2),
(6, 3),
(7, 2),
(8, 1),
(8, 2),
(8, 3),
(9, 1),
(9, 2),
(9, 3),
(10, 2),
(11, 1),
(12, 1),
(12, 2),
(12, 3),
(13, 4),
(14 ,1),
(14, 2),
(14, 3),
(15, 1),
(15, 2),
(15, 3),
(16, 1),
(16, 2),
(16, 3),
(17, 1),
(17, 2),
(17, 3),
(18, 4),
(19, 1),
(20, 1),
(20, 2),
(20, 3);

CREATE TABLE Vendas(
	IdVenda INT PRIMARY KEY,
    IdJogo INT,
    IdPlataforma INT,
    QuantidadeVendas INT,
    AnoReferencia YEAR,
    TipoRegistro VARCHAR(15),
    
	FOREIGN KEY (IdJogo) REFERENCES Jogos(IdJogo),
    FOREIGN KEY (IdPlataforma) REFERENCES Plataforma(IdPlataforma)
);

INSERT INTO Vendas (IdVenda, IdJogo, IdPlataforma, QuantidadeVendas, AnoReferencia, TipoRegistro)
VALUES
(1, 1, 4, 1200000, 2026, 'Estimado'),
(2, 2, 1, 1700000, 2026, 'Estimado'),
(3, 2, 2, 700000, 2026, 'Estimado'),
(4, 2, 3, 450000, 2026, 'Estimado'),
(5, 2, 4, 350000, 2026, 'Estimado'),
(6, 3, 1, 2800000, 2026, 'Oficial'),
(7, 3, 2, 2500000, 2026, 'Oficial'),
(8, 3, 3, 1700000, 2026, 'Oficial'),
(9, 4, 1, 3000000, 2026, 'Oficial'),
(10, 4, 2, 1400000, 2026, 'Oficial'),
(11, 4, 3, 600000, 2026, 'Oficial'),
(12, 5, 1, 2400000, 2026, 'Estimado'),
(13, 5, 2, 900000, 2026, 'Estimado'),
(14, 5, 3, 700000, 2026, 'Estimado'),
(15, 5, 4, 1500000, 2026, 'Estimado'),
(16, 6, 1, 950000, 2026, 'Estimado'),
(17, 6, 2, 700000, 2026, 'Estimado'),
(18, 6, 3, 350000, 2026, 'Estimado'),
(19, 7, 2, 2000000, 2026, 'Oficial'),
(20, 8, 1, 2800000, 2026, 'Oficial'),
(21, 8, 2, 2200000, 2026, 'Oficial'),
(22, 8, 3, 1000000, 2026, 'Oficial'),
(23, 9, 1, 1000000, 2026, 'Estimado'),
(24, 9, 2, 500000, 2026, 'Estimado'),
(25, 9, 3, 300000, 2026, 'Estimado'),
(26, 10, 2, 3500000, 2026, 'Estimado'),
(27, 11, 1, 1200000, 2026, 'Estimado'),
(28, 12, 1, 900000, 2026, 'Estimado'),
(29, 12, 2, 700000, 2026, 'Estimado'),
(30, 12, 3, 800000, 2026, 'Estimado'),
(31, 13, 4, 4520000, 2026, 'Oficial'),
(32, 14, 1, 1400000, 2026, 'Estimado'),
(33, 14, 2, 800000, 2026, 'Estimado'),
(34, 14, 3, 400000, 2026, 'Estimado'),
(35, 15, 1, 1800000, 2026, 'Estimado'),
(36, 15, 2, 1400000, 2026, 'Estimado'),
(37, 15, 3, 800000, 2026, 'Estimado'),
(38, 16, 1, 900000, 2026, 'Estimado'),
(39, 16, 2, 900000, 2026, 'Estimado'),
(40, 16, 3, 400000, 2026, 'Estimado'),
(41, 17, 1, 5500000, 2026, 'Oficial'),
(42, 17, 2, 3900000, 2026, 'Oficial'),
(43, 17, 3, 1690000, 2026, 'Oficial'),
(44, 18, 4, 14700000, 2026, 'Oficial'),
(45, 19, 1, 250000, 2026, 'Estimado'),
(46, 20, 1, 700000, 2026, 'Estimado'),
(47, 20, 2, 600000, 2026, 'Estimado'),
(48, 20, 3, 300000, 2026, 'Estimado');


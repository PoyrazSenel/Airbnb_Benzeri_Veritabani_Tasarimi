CREATE DATABASE KonaklamaRezervasyon_Final_Guncel;
GO

USE KonaklamaRezervasyon_Final_Guncel;
GO

CREATE TABLE Kullanýcýlar (
    KullanýcýNo INT IDENTITY(1,1) PRIMARY KEY,
    Ad NVARCHAR(50) NOT NULL,
    Soyad NVARCHAR(50) NOT NULL,
    Eposta NVARCHAR(150) NOT NULL UNIQUE
)	

CREATE TABLE Ýlanlar
(
    ÝlanNo INT IDENTITY(1,1) PRIMARY KEY,
    EvSahibiNo INT NOT NULL,
    Baþlýk NVARCHAR(150) NOT NULL,
    GecelikFiyat DECIMAL(10,2) NOT NULL,

    CONSTRAINT FK_Ýlanlar_EvSahibi FOREIGN KEY (EvSahibiNo) REFERENCES Kullanýcýlar(KullanýcýNo),

    CONSTRAINT CHK_Ýlanlar_GecelikFiyat CHECK (GecelikFiyat > 0)
)

CREATE TABLE Rezervasyonlar (
    RezervasyonNo INT IDENTITY(1,1) PRIMARY KEY,
    ÝlanNo INT NOT NULL,
    MisafirNo INT NOT NULL,
    GiriþTarihi DATE NOT NULL,
    ÇýkýþTarihi DATE NOT NULL,

    CONSTRAINT FK_Rezervasyonlar_Ýlan FOREIGN KEY (ÝlanNo) REFERENCES Ýlanlar(ÝlanNo),

    CONSTRAINT FK_Rezervasyonlar_Misafir FOREIGN KEY (MisafirNo) REFERENCES Kullanýcýlar(KullanýcýNo),

    CONSTRAINT CHK_Rezervasyonlar_Tarihler CHECK (ÇýkýþTarihi > GiriþTarihi)
)

CREATE TABLE Olanaklar (
    OlanakNo INT IDENTITY(1,1) PRIMARY KEY,
    OlanakAdý NVARCHAR(60) NOT NULL UNIQUE
)

CREATE TABLE ÝlanOlanaklarý (
    ÝlanNo INT NOT NULL,
    OlanakNo INT NOT NULL,

    CONSTRAINT PK_ÝlanOlanaklarý PRIMARY KEY (ÝlanNo, OlanakNo),

    CONSTRAINT FK_ÝlanOlanaklarý_Ýlan FOREIGN KEY (ÝlanNo) REFERENCES Ýlanlar(ÝlanNo),

    CONSTRAINT FK_ÝlanOlanaklarý_Olanak FOREIGN KEY (OlanakNo) REFERENCES Olanaklar(OlanakNo)
)

CREATE TABLE Ýller (
    ÝlNo INT IDENTITY(1,1) PRIMARY KEY,
    ÝlAdý NVARCHAR(50) NOT NULL UNIQUE
)

CREATE TABLE Ýlçeler (
    ÝlçeNo INT IDENTITY(1,1) PRIMARY KEY,
    ÝlNo INT NOT NULL,
    ÝlçeAdý NVARCHAR(60) NOT NULL,

    CONSTRAINT FK_Ýlçeler_Ýller FOREIGN KEY (ÝlNo) REFERENCES Ýller(ÝlNo),

    CONSTRAINT UQ_Ýlçeler_ÝlNo_ÝlçeAdý UNIQUE (ÝlNo, ÝlçeAdý)
)

ALTER TABLE Ýlanlar
ADD ÝlçeNo INT NOT NULL;

ALTER TABLE Ýlanlar
ADD CONSTRAINT FK_Ýlanlar_Ýlçeler FOREIGN KEY (ÝlçeNo) REFERENCES Ýlçeler(ÝlçeNo);

CREATE TABLE KonaklamaTürleri (
    TürNo INT IDENTITY(1,1) PRIMARY KEY,
    TürAdý NVARCHAR(50) NOT NULL UNIQUE
)

ALTER TABLE Ýlanlar
ADD TürNo INT NOT NULL;

ALTER TABLE Ýlanlar
ADD CONSTRAINT FK_Ýlanlar_KonaklamaTürleri FOREIGN KEY (TürNo) REFERENCES KonaklamaTürleri(TürNo);

CREATE TABLE ÝlanFotoðraflarý (
    FotoðrafNo INT IDENTITY(1,1) PRIMARY KEY,
    ÝlanNo INT NOT NULL,
    FotoðrafAdresi NVARCHAR(500) NOT NULL,

    CONSTRAINT FK_ÝlanFotoðraflarý_Ýlanlar FOREIGN KEY (ÝlanNo) REFERENCES Ýlanlar(ÝlanNo)
)

CREATE TABLE Deðerlendirmeler (
    RezervasyonNo INT PRIMARY KEY,
    Puan INT NOT NULL,
    Yorum NVARCHAR(1000) NULL,

    CONSTRAINT FK_Deðerlendirmeler_Rezervasyonlar FOREIGN KEY (RezervasyonNo) REFERENCES Rezervasyonlar(RezervasyonNo),

    CONSTRAINT CHK_Deðerlendirmeler_Puan CHECK (Puan BETWEEN 1 AND 5)
)

CREATE TABLE Ödemeler (
    ÖdemeNo INT IDENTITY(1,1) PRIMARY KEY,
    RezervasyonNo INT NOT NULL,
    Tutar DECIMAL(10,2) NOT NULL,
    ÖdemeTarihi DATE NOT NULL DEFAULT (GETDATE()),

    CONSTRAINT FK_Ödemeler_Rezervasyonlar FOREIGN KEY (RezervasyonNo) REFERENCES Rezervasyonlar(RezervasyonNo),
    CONSTRAINT CHK_Ödemeler_Tutar CHECK (Tutar > 0)
)

CREATE TABLE Favoriler (
    KullanýcýNo INT NOT NULL,
    ÝlanNo INT NOT NULL,

    CONSTRAINT PK_Favoriler
        PRIMARY KEY (KullanýcýNo, ÝlanNo),

    CONSTRAINT FK_Favoriler_Kullanýcýlar
        FOREIGN KEY (KullanýcýNo) REFERENCES Kullanýcýlar(KullanýcýNo),

    CONSTRAINT FK_Favoriler_Ýlanlar
        FOREIGN KEY (ÝlanNo) REFERENCES Ýlanlar(ÝlanNo)
)

CREATE TABLE RezervasyonDurumlarý (
    DurumNo INT IDENTITY(1,1) PRIMARY KEY,
    DurumAdý NVARCHAR(40) NOT NULL UNIQUE
)

ALTER TABLE Rezervasyonlar
ADD DurumNo INT NOT NULL;

ALTER TABLE Rezervasyonlar
ADD CONSTRAINT FK_Rezervasyonlar_RezervasyonDurumlarý FOREIGN KEY (DurumNo) REFERENCES RezervasyonDurumlarý(DurumNo);

CREATE TABLE EvKurallarý (
    KuralNo INT IDENTITY(1,1) PRIMARY KEY,
    KuralMetni NVARCHAR(200) NOT NULL UNIQUE
)

CREATE TABLE ÝlanKurallarý (
    ÝlanNo INT NOT NULL,
    KuralNo INT NOT NULL,

    CONSTRAINT PK_ÝlanKurallarý PRIMARY KEY (ÝlanNo, KuralNo),

    CONSTRAINT FK_ÝlanKurallarý_Ýlanlar FOREIGN KEY (ÝlanNo) REFERENCES Ýlanlar(ÝlanNo),

    CONSTRAINT FK_ÝlanKurallarý_EvKurallarý FOREIGN KEY (KuralNo) REFERENCES EvKurallarý(KuralNo)
)
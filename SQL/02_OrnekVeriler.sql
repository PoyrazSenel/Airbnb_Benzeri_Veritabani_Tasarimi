USE KonaklamaRezervasyon;
GO

INSERT INTO Olanaklar (OlanakAdý)
VALUES
    (N'Wi-Fi'),
    (N'Otopark'),
    (N'Klima'),
    (N'Çamaþýr makinesi'),
    (N'Balkon');

INSERT INTO Ýller (ÝlAdý)
VALUES
    (N'Ýstanbul'),
    (N'Bursa'),
    (N'Ankara'),
    (N'Ýzmir'),
    (N'Amasya');

INSERT INTO Ýlçeler (ÝlNo, ÝlçeAdý)
VALUES
    (1, N'Kartal'),
    (1, N'Kadýköy'),
    (2, N'Yeniþehir'),
    (3, N'Çankaya'),
    (4, N'Konak'),
    (5, N'Gümüþhacýköy');

INSERT INTO Kullanýcýlar (Ad, Soyad, Eposta)
VALUES
    (N'Ece',   N'Yýlmaz', N'ece.yilmaz@example.com'),
    (N'Mert',  N'Kaya',   N'mert.kaya@example.com'),
    (N'Elif',  N'Aydýn',  N'elif.aydin@example.com'),
    (N'Kerem', N'Demir',  N'kerem.demir@example.com'),
    (N'Duru',  N'Çelik',  N'duru.celik@example.com');

INSERT INTO KonaklamaTürleri (TürAdý)
VALUES
    (N'Daire'),
    (N'Villa'),
    (N'Bungalov'),
    (N'Dað evi'),
    (N'Taþ ev');

INSERT INTO Ýlanlar (EvSahibiNo, ÝlçeNo, TürNo, Baþlýk, GecelikFiyat)
VALUES
    (1, 1, 1, N'Kartal sahilinde daire',           1800.00),
    (1, 2, 1, N'Kadýköy çarþýda daire',            2200.00),
    (2, 3, 2, N'Yeniþehir’de bahçeli villa',       3500.00),
    (3, 4, 1, N'Çankaya’da merkezi daire',         1950.00),
    (4, 6, 5, N'Gümüþhacýköy’de avlulu taþ ev',    2400.00);

INSERT INTO ÝlanOlanaklarý (ÝlanNo, OlanakNo)
VALUES
    (1, 1),  -- Kartal: Wi-Fi
    (1, 3),  -- Kartal: Klima
    (2, 1),  -- Kadýköy: Wi-Fi
    (2, 4),  -- Kadýköy: Çamaþýr makinesi
    (3, 2),  -- Yeniþehir: Otopark
    (4, 3),  -- Çankaya: Klima
    (5, 5);  -- Gümüþhacýköy: Balkon

INSERT INTO RezervasyonDurumlarý (DurumAdý)
VALUES
    (N'Onay bekliyor'),
    (N'Onaylandý'),
    (N'Reddedildi'),
    (N'Ýptal edildi'),
    (N'Tamamlandý');

INSERT INTO Rezervasyonlar (ÝlanNo, MisafirNo, GiriþTarihi, ÇýkýþTarihi, DurumNo)
VALUES
    (1, 2, '20261101', '20261104', 5),
    (2, 3, '20261103', '20261105', 5),
    (3, 4, '20261107', '20261110', 5),
    (4, 5, '20261112', '20261114', 5),
    (5, 1, '20261115', '20261118', 5),
    (1, 5, '20261220', '20261223', 2),
    (3, 3, '20261225', '20261228', 1);

INSERT INTO Ödemeler (RezervasyonNo, Tutar, ÖdemeTarihi)
VALUES
    (1,  1000.00, '20261025'),
    (1,  4400.00, '20261101'),
    (2,  4400.00, '20261103'),
    (3, 10500.00, '20261107'),
    (4,  3900.00, '20261112'),
    (5,  7200.00, '20261115');

INSERT INTO Deðerlendirmeler (RezervasyonNo, Puan, Yorum)
VALUES
    (1, 5, N'Ev temizdi, sahile yürüyerek gittik.'),
    (2, 4, N'Konumu güzeldi, akþam biraz gürültülüydü.'),
    (3, 5, N'Bahçesi geniþti, ailece rahat ettik.'),
    (4, 4, NULL),
    (5, 5, N'Avluda kahvaltý yapmak çok keyifliydi.');

INSERT INTO ÝlanFotoðraflarý (ÝlanNo, FotoðrafAdresi)
VALUES
    (1, N'ilanlar/1/salon.jpg'),
    (1, N'ilanlar/1/mutfak.jpg'),
    (2, N'ilanlar/2/oturma-odasi.jpg'),
    (3, N'ilanlar/3/bahce.jpg'),
    (4, N'ilanlar/4/yatak-odasi.jpg'),
    (5, N'ilanlar/5/avlu.jpg');

INSERT INTO Favoriler (KullanýcýNo, ÝlanNo)
VALUES
    (5, 1),  -- Duru: Kartal’daki daire
    (5, 3),  -- Duru: Yeniþehir’deki villa
    (2, 1),  -- Mert: Kartal’daki daire
    (3, 5),  -- Elif: Gümüþhacýköy’deki taþ ev
    (1, 4);  -- Ece: Çankaya’daki daire

INSERT INTO EvKurallarý (KuralMetni)
VALUES
    (N'Ýç mekânda sigara içilmez.'),
    (N'Parti düzenlenemez.'),
    (N'Evcil hayvan kabul edilmez.'),
    (N'Saat 22.00’den sonra sessiz olunmalýdýr.'),
    (N'Çýkýþta anahtarlar ev sahibine teslim edilmelidir.');

INSERT INTO ÝlanKurallarý (ÝlanNo, KuralNo)
VALUES
    (1, 1),  -- Kartal: Ýç mekânda sigara içilmez.
    (1, 2),  -- Kartal: Parti düzenlenemez.
    (2, 4),  -- Kadýköy: 22.00’den sonra sessiz olunmalýdýr.
    (3, 1),  -- Yeniþehir: Ýç mekânda sigara içilmez.
    (4, 3),  -- Çankaya: Evcil hayvan kabul edilmez.
    (5, 5);  -- Gümüþhacýköy: Anahtarlar ev sahibine teslim edilir.


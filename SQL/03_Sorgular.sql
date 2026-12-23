USE KonaklamaRezervasyon;
GO

SELECT OlanakNo, OlanakAdý
FROM Olanaklar
ORDER BY OlanakNo;

SELECT ÝlNo, ÝlAdý
FROM Ýller
ORDER BY ÝlNo;

SELECT ÝlçeNo, ÝlNo, ÝlçeAdý
FROM Ýlçeler
ORDER BY ÝlçeNo;

SELECT KullanýcýNo, Ad, Soyad, Eposta
FROM Kullanýcýlar
ORDER BY KullanýcýNo;

SELECT TürNo, TürAdý
FROM KonaklamaTürleri
ORDER BY TürNo;

SELECT ÝlanNo, Baþlýk, EvSahibiNo, ÝlçeNo, TürNo, GecelikFiyat
FROM Ýlanlar
ORDER BY ÝlanNo;

SELECT DurumNo, DurumAdý
FROM RezervasyonDurumlarý
ORDER BY DurumNo;

SELECT RezervasyonNo, ÝlanNo, MisafirNo, GiriþTarihi, ÇýkýþTarihi, DurumNo
FROM Rezervasyonlar
ORDER BY RezervasyonNo;

SELECT ÖdemeNo, RezervasyonNo, Tutar, ÖdemeTarihi
FROM Ödemeler
ORDER BY ÖdemeNo;

SELECT RezervasyonNo, Puan, Yorum
FROM Deðerlendirmeler
ORDER BY RezervasyonNo;

SELECT FotoðrafNo, ÝlanNo, FotoðrafAdresi
FROM ÝlanFotoðraflarý
ORDER BY ÝlanNo, FotoðrafNo;

SELECT KullanýcýNo, ÝlanNo
FROM Favoriler
ORDER BY KullanýcýNo, ÝlanNo;

SELECT KuralNo, KuralMetni
FROM EvKurallarý
ORDER BY KuralNo;

SELECT ÝlanNo, KuralNo
FROM ÝlanKurallarý
ORDER BY ÝlanNo, KuralNo;

SELECT ÝlanNo, Baþlýk
FROM Ýlanlar
WHERE Baþlýk LIKE N'%daire%'
ORDER BY ÝlanNo;

SELECT ÝlanNo, Baþlýk, ÝlçeNo
FROM Ýlanlar
WHERE ÝlçeNo IN (1, 2)
ORDER BY ÝlanNo;

SELECT Baþlýk, GecelikFiyat,
       CASE
           WHEN GecelikFiyat < 2000 THEN N'Ekonomik'
           WHEN GecelikFiyat < 3000 THEN N'Orta'
           ELSE N'Yüksek'
       END AS FiyatGrubu
FROM Ýlanlar
ORDER BY ÝlanNo;

SELECT Ýller.ÝlAdý, Ýlçeler.ÝlçeAdý, Ýlanlar.Baþlýk
FROM Ýlçeler
LEFT JOIN Ýlanlar ON Ýlçeler.ÝlçeNo = Ýlanlar.ÝlçeNo
RIGHT JOIN Ýller ON Ýlçeler.ÝlNo = Ýller.ÝlNo
ORDER BY Ýller.ÝlNo, Ýlçeler.ÝlçeNo;

SELECT ÝlanNo, COUNT(*) AS OlanakSayýsý
FROM ÝlanOlanaklarý
GROUP BY ÝlanNo
HAVING COUNT(*) >= 2;

SELECT i.Baþlýk, o.OlanakAdý
FROM ÝlanOlanaklarý AS io
JOIN Ýlanlar AS i ON i.ÝlanNo = io.ÝlanNo
JOIN Olanaklar AS o ON o.OlanakNo = io.OlanakNo
ORDER BY i.ÝlanNo, o.OlanakNo;